#include <android/log.h>
#include <errno.h>
#include <fcntl.h>
#include <jni.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/system_properties.h>
#include <unistd.h>

#define LOG_TAG "NativeSpoofJNI"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)
#define LOGW(...) __android_log_print(ANDROID_LOG_WARN, LOG_TAG, __VA_ARGS__)

#define MAX_VMAS 512
#define MAX_REMAPPED 32

struct PropVma {
    uintptr_t start;
    uintptr_t end;
    unsigned long long offset;
    char perms[8];
    char path[256];
    bool remapped;
};

struct PropInfoRaw {
    uint32_t serial;
    char value[92];
    char name[1];
};

static int parse_prop_vmas(PropVma *vmas, int max_vmas) {
    FILE *fp = fopen("/proc/self/maps", "r");
    if (!fp) {
        LOGW("[PROP-VIRT] cannot open /proc/self/maps: %s", strerror(errno));
        return 0;
    }

    int count = 0;
    char line[512];
    while (count < max_vmas && fgets(line, sizeof(line), fp)) {
        unsigned long start = 0, end = 0;
        unsigned long long offset = 0, inode = 0;
        char perms[8] = {0};
        char dev[32] = {0};
        char path[256] = {0};

        int n = sscanf(line, "%lx-%lx %4s %llx %31s %llu %255[^\n]",
                       &start, &end, perms, &offset, dev, &inode, path);
        if (n < 7) continue;

        if (strncmp(path, "/dev/__properties__/", 20) != 0) continue;
        if (strcmp(path, "/dev/__properties__/properties_serial") == 0) continue;

        vmas[count].start = static_cast<uintptr_t>(start);
        vmas[count].end = static_cast<uintptr_t>(end);
        vmas[count].offset = offset;
        strlcpy(vmas[count].perms, perms, sizeof(vmas[count].perms));
        strlcpy(vmas[count].path, path, sizeof(vmas[count].path));
        vmas[count].remapped = false;
        count++;
    }
    fclose(fp);
    return count;
}

static PropVma *find_owning_vma(PropVma *vmas, int vma_count, uintptr_t addr) {
    for (int i = 0; i < vma_count; ++i) {
        if (addr >= vmas[i].start && addr < vmas[i].end) {
            return &vmas[i];
        }
    }
    return nullptr;
}

extern "C" JNIEXPORT void JNICALL
Java_android_security_spoof_NativeSpoofHook_nativeSetSpoofProps(
        JNIEnv *env, jclass /*clazz*/, jobjectArray keys, jobjectArray values) {
    if (!keys || !values) return;
    jsize len = env->GetArrayLength(keys);
    jsize vlen = env->GetArrayLength(values);
    if (len != vlen || len <= 0) return;

    // Step 1: Force Bionic to map all target property areas into /proc/self/maps
    for (jsize i = 0; i < len; ++i) {
        jstring jkey = static_cast<jstring>(env->GetObjectArrayElement(keys, i));
        if (jkey) {
            const char *ckey = env->GetStringUTFChars(jkey, nullptr);
            if (ckey && ckey[0] != '\0') {
                __system_property_find(ckey);
            }
            if (ckey) env->ReleaseStringUTFChars(jkey, ckey);
            env->DeleteLocalRef(jkey);
        }
    }

    // Step 2: Parse /proc/self/maps for /dev/__properties__/* VMAs
    PropVma *vmas = static_cast<PropVma *>(calloc(MAX_VMAS, sizeof(PropVma)));
    if (!vmas) return;
    int vma_count = parse_prop_vmas(vmas, MAX_VMAS);
    if (vma_count <= 0) {
        LOGW("[PROP-VIRT] no valid property areas found");
        free(vmas);
        return;
    }

    PropVma *remapped_list[MAX_REMAPPED];
    int remapped_count = 0;
    int patched_count = 0;

    // Step 3: Privately remap owning VMAs (MAP_PRIVATE | MAP_FIXED) and patch prop_info
    for (jsize i = 0; i < len; ++i) {
        jstring jkey = static_cast<jstring>(env->GetObjectArrayElement(keys, i));
        jstring jval = static_cast<jstring>(env->GetObjectArrayElement(values, i));
        if (!jkey || !jval) {
            if (jkey) env->DeleteLocalRef(jkey);
            if (jval) env->DeleteLocalRef(jval);
            continue;
        }

        const char *ckey = env->GetStringUTFChars(jkey, nullptr);
        const char *cval = env->GetStringUTFChars(jval, nullptr);
        if (ckey && cval && ckey[0] != '\0') {
            size_t val_len = strlen(cval);
            if (val_len > 91) {
                LOGW("[PROP-VIRT] %s override exceeds PROP_VALUE_MAX; skipping", ckey);
            } else {
                const prop_info *pi = __system_property_find(ckey);
                if (!pi) {
                    LOGW("[PROP-VIRT] %s not found; skipping", ckey);
                } else {
                    uintptr_t pi_addr = reinterpret_cast<uintptr_t>(pi);
                    PropVma *vma = find_owning_vma(vmas, vma_count, pi_addr);
                    if (!vma) {
                        LOGW("[PROP-VIRT] %s has no validated owning area; skipping", ckey);
                    } else {
                        if (!vma->remapped) {
                            size_t sz = vma->end - vma->start;
                            if (strncmp(vma->perms, "r--p", 4) == 0 ||
                                strncmp(vma->perms, "rw-p", 4) == 0) {
                                if (mprotect(reinterpret_cast<void *>(vma->start), sz,
                                             PROT_READ | PROT_WRITE) != 0) {
                                    LOGW("[PROP-VIRT] cannot make writable %s: %s",
                                         vma->path, strerror(errno));
                                } else {
                                    vma->remapped = true;
                                    if (remapped_count < MAX_REMAPPED) {
                                        remapped_list[remapped_count++] = vma;
                                    }
                                }
                            } else {
                                int fd = open(vma->path, O_RDONLY | O_CLOEXEC);
                                if (fd < 0) {
                                    LOGW("[PROP-VIRT] cannot open %s: %s",
                                         vma->path, strerror(errno));
                                } else {
                                    void *res = mmap(reinterpret_cast<void *>(vma->start), sz,
                                                     PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_FIXED,
                                                     fd, static_cast<off_t>(vma->offset));
                                    close(fd);
                                    if (res == MAP_FAILED) {
                                        LOGW("[PROP-VIRT] private remap failed for %s: %s",
                                             vma->path, strerror(errno));
                                    } else {
                                        vma->remapped = true;
                                        if (remapped_count < MAX_REMAPPED) {
                                            remapped_list[remapped_count++] = vma;
                                        }
                                    }
                                }
                            }
                        }

                        if (vma->remapped) {
                            PropInfoRaw *mut = reinterpret_cast<PropInfoRaw *>(pi_addr);
                            if (strcmp(mut->name, ckey) == 0) {
                                uint32_t new_serial =
                                        (static_cast<uint32_t>(val_len) << 24) |
                                        (mut->serial & 0x0000FFFFu);
                                memset(mut->value, 0, sizeof(mut->value));
                                memcpy(mut->value, cval, val_len);
                                __atomic_store_n(&mut->serial, new_serial, __ATOMIC_RELEASE);
                                patched_count++;
                            } else {
                                LOGW("[PROP-VIRT] layout mismatch for %s", ckey);
                            }
                        }
                    }
                }
            }
        }

        if (ckey) env->ReleaseStringUTFChars(jkey, ckey);
        if (cval) env->ReleaseStringUTFChars(jval, cval);
        env->DeleteLocalRef(jkey);
        env->DeleteLocalRef(jval);
    }

    // Step 4: Restore PROT_READ on all privately remapped property areas
    for (int i = 0; i < remapped_count; ++i) {
        size_t sz = remapped_list[i]->end - remapped_list[i]->start;
        if (mprotect(reinterpret_cast<void *>(remapped_list[i]->start), sz, PROT_READ) != 0) {
            LOGW("[PROP-VIRT] cannot restore protections on %s: %s",
                 remapped_list[i]->path, strerror(errno));
        }
    }

    free(vmas);
    LOGI("[PROP-VIRT] installed %d overrides across %d areas", patched_count, remapped_count);
}
