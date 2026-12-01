#define _GNU_SOURCE
#include <ctype.h>
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/inotify.h>
#include <sys/stat.h>
#include <sys/system_properties.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#define SETTINGS_DIR            "/data/system"
#define SETTINGS_KEYBOX         "/data/system/keybox.xml"
#define TMP_KEYBOX              "/data/local/tmp/keybox.xml"
#define SETTINGS_PIF            "/data/system/pif.json"
#define TMP_PIF                 "/data/local/tmp/pif.json"
#define SETTINGS_APP_SPOOF      "/data/system/app_spoof.json"
#define CUSTOM_TARGETS_FILE     "/data/system/teesim_custom_targets.txt"
#define PACKAGES_LIST_FILE      "/data/system/packages.list"

/* Private data directory owned by com.android.settings (UID 1000, u:r:system_app:s0).
   Always writable by Settings with zero SELinux denials, readable by root teesim_sync. */
#define SETTINGS_APP_FILES_DIR  "/data/user_de/0/com.android.settings/files"
#define APP_FILES_KEYBOX        SETTINGS_APP_FILES_DIR "/keybox.xml"
#define APP_FILES_PIF           SETTINGS_APP_FILES_DIR "/pif.json"
#define APP_FILES_APP_SPOOF     SETTINGS_APP_FILES_DIR "/app_spoof.json"

#define TEESIM_DIR              "/data/system/teesim"
#define TEESIM_LOGS             "/data/system/teesim/logs"
#define TEESIM_KEYS             "/data/system/teesim/persistent_keys"
#define TEESIM_KEYBOX           "/data/system/teesim/keybox.xml"
#define TEESIM_KEYBOX_TMP       "/data/system/teesim/.keybox.xml.tmp"
#define TEESIM_PATCH            "/data/system/teesim/security_patch.txt"
#define TEESIM_PATCH_TMP        "/data/system/teesim/.security_patch.txt.tmp"
#define TEESIM_TARGET           "/data/system/teesim/target.txt"
#define TEESIM_TARGET_TMP       "/data/system/teesim/.target.txt.tmp"
#define DEFAULT_TARGET          "/system_ext/etc/teesim/default_target.txt"
#define DEFAULT_PATCH           "/system_ext/etc/teesim/default_security_patch.txt"
#define KEYBOX_DEX_FALLBACK     "/system_ext/etc/teesim/keybox_fetch.dex"

#define SYNC_SEQ_PROP           "persist.sys.spoof.sync_seq"
#define AUTO_KEYBOX_PROP        "persist.sys.spoof.auto_keybox"
#define KEYBOX_CHECK_REQ_PROP   "persist.sys.spoof.keybox_check_req"

#define KEYBOX_DAILY_SEC        (24 * 60 * 60)
#define KEYBOX_OFFLINE_RETRY_SEC (5 * 60)
#define KEYBOX_MAX_BOOT_RETRIES 3

#define UID_SYSTEM 1000
#define GID_SYSTEM 1000

#define MAX_TARGETS 1024

typedef struct {
    char pkg[192];
    char suffix;   /* '\0', '!', or '?' */
    int  excluded; /* 1 if explicitly excluded via -pkg in custom targets */
} TargetEntry;

static pthread_mutex_t g_sync_lock = PTHREAD_MUTEX_INITIALIZER;
static pthread_mutex_t g_kb_lock = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t  g_kb_cond;
static int             g_kb_cond_ready = 0;
static int             g_kb_wake_now = 0;
static char            g_last_kb_req[PROP_VALUE_MAX + 1] = "";

static int get_prop_str(const char *key, char *out, size_t out_sz) {
    char buf[PROP_VALUE_MAX + 1];
    int n = __system_property_get(key, buf);
    if (n <= 0) {
        if (out_sz > 0) out[0] = '\0';
        return 0;
    }
    if ((size_t)n >= out_sz) n = (int)out_sz - 1;
    memcpy(out, buf, (size_t)n);
    out[n] = '\0';
    return n;
}

static int prop_bool_default(const char *key, int def_val) {
    char val[PROP_VALUE_MAX + 1];
    if (get_prop_str(key, val, sizeof(val)) <= 0) return def_val;
    if (strcmp(val, "0") == 0 || strcasecmp(val, "false") == 0) return 0;
    if (strcmp(val, "1") == 0 || strcasecmp(val, "true") == 0) return 1;
    return def_val;
}

static int is_master_enabled(void) {
    return prop_bool_default("persist.sys.spoof.master", 1) ||
           prop_bool_default("persist.sys.spoof.pif_master", 0);
}

static int is_tee_all_apps_enabled(void) {
    return prop_bool_default("persist.sys.spoof.tee_all_apps", 1);
}

static int is_auto_keybox_enabled(void) {
    return prop_bool_default(AUTO_KEYBOX_PROP, 1);
}

static int is_valid_date(const char *s) {
    if (!s || strlen(s) < 10) return 0;
    return isdigit((unsigned char)s[0]) && isdigit((unsigned char)s[1]) &&
           isdigit((unsigned char)s[2]) && isdigit((unsigned char)s[3]) &&
           s[4] == '-' &&
           isdigit((unsigned char)s[5]) && isdigit((unsigned char)s[6]) &&
           s[7] == '-' &&
           isdigit((unsigned char)s[8]) && isdigit((unsigned char)s[9]);
}

static int is_valid_pkg_name(const char *s) {
    if (!s || s[0] == '\0') return 0;
    int has_dot = 0;
    size_t len = 0;
    for (const char *p = s; *p; ++p) {
        unsigned char c = (unsigned char)*p;
        if (c == '.') {
            has_dot = 1;
        } else if (!(isalnum(c) || c == '_')) {
            return 0;
        }
        if (++len >= 190) return 0;
    }
    return has_dot && len >= 3;
}

static char *read_file_all(const char *path, size_t *out_len) {
    int fd = open(path, O_RDONLY | O_CLOEXEC);
    if (fd < 0) return NULL;
    struct stat st;
    if (fstat(fd, &st) < 0 || st.st_size <= 0 || st.st_size > 4 * 1024 * 1024) {
        close(fd);
        return NULL;
    }
    size_t len = (size_t)st.st_size;
    char *buf = malloc(len + 1);
    if (!buf) {
        close(fd);
        return NULL;
    }
    size_t off = 0;
    while (off < len) {
        ssize_t r = read(fd, buf + off, len - off);
        if (r < 0) {
            if (errno == EINTR) continue;
            free(buf);
            close(fd);
            return NULL;
        }
        if (r == 0) break;
        off += (size_t)r;
    }
    close(fd);
    buf[off] = '\0';
    if (out_len) *out_len = off;
    return buf;
}

static int write_file_atomic(const char *tmp_path, const char *dst_path,
                             const void *data, size_t len, mode_t mode,
                             uid_t uid, gid_t gid) {
    size_t cur_len = 0;
    char *cur = read_file_all(dst_path, &cur_len);
    if (cur) {
        int same = (cur_len == len && memcmp(cur, data, len) == 0);
        free(cur);
        if (same) {
            chown(dst_path, uid, gid);
            chmod(dst_path, mode);
            return 0;
        }
    }

    int fd = open(tmp_path, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, mode);
    if (fd < 0) return -1;
    size_t off = 0;
    const char *p = (const char *)data;
    while (off < len) {
        ssize_t w = write(fd, p + off, len - off);
        if (w < 0) {
            if (errno == EINTR) continue;
            close(fd);
            unlink(tmp_path);
            return -1;
        }
        off += (size_t)w;
    }
    fsync(fd);
    fchown(fd, uid, gid);
    fchmod(fd, mode);
    close(fd);
    if (rename(tmp_path, dst_path) < 0) {
        unlink(tmp_path);
        return -1;
    }
    return 0;
}

static void ensure_dirs(void) {
    mkdir(TEESIM_DIR, 0755);
    chown(TEESIM_DIR, 0, 0);
    chmod(TEESIM_DIR, 0755);

    mkdir(TEESIM_LOGS, 0755);
    chown(TEESIM_LOGS, 0, 0);
    chmod(TEESIM_LOGS, 0755);

    mkdir(TEESIM_KEYS, 0700);
    chown(TEESIM_KEYS, 0, 0);
    chmod(TEESIM_KEYS, 0700);
}

static time_t file_mtime(const char *path) {
    struct stat st;
    if (stat(path, &st) == 0 && st.st_size > 0) return st.st_mtime;
    return 0;
}

static void sync_keybox(void) {
    /* Jika user eksplisit hapus keybox dari Settings, Settings set persist.sys.spoof.keybox_cleared=1 */
    if (prop_bool_default("persist.sys.spoof.keybox_cleared", 0)) {
        unlink(APP_FILES_KEYBOX);
        unlink(SETTINGS_KEYBOX);
        unlink(TMP_KEYBOX);
        unlink(TEESIM_KEYBOX);
        return;
    }

    /* Pilih sumber keybox terbaru antara Settings private files dir, /data/system, dan /data/local/tmp */
    const char *candidates[3] = { APP_FILES_KEYBOX, SETTINGS_KEYBOX, TMP_KEYBOX };
    const char *best_path = NULL;
    time_t best_mt = 0;
    for (int i = 0; i < 3; ++i) {
        time_t mt = file_mtime(candidates[i]);
        if (mt > best_mt) {
            best_mt = mt;
            best_path = candidates[i];
        }
    }

    size_t len = 0;
    char *xml = best_path ? read_file_all(best_path, &len) : NULL;

    if (xml && strstr(xml, "Keybox") != NULL) {
        /* Pastikan /data/system/keybox.xml selalu sinkron & 0640 system:system
           (Settings & root bisa baca, GMS ditolak -> passthrough ke TEESimulator-RS) */
        write_file_atomic(SETTINGS_DIR "/.keybox.xml.tmp", SETTINGS_KEYBOX,
                          xml, len, 0640, UID_SYSTEM, GID_SYSTEM);
        unlink(TMP_KEYBOX);

        if (!is_master_enabled()) {
            unlink(TEESIM_KEYBOX);
        } else {
            write_file_atomic(TEESIM_KEYBOX_TMP, TEESIM_KEYBOX,
                              xml, len, 0600, 0, 0);
        }
        free(xml);
        return;
    }

    if (xml) free(xml);

    struct stat st1, st2;
    if (stat(APP_FILES_KEYBOX, &st1) != 0 && stat(SETTINGS_KEYBOX, &st2) != 0) {
        unlink(TMP_KEYBOX);
        unlink(TEESIM_KEYBOX);
    }
}

static int parse_patch_date(const char *text, char out[16]) {
    if (!text) return 0;
    const char *p = strstr(text, "SECURITY_PATCH");
    if (!p) p = strstr(text, "security_patch");
    if (!p) return 0;
    p += 14;
    while (*p && (*p == '"' || *p == ':' || *p == '=' || *p == ' ' || *p == '\t')) p++;
    if (is_valid_date(p)) {
        memcpy(out, p, 10);
        out[10] = '\0';
        return 1;
    }
    return 0;
}

static void sync_security_patch(void) {
    char sys_date[16] = {0};

    /* Prioritas 1: prop persist.sys.spoof.patch dari Settings (SELinux-proof & selalu sinkron dgn NativeSpoofHook!) */
    char prop_patch[PROP_VALUE_MAX + 1];
    if (get_prop_str("persist.sys.spoof.patch", prop_patch, sizeof(prop_patch)) >= 10 &&
        is_valid_date(prop_patch)) {
        memcpy(sys_date, prop_patch, 10);
        sys_date[10] = '\0';
    }

    /* Prioritas 2: SECURITY_PATCH dari pif.json (Settings private dir / /data/system / /data/local/tmp) */
    if (sys_date[0] == '\0') {
        const char *pif_paths[3] = { APP_FILES_PIF, SETTINGS_PIF, TMP_PIF };
        for (int i = 0; i < 3; ++i) {
            size_t len = 0;
            char *pif = read_file_all(pif_paths[i], &len);
            if (pif) {
                int ok = parse_patch_date(pif, sys_date);
                free(pif);
                if (ok) break;
            }
        }
    }

    /* Prioritas 3: live ROM security patch (ro.build.version.security_patch) */
    if (sys_date[0] == '\0') {
        char rom_patch[PROP_VALUE_MAX + 1];
        if (get_prop_str("ro.build.version.security_patch", rom_patch, sizeof(rom_patch)) >= 10 &&
            is_valid_date(rom_patch)) {
            memcpy(sys_date, rom_patch, 10);
            sys_date[10] = '\0';
        }
    }

    /* Prioritas 4 (fallback terakhir): default_security_patch.txt */
    if (sys_date[0] == '\0') {
        size_t dlen = 0;
        char *def = read_file_all(DEFAULT_PATCH, &dlen);
        if (def && dlen > 0) {
            write_file_atomic(TEESIM_PATCH_TMP, TEESIM_PATCH, def, dlen, 0644, 0, 0);
            free(def);
        }
        return;
    }

    char content[128];
    int n = snprintf(content, sizeof(content),
                     "system=%s\nvendor=%s\nboot=%s\n",
                     sys_date, sys_date, sys_date);
    if (n > 0 && (size_t)n < sizeof(content)) {
        write_file_atomic(TEESIM_PATCH_TMP, TEESIM_PATCH,
                          content, (size_t)n, 0644, 0, 0);
    }
}

/* ============================================================
 * Dynamic target.txt builder
 * ============================================================ */

static void add_target(TargetEntry *list, int *count, const char *raw_pkg,
                       char suffix, int force_override, int exclude) {
    if (!is_valid_pkg_name(raw_pkg)) return;

    for (int i = 0; i < *count; ++i) {
        if (strcmp(list[i].pkg, raw_pkg) == 0) {
            if (exclude) {
                list[i].excluded = 1;
                return;
            }
            if (force_override) {
                list[i].excluded = 0;
                list[i].suffix = suffix;
            } else if (list[i].suffix == '\0' && suffix != '\0') {
                list[i].suffix = suffix;
            }
            return;
        }
    }

    if (*count >= MAX_TARGETS) return;
    TargetEntry *e = &list[*count];
    strncpy(e->pkg, raw_pkg, sizeof(e->pkg) - 1);
    e->pkg[sizeof(e->pkg) - 1] = '\0';
    e->suffix = suffix;
    e->excluded = exclude ? 1 : 0;
    (*count)++;
}

static void parse_target_lines(const char *text, TargetEntry *list, int *count,
                               int force_override) {
    if (!text) return;
    const char *p = text;
    while (*p) {
        const char *eol = strchr(p, '\n');
        size_t line_len = eol ? (size_t)(eol - p) : strlen(p);
        char line[224];
        if (line_len >= sizeof(line)) line_len = sizeof(line) - 1;
        memcpy(line, p, line_len);
        line[line_len] = '\0';
        p = eol ? (eol + 1) : (p + line_len);

        char *s = line;
        while (*s && isspace((unsigned char)*s)) s++;
        if (*s == '\0' || *s == '#') continue;

        char *end = s + strlen(s);
        while (end > s && isspace((unsigned char)end[-1])) *--end = '\0';
        if (s == end) continue;

        int exclude = 0;
        if (*s == '-') {
            exclude = 1;
            s++;
        }

        char suffix = '\0';
        size_t slen = strlen(s);
        if (slen > 1 && (s[slen - 1] == '!' || s[slen - 1] == '?')) {
            suffix = s[slen - 1];
            s[slen - 1] = '\0';
        }
        add_target(list, count, s, suffix, force_override, exclude);
    }
}

static void parse_app_spoof_json_keys(const char *json, TargetEntry *list, int *count) {
    if (!json) return;
    int depth = 0;
    int in_str = 0;
    int esc = 0;
    const char *str_start = NULL;

    for (const char *p = json; *p; ++p) {
        char c = *p;
        if (in_str) {
            if (esc) {
                esc = 0;
            } else if (c == '\\') {
                esc = 1;
            } else if (c == '"') {
                in_str = 0;
                if (depth == 1 && str_start) {
                    const char *q = p + 1;
                    while (*q && isspace((unsigned char)*q)) q++;
                    if (*q == ':') {
                        size_t klen = (size_t)(p - str_start);
                        if (klen > 0 && klen < 190) {
                            char key[192];
                            memcpy(key, str_start, klen);
                            key[klen] = '\0';
                            add_target(list, count, key, '\0', 0, 0);
                        }
                    }
                }
                str_start = NULL;
            }
            continue;
        }
        if (c == '"') {
            in_str = 1;
            str_start = p + 1;
        } else if (c == '{') {
            depth++;
        } else if (c == '}') {
            if (depth > 0) depth--;
        }
    }
}

static void parse_third_party_packages(TargetEntry *list, int *count) {
    FILE *fp = fopen(PACKAGES_LIST_FILE, "r");
    if (!fp) return;
    char line[1024];
    while (fgets(line, sizeof(line), fp)) {
        char pkg[192] = {0};
        unsigned long uid = 0;
        int debug = 0;
        char data_dir[256] = {0};
        char seinfo[256] = {0};
        if (sscanf(line, "%191s %lu %d %255s %255s", pkg, &uid, &debug, data_dir, seinfo) < 5) {
            continue;
        }
        if (uid < 10000 || uid >= 20000) continue;
        if (strstr(seinfo, ":partition=") != NULL) continue;
        if (strstr(seinfo, ":privapp") != NULL) continue;
        if (strncmp(seinfo, "platform:", 9) == 0) continue;
        add_target(list, count, pkg, '\0', 0, 0);
    }
    fclose(fp);
}

static int cmp_target(const void *a, const void *b) {
    const TargetEntry *ta = (const TargetEntry *)a;
    const TargetEntry *tb = (const TargetEntry *)b;
    return strcmp(ta->pkg, tb->pkg);
}

static void sync_targets(void) {
    TargetEntry *list = calloc(MAX_TARGETS, sizeof(TargetEntry));
    if (!list) return;
    int count = 0;

    /* 1. Core universal attestation targets */
    size_t dlen = 0;
    char *def_txt = read_file_all(DEFAULT_TARGET, &dlen);
    if (def_txt) {
        parse_target_lines(def_txt, list, &count, 0);
        free(def_txt);
    }
    add_target(list, &count, "com.android.vending", '!', 0, 0);
    add_target(list, &count, "com.google.android.gms", '!', 0, 0);
    add_target(list, &count, "com.google.android.gsf", '!', 0, 0);
    add_target(list, &count, "io.github.vvb2060.keyattestation", '!', 0, 0);

    /* 2. Aplikasi dari Settings -> Configured applications (private files dir atau /data/system) */
    const char *app_paths[2] = { APP_FILES_APP_SPOOF, SETTINGS_APP_SPOOF };
    for (int i = 0; i < 2; ++i) {
        size_t alen = 0;
        char *app_json = read_file_all(app_paths[i], &alen);
        if (app_json) {
            parse_app_spoof_json_keys(app_json, list, &count);
            free(app_json);
        }
    }

    /* 3. Auto-target semua aplikasi pihak ketiga terpasang (dikontrol toggle Settings) */
    if (is_tee_all_apps_enabled()) {
        parse_third_party_packages(list, &count);
    }

    /* 4. Override opsional manual user (/data/system/teesim_custom_targets.txt) */
    size_t clen = 0;
    char *custom_txt = read_file_all(CUSTOM_TARGETS_FILE, &clen);
    if (custom_txt) {
        parse_target_lines(custom_txt, list, &count, 1);
        free(custom_txt);
    }

    qsort(list, (size_t)count, sizeof(TargetEntry), cmp_target);

    size_t buf_cap = (size_t)(count + 1) * 200 + 64;
    char *out = malloc(buf_cap);
    if (out) {
        size_t pos = 0;
        for (int i = 0; i < count; ++i) {
            if (list[i].excluded) continue;
            int n;
            if (list[i].suffix != '\0') {
                n = snprintf(out + pos, buf_cap - pos, "%s%c\n", list[i].pkg, list[i].suffix);
            } else {
                n = snprintf(out + pos, buf_cap - pos, "%s\n", list[i].pkg);
            }
            if (n > 0 && pos + (size_t)n < buf_cap) {
                pos += (size_t)n;
            }
        }
        write_file_atomic(TEESIM_TARGET_TMP, TEESIM_TARGET, out, pos, 0644, 0, 0);
        free(out);
    }
    free(list);
}

static void sync_all_locked(int do_kb, int do_patch, int do_tgt) {
    pthread_mutex_lock(&g_sync_lock);
    if (do_kb) sync_keybox();
    if (do_patch) sync_security_patch();
    if (do_tgt) sync_targets();
    pthread_mutex_unlock(&g_sync_lock);
}

static int resolve_keybox_dex(char *out, size_t out_sz) {
    char exe[PATH_MAX];
    ssize_t n = readlink("/proc/self/exe", exe, sizeof(exe) - 1);
    if (n > 0) {
        exe[n] = '\0';
        char *slash = strrchr(exe, '/');
        if (slash) {
            *slash = '\0';
            int w = snprintf(out, out_sz, "%s/keybox_fetch.dex", exe);
            if (w > 0 && (size_t)w < out_sz && access(out, R_OK) == 0) {
                return 0;
            }
        }
    }
    if (access(KEYBOX_DEX_FALLBACK, R_OK) == 0) {
        snprintf(out, out_sz, "%s", KEYBOX_DEX_FALLBACK);
        return 0;
    }
    return -1;
}

static void force_stop_pkg(const char *pkg) {
    pid_t pid = fork();
    if (pid == 0) {
        int devnull = open("/dev/null", O_RDWR);
        if (devnull >= 0) {
            dup2(devnull, STDIN_FILENO);
            dup2(devnull, STDOUT_FILENO);
            dup2(devnull, STDERR_FILENO);
            if (devnull > STDERR_FILENO) close(devnull);
        }
        alarm(15);
        execl("/system/bin/am", "am", "force-stop", pkg, (char *)NULL);
        _exit(127);
    }
    if (pid > 0) {
        int st = 0;
        while (waitpid(pid, &st, 0) < 0 && errno == EINTR) {}
    }
}

static int run_keybox_fetch_tool(const char *mode, int quiet) {
    char dex_path[PATH_MAX];
    if (resolve_keybox_dex(dex_path, sizeof(dex_path)) != 0) {
        return 1;
    }
    pid_t pid = fork();
    if (pid < 0) return 1;
    if (pid == 0) {
        if (quiet) {
            int devnull = open("/dev/null", O_RDWR);
            if (devnull >= 0) {
                dup2(devnull, STDIN_FILENO);
                dup2(devnull, STDOUT_FILENO);
                dup2(devnull, STDERR_FILENO);
                if (devnull > STDERR_FILENO) close(devnull);
            }
        }
        setenv("CLASSPATH", dex_path, 1);
        alarm(180);
        execl("/system/bin/app_process64", "app_process64", "/system/bin",
              "--nice-name=KeyboxAutoFetch", "KeyboxAutoFetch", mode, (char *)NULL);
        _exit(127);
    }
    int st = 0;
    while (waitpid(pid, &st, 0) < 0 && errno == EINTR) {}
    if (WIFEXITED(st)) return WEXITSTATUS(st);
    return 1;
}

static void maybe_signal_keybox_check(void) {
    char req[PROP_VALUE_MAX + 1];
    get_prop_str(KEYBOX_CHECK_REQ_PROP, req, sizeof(req));
    if (req[0] == '\0' || strcmp(req, g_last_kb_req) == 0) {
        return;
    }
    snprintf(g_last_kb_req, sizeof(g_last_kb_req), "%s", req);
    if (!g_kb_cond_ready) return;
    pthread_mutex_lock(&g_kb_lock);
    g_kb_wake_now = 1;
    pthread_cond_signal(&g_kb_cond);
    pthread_mutex_unlock(&g_kb_lock);
}

/* Boot + Daily (24h) keybox validation & auto-fetch thread (0.0% idle CPU via CLOCK_MONOTONIC condwait) */
static void *auto_keybox_thread(void *arg) {
    (void)arg;

    /* Wait until Android finishes booting before attempting network/CRL check */
    char boot[PROP_VALUE_MAX + 1];
    for (int i = 0; i < 90; ++i) {
        if (get_prop_str("sys.boot_completed", boot, sizeof(boot)) > 0 && strcmp(boot, "1") == 0) {
            break;
        }
        sleep(2);
    }
    /* Brief settle delay for Wi-Fi / cellular DNS stack on boot */
    sleep(15);

    int boot_offline_retries = 0;
    for (;;) {
        int wait_sec = KEYBOX_DAILY_SEC;

        if (is_master_enabled() && is_auto_keybox_enabled()) {
            int rc = run_keybox_fetch_tool("--auto", 1);
            if (rc == 0) {
                /* New valid keybox installed -> ensure permissions/mirror synced & restart GMS/Vending */
                sync_all_locked(1, 0, 0);
                force_stop_pkg("com.google.android.gms");
                force_stop_pkg("com.android.vending");
                boot_offline_retries = KEYBOX_MAX_BOOT_RETRIES;
            } else if (rc == 3 && boot_offline_retries < KEYBOX_MAX_BOOT_RETRIES) {
                /* Offline right after boot: retry after 5 min (up to 3 times), then normal 24h cycle */
                boot_offline_retries++;
                wait_sec = KEYBOX_OFFLINE_RETRY_SEC;
            } else {
                boot_offline_retries = KEYBOX_MAX_BOOT_RETRIES;
            }
        }

        struct timespec ts;
        clock_gettime(CLOCK_MONOTONIC, &ts);
        ts.tv_sec += wait_sec;

        pthread_mutex_lock(&g_kb_lock);
        while (!g_kb_wake_now) {
            int wrc = pthread_cond_timedwait(&g_kb_cond, &g_kb_lock, &ts);
            if (wrc == ETIMEDOUT) break;
        }
        g_kb_wake_now = 0;
        pthread_mutex_unlock(&g_kb_lock);
    }
    return NULL;
}

/* Event-driven kernel futex watcher on persist.sys.spoof.sync_seq (0.0% idle CPU, 0 SELinux issues) */
static void *prop_watcher_thread(void *arg) {
    (void)arg;
    const prop_info *pi = __system_property_find(SYNC_SEQ_PROP);
    uint32_t global_serial = 0;

    while (!pi) {
        uint32_t new_global = 0;
        __system_property_wait(NULL, global_serial, &new_global, NULL);
        global_serial = new_global;
        pi = __system_property_find(SYNC_SEQ_PROP);
        if (pi) {
            usleep(80000);
            sync_all_locked(1, 1, 1);
            maybe_signal_keybox_check();
            break;
        }
    }

    uint32_t serial = __system_property_serial(pi);
    for (;;) {
        uint32_t new_serial = serial;
        if (__system_property_wait(pi, serial, &new_serial, NULL)) {
            serial = new_serial;
            usleep(100000);
            sync_all_locked(1, 1, 1);
            maybe_signal_keybox_check();
        } else {
            usleep(200000);
        }
    }
    return NULL;
}

int main(int argc, char **argv) {
    if (argc > 1 && (strcmp(argv[1], "--help") == 0 || strcmp(argv[1], "-h") == 0)) {
        printf("teesim_sync: dynamic bridge (futex prop + inotify + daily auto-keybox) -> /data/system/teesim/\n");
        printf("usage: teesim_sync [--once | --check-keybox | --fetch-keybox]\n");
        return 0;
    }

    ensure_dirs();
    sync_all_locked(1, 1, 1);

    if (argc > 1 && strcmp(argv[1], "--once") == 0) {
        return 0;
    }
    if (argc > 1 && strcmp(argv[1], "--check-keybox") == 0) {
        return run_keybox_fetch_tool("--check", 0);
    }
    if (argc > 1 && strcmp(argv[1], "--fetch-keybox") == 0) {
        int rc = run_keybox_fetch_tool("--fetch", 0);
        if (rc == 0) sync_all_locked(1, 0, 0);
        return rc;
    }

    get_prop_str(KEYBOX_CHECK_REQ_PROP, g_last_kb_req, sizeof(g_last_kb_req));
    pthread_condattr_t cattr;
    if (pthread_condattr_init(&cattr) == 0) {
        pthread_condattr_setclock(&cattr, CLOCK_MONOTONIC);
        if (pthread_cond_init(&g_kb_cond, &cattr) == 0) {
            g_kb_cond_ready = 1;
        }
        pthread_condattr_destroy(&cattr);
    }

    /* Start zero-CPU futex property watcher thread for instant Settings -> TEESimulator sync */
    pthread_t pt;
    if (pthread_create(&pt, NULL, prop_watcher_thread, NULL) == 0) {
        pthread_detach(pt);
    }

    /* Start zero-CPU boot + daily (24h) keybox validator & auto-fetch thread */
    if (g_kb_cond_ready) {
        pthread_t kt;
        if (pthread_create(&kt, NULL, auto_keybox_thread, NULL) == 0) {
            pthread_detach(kt);
        }
    }

    int ifd = inotify_init1(IN_CLOEXEC);
    if (ifd < 0) return 1;

    uint32_t mask = IN_CLOSE_WRITE | IN_MOVED_TO | IN_DELETE | IN_MOVED_FROM;
    int wd_sys = inotify_add_watch(ifd, SETTINGS_DIR, mask);
    int wd_app = inotify_add_watch(ifd, SETTINGS_APP_FILES_DIR, mask);
    int wd_tmp = inotify_add_watch(ifd, "/data/local/tmp", IN_CLOSE_WRITE | IN_MOVED_TO);
    if (wd_sys < 0 && wd_app < 0 && wd_tmp < 0) {
        close(ifd);
        return 1;
    }

    char buf[4096] __attribute__((aligned(__alignof__(struct inotify_event))));
    for (;;) {
        ssize_t n = read(ifd, buf, sizeof(buf));
        if (n < 0) {
            if (errno == EINTR) continue;
            usleep(200000);
            continue;
        }
        int need_kb = 0;
        int need_pif = 0;
        int need_tgt = 0;
        for (char *ptr = buf; ptr < buf + n; ) {
            struct inotify_event *ev = (struct inotify_event *)ptr;
            if (ev->len > 0) {
                if (strcmp(ev->name, "keybox.xml") == 0) {
                    need_kb = 1;
                } else if (strcmp(ev->name, "pif.json") == 0) {
                    need_pif = 1;
                } else if (strcmp(ev->name, "app_spoof.json") == 0 ||
                           strcmp(ev->name, "packages.list") == 0 ||
                           strcmp(ev->name, "teesim_custom_targets.txt") == 0) {
                    need_tgt = 1;
                } else if (strcmp(ev->name, ".spoof_sync") == 0) {
                    need_kb = 1;
                    need_pif = 1;
                    need_tgt = 1;
                }
            }
            ptr += sizeof(struct inotify_event) + ev->len;
        }
        if (need_kb || need_pif || need_tgt) {
            usleep(120000);
            sync_all_locked(need_kb, need_pif, need_tgt);
        }
    }
    return 0;
}
