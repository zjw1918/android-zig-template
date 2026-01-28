const std = @import("std");

const c = @cImport({
    @cInclude("android/log.h");
});

/// Android log priority levels
pub const Priority = enum(c_int) {
    unknown = c.ANDROID_LOG_UNKNOWN,
    default = c.ANDROID_LOG_DEFAULT,
    verbose = c.ANDROID_LOG_VERBOSE,
    debug = c.ANDROID_LOG_DEBUG,
    info = c.ANDROID_LOG_INFO,
    warn = c.ANDROID_LOG_WARN,
    err = c.ANDROID_LOG_ERROR,
    fatal = c.ANDROID_LOG_FATAL,
    silent = c.ANDROID_LOG_SILENT,
};

/// Default log tag for the application
const DEFAULT_TAG = "Zig";

/// Print a log message with the specified priority and tag
pub fn print(priority: Priority, tag: [*:0]const u8, comptime fmt: []const u8, args: anytype) void {
    var buf: [1024]u8 = undefined;
    const message = std.fmt.bufPrintZ(&buf, fmt, args) catch {
        _ = c.__android_log_print(@intFromEnum(Priority.err), tag, "Log message too long or formatting error");
        return;
    };
    _ = c.__android_log_print(@intFromEnum(priority), tag, "%s", message.ptr);
}

/// Convenience functions for common log levels
pub fn verbose(comptime fmt: []const u8, args: anytype) void {
    print(.verbose, DEFAULT_TAG, fmt, args);
}

pub fn debug(comptime fmt: []const u8, args: anytype) void {
    print(.debug, DEFAULT_TAG, fmt, args);
}

pub fn info(comptime fmt: []const u8, args: anytype) void {
    print(.info, DEFAULT_TAG, fmt, args);
}

pub fn warn(comptime fmt: []const u8, args: anytype) void {
    print(.warn, DEFAULT_TAG, fmt, args);
}

pub fn err(comptime fmt: []const u8, args: anytype) void {
    print(.err, DEFAULT_TAG, fmt, args);
}

pub fn fatal(comptime fmt: []const u8, args: anytype) void {
    print(.fatal, DEFAULT_TAG, fmt, args);
}

/// Tagged logging - allows custom tag per call
pub const tagged = struct {
    pub fn verbose(tag: [*:0]const u8, comptime fmt: []const u8, args: anytype) void {
        print(.verbose, tag, fmt, args);
    }

    pub fn debug(tag: [*:0]const u8, comptime fmt: []const u8, args: anytype) void {
        print(.debug, tag, fmt, args);
    }

    pub fn info(tag: [*:0]const u8, comptime fmt: []const u8, args: anytype) void {
        print(.info, tag, fmt, args);
    }

    pub fn warn(tag: [*:0]const u8, comptime fmt: []const u8, args: anytype) void {
        print(.warn, tag, fmt, args);
    }

    pub fn err(tag: [*:0]const u8, comptime fmt: []const u8, args: anytype) void {
        print(.err, tag, fmt, args);
    }

    pub fn fatal(tag: [*:0]const u8, comptime fmt: []const u8, args: anytype) void {
        print(.fatal, tag, fmt, args);
    }
};
