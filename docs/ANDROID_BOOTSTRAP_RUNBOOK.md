# Android Platform Bootstrap Runbook

**Status:** Ready for implementation  
**Tracking issue:** [#6 — Add and verify the Android platform scaffold](https://github.com/walidwalidwalid2019oo-bit/VOIDEX-THE-UMPRELA/issues/6)  
**Target:** Android-first Flutter application

## Confirmed blocker

The latest inspected CI run for the module-registry pull request is [run #8](https://github.com/walidwalidwalid2019oo-bit/VOIDEX-THE-UMPRELA/actions/runs/48606443337).

Its `verify` job completed these steps successfully:
- dependency installation;
- `flutter analyze --fatal-infos`;
- `flutter test`.

The Android APK build then failed because Flutter could not open:

```text
android/app/build.gradle
PathNotFoundException: No such file or directory
```

The current `main` tree also has no `android/` directory. This confirms a missing Android host scaffold; it is not evidence of a Dart analyzer or unit-test failure.

## Scope and safety

This task adds the standard Flutter Android host project only. It must not:
- replace or rewrite `lib/`, `test/`, `pubspec.yaml`, or existing architecture documents;
- add signing keys, keystores, passwords, API keys, or other secrets;
- change the app's product architecture or introduce a paid service;
- claim an APK is installable until a real build and device test succeed.

Perform the work on a dedicated branch and inspect the complete diff before pushing.

## Implementation procedure

Run from the repository root with a current Flutter stable SDK:

1. Record the working tree and toolchain:
   ```bash
   git status --short
   flutter --version
   flutter doctor -v
   ```

2. Create the Android platform files for the existing Flutter project:
   ```bash
   flutter create --platforms=android --org com.voidex --project-name voidex .
   ```

   If the chosen application ID has already been established elsewhere, preserve that exact ID instead of assuming `com.voidex`. Review Flutter's output carefully.

3. Inspect the generated host configuration:
   ```bash
   find android -maxdepth 4 -type f -print | sort
   git status --short
   git diff --stat
   git diff -- lib test pubspec.yaml
   ```

4. Confirm the application ID, Kotlin/Java package path, Android Gradle Plugin and Gradle wrapper versions are mutually consistent. Do not hand-edit generated Gradle versions without a concrete compatibility error.

5. Verify locally where the Android SDK is available:
   ```bash
   flutter pub get
   flutter analyze --fatal-infos
   flutter test
   flutter build apk --debug
   test -s build/app/outputs/flutter-apk/app-debug.apk
   ```

6. Inspect the full diff, then commit only the intended `android/` scaffold and any strictly necessary generated platform metadata. Keep local build outputs and signing material out of Git.

7. Push the branch and open/update a pull request. Let the existing GitHub Actions workflow repeat analysis, tests and APK build. Confirm the APK artifact exists before marking the task complete.

## Acceptance checklist

- [ ] `android/app/build.gradle` or the generated equivalent expected by the selected Flutter template exists.
- [ ] Android project files are tracked; local SDK/build outputs are not.
- [ ] Existing Dart source, tests and product documentation are preserved.
- [ ] Application ID is intentionally chosen and consistent.
- [ ] `flutter analyze --fatal-infos` passes.
- [ ] `flutter test` passes.
- [ ] `flutter build apk --debug` passes.
- [ ] CI uploads a non-empty `voidex-android-debug` artifact.
- [ ] A debug install/launch smoke test is recorded on a real Android device before claiming device validation.

## Current verification boundary

This runbook is documentation. It does not generate Android files, run Flutter locally, produce an APK, or certify device compatibility. Those checks must be performed by the implementation branch and CI.
