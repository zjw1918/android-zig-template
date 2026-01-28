# Agentic Coding Guidelines

This document provides context, commands, and rules for AI agents operating in this repository.
It covers the Android (`Zessage`) and Zig (`zig_common`) components.

## 📂 Project Structure

- **`Zessage/`**: Android application (Kotlin, Jetpack Compose).
  - Uses Gradle for build automation.
- **`zig_common/`**: Common logic/library (Zig).
  - Uses `zig build` system.

---

## 📱 Android (Zessage)

### Build Commands
*Run these commands from the `Zessage/` directory.*

- **Build Debug APK**:
  ```bash
  ./gradlew assembleDebug
  ```
- **Build Release APK**:
  ```bash
  ./gradlew assembleRelease
  ```
- **Clean Build**:
  ```bash
  ./gradlew clean
  ```

### Test Commands
- **Run All Unit Tests**:
  ```bash
  ./gradlew test
  ```
- **Run Instrumented Tests** (Requires device/emulator):
  ```bash
  ./gradlew connectedAndroidTest
  ```
- **Run a Single Unit Test**:
  Use the `--tests` filter with the full class and method name.
  ```bash
  ./gradlew test --tests "com.coolfn.zessage.ExampleUnitTest.addition_isCorrect"
  ```
  *Pattern*: `package.ClassName.methodName`

- **Linting**:
  ```bash
  ./gradlew lint
  ```

### Kotlin & Compose Style Guidelines

**General Kotlin:**
- **Formatting**: Adhere to the official [Kotlin Coding Conventions](https://kotlinlang.org/docs/coding-conventions.html).
- **Naming**:
  - Classes, Interfaces, Objects: `PascalCase`
  - Functions, Properties, Variables: `camelCase`
  - Constants (`const val`): `UPPER_SNAKE_CASE`
  - Packages: `lowercase`, no underscores.
- **Imports**:
  - Avoid wildcard imports (`import foo.*`).
  - Alphabetical ordering within groups (Android, Third-party, Project).
- **Visibility**: Minimize visibility. Use `private` or `internal` where possible.

**Jetpack Compose:**
- **Function Naming**: `@Composable` functions that return `Unit` should use `PascalCase` (Noun-like).
- **Modifiers**:
  - Always accept a `modifier: Modifier = Modifier` as the first optional parameter.
  - Apply the passed `modifier` to the root layout of the component.
- **State**:
  - Hoist state to the caller whenever possible.
  - Use `remember` and `derivedStateOf` to minimize recompositions.
  - State naming: `(noun)Expanded`, `on(Noun)Change`.

**Error Handling**:
- Prefer standard `try-catch` or `runCatching` for scoped operations.
- Avoid swallowing exceptions in empty catch blocks. Log them via `Log.e`.

---

## ⚡ Zig (zig_common)

### Build Commands
*Run these commands from the `zig_common/` directory.*

- **Build Project**:
  ```bash
  zig build
  ```
- **Run Executable**:
  ```bash
  zig build run
  ```
- **Build for Release**:
  ```bash
  zig build -Doptimize=ReleaseSafe
  ```
- **Build JNI Libs for Android**:
  ```bash
  bash build_jni.sh
  ```
  *Builds shared libraries for arm64/x86_64 using NDK headers and copies them to `Zessage/app/src/main/jniLibs`.*
  *Note: The script automatically detects the NDK sysroot path on the build machine.*

### Test Commands
- **Run All Tests** (Module & Exe):
  ```bash
  zig build test
  ```
- **Run Single Test File**:
  Directly invoke `zig test` on the source file.
  ```bash
  zig test src/main.zig
  ```
- **Run Specific Test Case**:
  Use `--test-filter` to match the test name.
  ```bash
  zig test src/main.zig --test-filter "my specific test"
  ```

### Formatting & Style
- **Formatter**: Strict adherence to `zig fmt`.
- **Apply Format**:
  ```bash
  zig fmt .
  ```
- **Check Format**:
  ```bash
  zig fmt --check .
  ```

**Zig Conventions:**
- **Naming**:
  - Functions, Variables, Files: `snake_case`
  - Types (Structs, Enums, Unions): `PascalCase`
- **Memory**:
  - Explicitly pass `Allocator` to functions that allocate.
  - Use `defer` immediately after allocation to ensure cleanup.
  - Use `errdefer` to clean up on failure.
- **Error Handling**:
  - Use Zig's Error Union types (`!T`).
  - Handle errors explicitly using `try`, `catch`, or `if (res) |val| else |err|`.
  - Do not use `try` in `main` without a catch or returning `!void`.

---

## 🤖 General Agent Rules

### Workflow
1. **Discovery**: specific commands `glob` and `grep` are preferred over broad `ls -R`.
2. **Reading**: Read configuration files (`build.gradle.kts`, `build.zig`) before making changes to understand dependencies.
3. **Paths**: Always use **absolute paths** for file modifications.
4. **Verification**:
   - After editing Kotlin files, run `./gradlew test` (or specific test).
   - After editing Zig files, run `zig build` or `zig fmt`.

### Response Guidelines
- **Conciseness**: Provide code and minimal explanation.
- **No Chatter**: Avoid "I have updated the file..." or "Here is the code...".
- **Safety**: Do not commit secrets. Check for `.env` or hardcoded keys.

### Git Conventions
- **Commit Messages**: Use Conventional Commits.
  - `feat: ...` for new features.
  - `fix: ...` for bug fixes.
  - `refactor: ...` for code changes without behavior change.
  - `chore: ...` for build/tooling updates.

### Tool Usage Hints
- Use `bash` for running builds and tests.
- Use `edit` for small, precise code changes.
- Use `write` only when creating new files or replacing entire file contents (use with caution).
