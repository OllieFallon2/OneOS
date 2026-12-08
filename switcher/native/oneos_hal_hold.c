// oneos_hal_hold: keeps One UI 9's lazy AIDL HALs running for an Android 13 guest session.
//
// One UI 9's vendor starts some HALs only on request and stops them once nothing holds them (init
// `interface aidl ...`, `disabled`, `oneshot`; servicemanager's client callbacks). One UI 5.1 ran the
// same HALs from boot, and its native libbinder waits for a service by polling every second. So each
// time such a HAL had gone idle, the next guest call waited a full second for it: Gallery and Video
// Player stuttered for a second whenever a paused video was scrubbed again (mediaserver's
// getCurrentFrame -> libimageconverter -> vendor.samsung.hardware.media.converter, 2026-12-08).
//
// This holds a reference to each named service, as a client of One UI 9's servicemanager, so the HAL
// stays up as it did on One UI 5.1. A service that is not declared is skipped; one that dies is fetched
// again on the next round (every 30 s). Started by oneos_switch.sh, ended by return_to_oneui.sh.
//
// Usage: oneos_hal_hold <instance>...   e.g. vendor.samsung.hardware.media.converter.ISehColorConverterStore/default
#include <android/binder_ibinder.h>
#include <dlfcn.h>
#include <stdbool.h>
#include <stdio.h>
#include <time.h>
#include <unistd.h>

#define MAX_HELD 16

// Platform calls the NDK has no headers for, from the phone's libbinder_ndk.so (as oneos_btaudio).
static bool (*isDeclared)(const char*);
static AIBinder* (*waitForService)(const char*);
static bool (*setThreads)(uint32_t);

static void say(const char* what, const char* name) {
    char ts[16];
    time_t now = time(NULL);
    strftime(ts, sizeof ts, "%H:%M:%S", localtime(&now));
    printf("%s %s: %s\n", ts, name, what);
    fflush(stdout);
}

int main(int argc, char** argv) {
    if (argc < 2 || argc - 1 > MAX_HELD) {
        fprintf(stderr, "usage: %s <instance>... (at most %d)\n", argv[0], MAX_HELD);
        return 2;
    }
    void* h = dlopen("libbinder_ndk.so", RTLD_NOW);
    if (h != NULL) {
        isDeclared = (bool (*)(const char*))dlsym(h, "AServiceManager_isDeclared");
        waitForService = (AIBinder* (*)(const char*))dlsym(h, "AServiceManager_waitForService");
        setThreads = (bool (*)(uint32_t))dlsym(h, "ABinderProcess_setThreadPoolMaxThreadCount");
    }
    if (isDeclared == NULL || waitForService == NULL) {
        fprintf(stderr, "oneos_hal_hold: libbinder_ndk.so without AServiceManager_isDeclared/waitForService\n");
        return 1;
    }
    if (setThreads != NULL) setThreads(0);
    AIBinder* held[MAX_HELD] = {0};
    int skipped[MAX_HELD] = {0};
    for (;;) {
        for (int i = 0; i < argc - 1; i++) {
            const char* name = argv[i + 1];
            if (skipped[i]) continue;
            if (held[i] != NULL) {
                if (AIBinder_isAlive(held[i])) continue;
                AIBinder_decStrong(held[i]);
                held[i] = NULL;
                say("died, fetching it again", name);
            }
            if (!isDeclared(name)) {
                skipped[i] = 1;
                say("not declared on this phone, skipped", name);
                continue;
            }
            held[i] = waitForService(name);
            say(held[i] != NULL ? "held" : "could not be fetched, trying again later", name);
        }
        sleep(30);
    }
}
