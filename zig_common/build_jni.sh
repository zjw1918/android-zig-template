#!/bin/bash
set -e

# This script builds the Zig shared library for Android architectures
# and copies them to the Android project's jniLibs directory.

# Ensure we are in the script's directory (zig_common)
cd "$(dirname "$0")"

OUTPUT_DIR="../Zessage/app/src/main/jniLibs"

# Android NDK Sysroot Path (Adjust as needed or set via env var)
# Using the specific version found on this machine
NDK_SYSROOT="C:/Users/jingwz/scoop/apps/android-clt/11076708/ndk/27.2.12479018/toolchains/llvm/prebuilt/windows-x86_64/sysroot"

if [ ! -d "$NDK_SYSROOT" ]; then
    echo "Error: Android NDK sysroot directory not found at:"
    echo "$NDK_SYSROOT"
    echo "Please update build_jni.sh with the correct path."
    exit 1
fi

# Function to build and copy
build_and_copy() {
    ZIG_TARGET=$1
    ANDROID_ABI=$2
    
    echo "Building for $ZIG_TARGET ($ANDROID_ABI)..."
    zig build -Dtarget=$ZIG_TARGET -Doptimize=ReleaseSafe -Dandroid-sysroot="$NDK_SYSROOT"
    
    DEST="$OUTPUT_DIR/$ANDROID_ABI"
    mkdir -p "$DEST"
    
    # Zig output is in zig-out/lib/libzessage_zig.so
    cp zig-out/lib/libzessage_zig.so "$DEST/"
    echo "Copied to $DEST"
}

# Build for ARM64 (Device)
build_and_copy "aarch64-linux-android.24" "arm64-v8a"

# Build for x86_64 (Emulator)
build_and_copy "x86_64-linux-android.24" "x86_64"

echo "JNI libraries updated successfully (using NDK headers)."
