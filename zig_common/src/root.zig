const std = @import("std");

const c = @cImport({
    @cInclude("jni.h");
    @cInclude("android/log.h");
});

export fn Java_com_coolfn_zessage_MainActivity_stringFromZig(env: *c.JNIEnv, clazz: c.jclass) c.jstring {
    _ = clazz;
    _ = c.__android_log_print(c.ANDROID_LOG_INFO, "Zig", "Hello from Zig JNI!");
    const message = "Hello from Zig (via jni.h)!";
    return env.*.*.NewStringUTF.?(env, message);
}
