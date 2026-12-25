// Captures the ANativeActivity JNI context for the Blood app entry.
#if defined(__ANDROID__)
#include <android/native_activity.h>
#include <jni.h>
#include <stdint.h>
#include <string.h>

__asm__(".section .deplibs,\"MS\",%0x6fff4c04,1\n.asciz \"android\"\n.asciz \"log\"\n.previous");

static JavaVM *timer_blood_vm;
static JNIEnv *timer_blood_env;

void timer_blood_android_attach(ANativeActivity *activity) {
    timer_blood_vm = activity->vm;
    timer_blood_env = activity->env;
}

uint64_t timer_blood_android_env(void) {
    return (uint64_t)(uintptr_t)timer_blood_env;
}

uint64_t timer_blood_android_vm(void) {
    return (uint64_t)(uintptr_t)timer_blood_vm;
}
#else
#include <stdint.h>

void timer_blood_android_attach(void *activity) { (void)activity; }
uint64_t timer_blood_android_env(void) { return 0u; }
uint64_t timer_blood_android_vm(void) { return 0u; }
#endif
