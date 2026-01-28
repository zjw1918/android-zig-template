const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // Option to pass Android sysroot path
    const android_sysroot = b.option([]const u8, "android-sysroot", "Path to Android NDK sysroot");

    // Android Shared Library
    // This builds libzessage_zig.so
    const lib = b.addLibrary(.{
        .linkage = .dynamic,
        .name = "zessage_zig",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/root.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });

    // Manual handling of Android headers instead of linkLibC()
    // This allows @cImport to find jni.h and android/log.h
    if (android_sysroot) |sysroot| {
        // Generic headers (jni.h, stdio.h, etc.)
        const inc_usr = b.fmt("{s}/usr/include", .{sysroot});
        lib.addIncludePath(.{ .cwd_relative = inc_usr });

        // Arch-specific headers (asm/types.h etc.)
        // We need to map Zig target arch to Android include dir name
        const arch_dir = switch (target.result.cpu.arch) {
            .aarch64 => "aarch64-linux-android",
            .x86_64 => "x86_64-linux-android",
            else => @panic("Unsupported architecture for Android build"),
        };
        const inc_arch = b.fmt("{s}/usr/include/{s}", .{ sysroot, arch_dir });
        lib.addIncludePath(.{ .cwd_relative = inc_arch });

        // Add library paths for linking system libraries (like liblog)
        // We use API level 24 (Android 7.0) to match minSdk
        const lib_dir = b.fmt("{s}/usr/lib/{s}/24", .{ sysroot, arch_dir });
        lib.addLibraryPath(.{ .cwd_relative = lib_dir });
    }

    lib.linkSystemLibrary("log");

    // Dynamically generate libc.txt content based on target architecture
    if (android_sysroot) |sysroot| {
        const arch_dir = switch (target.result.cpu.arch) {
            .aarch64 => "aarch64-linux-android",
            .x86_64 => "x86_64-linux-android",
            else => @panic("Unsupported architecture for Android build"),
        };

        const include_dir = b.fmt("{s}/usr/include", .{sysroot});
        const sys_include_dir = b.fmt("{s}/usr/include/{s}", .{ sysroot, arch_dir });
        const crt_dir = b.fmt("{s}/usr/lib/{s}/24", .{ sysroot, arch_dir });

        const libc_content = b.fmt(
            \\include_dir={s}
            \\sys_include_dir={s}
            \\crt_dir={s}
            \\msvc_lib_dir=
            \\kernel32_lib_dir=
            \\gcc_dir=
        , .{ include_dir, sys_include_dir, crt_dir });

        const libc_step = b.addWriteFiles();
        const libc_file = libc_step.add("libc.txt", libc_content);
        lib.setLibCFile(libc_file);
    }

    // lib.linkLibC(); // Do not use standard libc linking when targeting Android NDK manually

    b.installArtifact(lib);

    // Existing Module (Optional, kept for compatibility)
    // Removed to simplify build during JNI focus
    // const mod = b.addModule("zig_common", .{ ... });

    // Existing Executable (CLI tool using the common logic)
    // Only build this if NOT building for Android to avoid libc issues
    if (target.result.os.tag != .linux) {
        const mod = b.addModule("zig_common", .{
            .root_source_file = b.path("src/root.zig"),
            .target = target,
        });

        const exe = b.addExecutable(.{
            .name = "zig_common",
            .root_module = b.createModule(.{
                .root_source_file = b.path("src/main.zig"),
                .target = target,
                .optimize = optimize,
                .imports = &.{
                    .{ .name = "zig_common", .module = mod },
                },
            }),
        });
        b.installArtifact(exe);
    }

    // Run step
    // const run_cmd = b.addRunArtifact(exe);
    // run_cmd.step.dependOn(b.getInstallStep());
    // if (b.args) |args| {
    //     run_cmd.addArgs(args);
    // }
    // const run_step = b.step("run", "Run the app");
    // run_step.dependOn(&run_cmd.step);

    // Tests
    // const lib_unit_tests = b.addTest(.{
    //     .root_module = b.createModule(.{
    //         .root_source_file = b.path("src/root.zig"),
    //         .target = target,
    //         .optimize = optimize,
    //     }),
    // });
    // const run_lib_unit_tests = b.addRunArtifact(lib_unit_tests);

    // const exe_unit_tests = b.addTest(.{
    //     .root_module = b.createModule(.{
    //         .root_source_file = b.path("src/main.zig"),
    //         .target = target,
    //         .optimize = optimize,
    //     }),
    // });
    // const run_exe_unit_tests = b.addRunArtifact(exe_unit_tests);

    // const test_step = b.step("test", "Run unit tests");
    // test_step.dependOn(&run_lib_unit_tests.step);
    // test_step.dependOn(&run_exe_unit_tests.step);
}
