/*
 * ff_keycheck.c — Ultra-lightweight, zero-dependency static ARM64 volume-key reader
 * for TWRP / OrangeFox recovery installers (works even when /system/bin/getevent
 * or /system/bin/linker64 is absent from the recovery ramdisk).
 *
 * Build (Termux / Android NDK clang):
 *   clang -ffreestanding -fno-builtin -fno-stack-protector -nostdlib -static -Os \
 *         -Wl,--build-id=none -Wl,-z,noexecstack -s \
 *         patcher/src/ff_keycheck.c -o patcher/prebuilt/ff_keycheck
 *
 * Usage:
 *   ff_keycheck [timeout_sec] [optional_test_event_file]
 *
 * Output (stdout) & exit code:
 *   INSTALL\n   (exit 42) — KEY_VOLUMEUP (115) pressed
 *   ROLLBACK\n  (exit 41) — KEY_VOLUMEDOWN (114) pressed
 *   TIMEOUT\n   (exit  0) — timed out without volume key press
 *   NO_INPUT\n  (exit  2) — no readable /dev/input/event* devices
 */

#include <stdint.h>

#define NR_ioctl         29L
#define NR_openat        56L
#define NR_close         57L
#define NR_read          63L
#define NR_write         64L
#define NR_ppoll         73L
#define NR_exit_group    94L
#define NR_clock_gettime 113L

#define AT_FDCWD         (-100L)
#define O_RDONLY         0L
#define O_NONBLOCK       2048L
#define CLOCK_MONOTONIC  1L
#define POLLIN           1
#define POLLERR          8
#define POLLHUP          16
#define POLLNVAL         32

#define EV_KEY           1
#define KEY_VOLUMEDOWN   114
#define KEY_VOLUMEUP     115
#define EVIOCGBIT_KEY_96 0x80604521UL

#define MAX_FDS          32

struct ff_pollfd {
    int32_t fd;
    int16_t events;
    int16_t revents;
};

struct ff_timespec {
    int64_t tv_sec;
    int64_t tv_nsec;
};

struct ff_input_event {
    int64_t tv_sec;
    int64_t tv_usec;
    uint16_t type;
    uint16_t code;
    int32_t value;
};

static inline long sys1(long n, long a0) {
    register long x8 __asm__("x8") = n;
    register long x0 __asm__("x0") = a0;
    __asm__ volatile("svc #0" : "+r"(x0) : "r"(x8) : "memory");
    return x0;
}

static inline long sys2(long n, long a0, long a1) {
    register long x8 __asm__("x8") = n;
    register long x0 __asm__("x0") = a0;
    register long x1 __asm__("x1") = a1;
    __asm__ volatile("svc #0" : "+r"(x0) : "r"(x8), "r"(x1) : "memory");
    return x0;
}

static inline long sys3(long n, long a0, long a1, long a2) {
    register long x8 __asm__("x8") = n;
    register long x0 __asm__("x0") = a0;
    register long x1 __asm__("x1") = a1;
    register long x2 __asm__("x2") = a2;
    __asm__ volatile("svc #0" : "+r"(x0) : "r"(x8), "r"(x1), "r"(x2) : "memory");
    return x0;
}

static inline long sys4(long n, long a0, long a1, long a2, long a3) {
    register long x8 __asm__("x8") = n;
    register long x0 __asm__("x0") = a0;
    register long x1 __asm__("x1") = a1;
    register long x2 __asm__("x2") = a2;
    register long x3 __asm__("x3") = a3;
    __asm__ volatile("svc #0" : "+r"(x0) : "r"(x8), "r"(x1), "r"(x2), "r"(x3) : "memory");
    return x0;
}

static inline long sys5(long n, long a0, long a1, long a2, long a3, long a4) {
    register long x8 __asm__("x8") = n;
    register long x0 __asm__("x0") = a0;
    register long x1 __asm__("x1") = a1;
    register long x2 __asm__("x2") = a2;
    register long x3 __asm__("x3") = a3;
    register long x4 __asm__("x4") = a4;
    __asm__ volatile("svc #0" : "+r"(x0) : "r"(x8), "r"(x1), "r"(x2), "r"(x3), "r"(x4) : "memory");
    return x0;
}

static void write_str(const char *s) {
    long len = 0;
    while (s[len]) len++;
    (void)sys3(NR_write, 1, (long)s, len);
}

static long parse_uint(const char *s, long defval) {
    if (!s || !*s) return defval;
    long v = 0;
    while (*s >= '0' && *s <= '9') {
        v = v * 10 + (*s - '0');
        s++;
    }
    return v > 0 ? v : defval;
}

static void format_event_path(char *buf, int idx) {
    const char *pfx = "/dev/input/event";
    int p = 0;
    while (pfx[p]) {
        buf[p] = pfx[p];
        p++;
    }
    if (idx >= 10) {
        buf[p++] = (char)('0' + (idx / 10));
    }
    buf[p++] = (char)('0' + (idx % 10));
    buf[p] = '\0';
}

static int has_vol_keys(int fd) {
    uint8_t bits[96];
    for (int i = 0; i < 96; i++) bits[i] = 0;
    if (sys3(NR_ioctl, fd, (long)EVIOCGBIT_KEY_96, (long)bits) < 0) {
        return 0;
    }
    int has_up = (bits[KEY_VOLUMEUP / 8] >> (KEY_VOLUMEUP % 8)) & 1;
    int has_dn = (bits[KEY_VOLUMEDOWN / 8] >> (KEY_VOLUMEDOWN % 8)) & 1;
    return has_up || has_dn;
}

static int64_t now_ms(void) {
    struct ff_timespec ts;
    ts.tv_sec = 0;
    ts.tv_nsec = 0;
    (void)sys2(NR_clock_gettime, CLOCK_MONOTONIC, (long)&ts);
    return ts.tv_sec * 1000LL + ts.tv_nsec / 1000000LL;
}

static void close_all(struct ff_pollfd *pfds, int n) {
    for (int i = 0; i < n; i++) {
        if (pfds[i].fd >= 0) {
            (void)sys1(NR_close, pfds[i].fd);
        }
    }
}

int ff_main(long argc, char **argv) {
    long timeout_sec = 15;
    if (argc >= 2 && argv[1]) {
        timeout_sec = parse_uint(argv[1], 15);
    }

    struct ff_pollfd pfds[MAX_FDS];
    int nfds = 0;
    int test_mode = 0;

    if (argc >= 3 && argv[2] && argv[2][0]) {
        test_mode = 1;
        long fd = sys4(NR_openat, AT_FDCWD, (long)argv[2], O_RDONLY | O_NONBLOCK, 0);
        if (fd >= 0) {
            pfds[nfds].fd = (int32_t)fd;
            pfds[nfds].events = POLLIN;
            pfds[nfds].revents = 0;
            nfds++;
        }
    } else {
        int all_fds[MAX_FDS];
        int all_count = 0;
        char path[32];

        for (int i = 0; i < MAX_FDS; i++) {
            format_event_path(path, i);
            long fd = sys4(NR_openat, AT_FDCWD, (long)path, O_RDONLY | O_NONBLOCK, 0);
            if (fd < 0) continue;

            if (has_vol_keys((int)fd)) {
                pfds[nfds].fd = (int32_t)fd;
                pfds[nfds].events = POLLIN;
                pfds[nfds].revents = 0;
                nfds++;
            } else if (all_count < MAX_FDS) {
                all_fds[all_count++] = (int)fd;
            } else {
                (void)sys1(NR_close, fd);
            }
        }

        if (nfds > 0) {
            /* Keep only volume-capable input devices */
            for (int i = 0; i < all_count; i++) {
                (void)sys1(NR_close, all_fds[i]);
            }
        } else {
            /* Fallback: poll all opened /dev/input/event* if EVIOCGBIT matched none */
            for (int i = 0; i < all_count && nfds < MAX_FDS; i++) {
                pfds[nfds].fd = (int32_t)all_fds[i];
                pfds[nfds].events = POLLIN;
                pfds[nfds].revents = 0;
                nfds++;
            }
        }
    }

    if (nfds == 0) {
        write_str("NO_INPUT\n");
        return 2;
    }

    /* Drain stale pre-existing input events in live recovery mode */
    if (!test_mode) {
        struct ff_input_event dump[8];
        for (int i = 0; i < nfds; i++) {
            for (int k = 0; k < 16; k++) {
                long r = sys3(NR_read, pfds[i].fd, (long)dump, (long)sizeof(dump));
                if (r <= 0) break;
            }
        }
    }

    int64_t deadline = now_ms() + timeout_sec * 1000LL;
    struct ff_input_event ev;

    for (;;) {
        int64_t rem = deadline - now_ms();
        if (rem <= 0) {
            close_all(pfds, nfds);
            write_str("TIMEOUT\n");
            return 0;
        }

        struct ff_timespec ts;
        ts.tv_sec = rem / 1000LL;
        ts.tv_nsec = (rem % 1000LL) * 1000000LL;

        for (int i = 0; i < nfds; i++) pfds[i].revents = 0;
        long pr = sys5(NR_ppoll, (long)pfds, (long)nfds, (long)&ts, 0, 8);
        if (pr == 0) {
            close_all(pfds, nfds);
            write_str("TIMEOUT\n");
            return 0;
        }
        if (pr < 0) {
            /* EINTR (-4): retry until deadline */
            if (pr == -4) continue;
            close_all(pfds, nfds);
            write_str("NO_INPUT\n");
            return 2;
        }

        int any_readable = 0;
        int alive_fds = 0;
        for (int i = 0; i < nfds; i++) {
            if (pfds[i].fd < 0) continue;
            if (pfds[i].revents & POLLIN) {
                for (;;) {
                    long r = sys3(NR_read, pfds[i].fd, (long)&ev, (long)sizeof(ev));
                    if (r < (long)sizeof(ev)) break;
                    any_readable = 1;
                    if (ev.type == EV_KEY && ev.value == 1) {
                        if (ev.code == KEY_VOLUMEUP) {
                            close_all(pfds, nfds);
                            write_str("INSTALL\n");
                            return 42;
                        }
                        if (ev.code == KEY_VOLUMEDOWN) {
                            close_all(pfds, nfds);
                            write_str("ROLLBACK\n");
                            return 41;
                        }
                    }
                }
            }
            if (pfds[i].revents & (POLLERR | POLLHUP | POLLNVAL)) {
                (void)sys1(NR_close, pfds[i].fd);
                pfds[i].fd = -1;
            } else {
                alive_fds++;
            }
        }

        if (test_mode && !any_readable) {
            close_all(pfds, nfds);
            write_str("TIMEOUT\n");
            return 0;
        }
        if (alive_fds == 0) {
            write_str("NO_INPUT\n");
            return 2;
        }
    }
}

__attribute__((naked)) void _start(void) {
    __asm__ volatile(
        "ldr x0, [sp]\n"
        "add x1, sp, #8\n"
        "bl ff_main\n"
        "mov x8, #94\n"
        "svc #0\n"
    );
}
