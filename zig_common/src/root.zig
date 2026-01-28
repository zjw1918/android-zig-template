const std = @import("std");
const util_math = @import("util_math.zig");
const log = @import("android_log.zig");

const c = @cImport({
    @cInclude("jni.h");
});

export fn Java_com_coolfn_zessage_MainActivity_stringFromZig(env: *c.JNIEnv, clazz: c.jclass) c.jstring {
    _ = clazz;
    log.info("Hello from Zig JNI!", .{});
    const message = "Hello from Zig (via jni.h)!";
    return env.*.*.NewStringUTF.?(env, message);
}

/// JNI wrapper for Fibonacci calculation
/// Calculates the nth Fibonacci number using recursive approach
export fn Java_com_coolfn_zessage_MainActivity_calculateFibonacci(env: *c.JNIEnv, clazz: c.jclass, n: c.jint) c.jlong {
    _ = env;
    _ = clazz;

    const input: u32 = @intCast(n);
    log.info("Calculating Fibonacci for n={d}", .{n});

    const result = util_math.fibonacciRecursive(input);

    log.info("Fibonacci result: {d}", .{result});
    return @intCast(result);
}

/// JNI wrapper for prime counting
/// Counts the number of prime numbers up to n
export fn Java_com_coolfn_zessage_MainActivity_countPrimes(env: *c.JNIEnv, clazz: c.jclass, n: c.jint) c.jint {
    _ = env;
    _ = clazz;

    const input: u32 = @intCast(n);
    log.info("Counting primes up to n={d}", .{n});

    const result = util_math.countPrimesUpTo(input);

    log.info("Prime count result: {d}", .{result});
    return @intCast(result);
}
