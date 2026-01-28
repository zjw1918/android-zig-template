# Zessage - Android + Zig Integration Demo

A demonstration project showcasing how to integrate Zig native code with Android applications using JNI (Java Native Interface). This project features computing-intensive algorithms written in Zig, called from a modern Android app built with Kotlin and Jetpack Compose.

## 🎯 Project Overview

This project demonstrates:
- **Zig Native Library**: High-performance computing algorithms written in Zig
- **JNI Integration**: Seamless communication between Android (Kotlin) and Zig
- **Modern Android UI**: Material Design 3 with Jetpack Compose
- **Asynchronous Execution**: Non-blocking UI with Kotlin coroutines
- **Elegant Logging**: Custom Android logging wrapper for Zig

## 🏗️ Project Structure

```
demo-android-zig/
├── Zessage/                    # Android application
│   └── app/
│       └── src/main/
│           ├── java/com/coolfn/zessage/
│           │   └── MainActivity.kt      # Main Android activity with UI
│           └── jniLibs/                 # Native libraries (.so files)
│               ├── arm64-v8a/           # ARM64 devices
│               └── x86_64/              # x86_64 emulators
│
└── zig_common/                 # Zig native library
    ├── src/
    │   ├── root.zig            # JNI export functions
    │   ├── util_math.zig       # Computing intensive algorithms
    │   └── android_log.zig     # Android logging wrapper
    ├── build.zig               # Zig build configuration
    ├── build_jni.sh            # Build script for Android
    └── ANDROID_LOG_USAGE.md    # Logging documentation
```

## ✨ Features

### Computing Algorithms
1. **Fibonacci Calculator**: Recursive Fibonacci computation (intentionally inefficient for demonstration)
   - Calculates the 35th Fibonacci number: 9,227,465
   - Time complexity: O(2^n)

2. **Prime Counter**: Counts prime numbers up to a given limit
   - Counts primes up to 1,000,000: 78,498 primes
   - Uses trial division algorithm
   - Time complexity: O(n√n)

### Android UI
- **Material Design 3**: Modern, beautiful interface
- **Jetpack Compose**: Declarative UI framework
- **Async Execution**: Background computation with coroutines
- **Loading Indicators**: Visual feedback during computation
- **Result Display**: Results shown in Material Design cards
- **Error Handling**: Graceful error messages

### Zig Features
- **Type-Safe JNI**: Clean wrapper functions for Java interop
- **Elegant Logging**: Custom Android logging module with Zig-style formatting
- **Cross-Platform Build**: Supports ARM64 (devices) and x86_64 (emulators)
- **Zero-Cost Abstractions**: Efficient native code

## 🚀 Getting Started

### Prerequisites

- **Android Studio**: Latest version with Android SDK
- **Android NDK**: Version 27.2.12479018 or compatible
- **Zig**: Version 0.11.0 or later
- **Git Bash** (Windows) or standard shell (Linux/macOS)

### Building the Project

#### Step 1: Build the Zig Native Library

```bash
cd zig_common
./build_jni.sh
```

This will:
- Build the Zig library for ARM64 (physical devices)
- Build the Zig library for x86_64 (emulators)
- Copy the compiled `.so` files to the Android project

#### Step 2: Build and Run the Android App

**Option A: Using Gradle**
```bash
cd Zessage
./gradlew assembleDebug
./gradlew installDebug
```

**Option B: Using Android Studio**
1. Open the `Zessage` folder in Android Studio
2. Click "Run" or press Shift+F10

## 📱 Using the App

1. **Launch the app** on your Android device or emulator
2. **See the greeting**: "Hello from Zig (via jni.h)!" displayed at the top
3. **Click "Calculate Fibonacci(35)"**: 
   - Computes the 35th Fibonacci number
   - Takes a few seconds (intentionally slow for demonstration)
   - Result: 9,227,465
4. **Click "Count Primes up to 1,000,000"**:
   - Counts all prime numbers up to 1 million
   - Takes a few seconds
   - Result: 78,498 primes

## 🔧 Technical Details

### JNI Integration

The Zig functions are exported with JNI naming convention:

```zig
export fn Java_com_coolfn_zessage_MainActivity_calculateFibonacci(
    env: *c.JNIEnv, 
    clazz: c.jclass, 
    n: c.jint
) c.jlong {
    // Implementation
}
```

Called from Kotlin:
```kotlin
external fun calculateFibonacci(n: Int): Long
```

### Android Logging

The project includes a custom logging wrapper (`android_log.zig`) that provides:

```zig
// Before (C-style)
_ = c.__android_log_print(c.ANDROID_LOG_INFO, "Zig", "Result: %llu", result);

// After (Zig-style)
log.info("Result: {d}", .{result});
```

### Build Configuration

The Zig build system is configured to:
- Target Android API level 24 (Android 7.0+)
- Link against Android's `liblog` for logging
- Support multiple architectures (ARM64, x86_64)
- Use Android NDK sysroot for headers

## 📊 Performance

Typical execution times on a modern Android device:
- **Fibonacci(35)**: ~50-100ms
- **Count Primes(1,000,000)**: ~200-500ms

*Note: Times vary based on device performance*

## 🐛 Debugging

### View Logs

```bash
# View all Zig logs
adb logcat -s Zig

# View all logs
adb logcat

# Clear logs and view new ones
adb logcat -c && adb logcat -s Zig
```

### Common Issues

1. **NDK not found**: Update `NDK_SYSROOT` path in `build_jni.sh`
2. **Build fails**: Ensure Zig version is 0.15.0 or later
3. **App crashes**: Check logcat for JNI errors

## 🎓 Learning Resources

This project demonstrates:
- **JNI Basics**: How to call native code from Android
- **Zig for Android**: Building Zig libraries for Android
- **Cross-Platform Development**: Supporting multiple architectures
- **Modern Android Development**: Jetpack Compose, Coroutines, Material Design 3
- **Performance Optimization**: Using native code for intensive computations

## 🤝 Contributing

This is a demonstration project. Feel free to:
- Fork and experiment
- Add more computing algorithms
- Improve the UI
- Optimize performance
- Add more architectures (ARM32, x86)

## 📄 License

This project is provided as-is for educational and demonstration purposes.

## 🙏 Acknowledgments

- **Zig Programming Language**: For making systems programming accessible
- **Android Open Source Project**: For the excellent NDK and tools
- **Jetpack Compose**: For modern Android UI development

## 📞 Support

For issues or questions:
1. Check the documentation in this README
2. Review the implementation summary
3. Check Android logcat for error messages
4. Ensure all prerequisites are installed correctly

---

**Built with ❤️ using Zig and Kotlin**
