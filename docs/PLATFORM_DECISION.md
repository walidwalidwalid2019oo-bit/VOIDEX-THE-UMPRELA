# Platform Decision: Android-first, cross-platform

**Status:** Initial decision

## Decision

Use **Flutter and Dart** for the first application shell.

- Android is the first release target.
- Flutter keeps the UI codebase portable to iOS, web and desktop later.
- Platform-specific capabilities must be isolated behind service interfaces.
- Do not promise support on another platform until that target is built and tested.

## Why this fits the current project

The product starts on Android but is intended to grow beyond one platform. Flutter allows one primary UI codebase while retaining the option to add platform-specific implementations when needed.

## Initial technical boundaries

- Keep presentation widgets separate from business logic and data access.
- Use feature folders/modules as the app grows.
- Keep secrets out of source code and client bundles.
- Add authentication, storage, sync and AI integrations only after their security and failure behavior are designed.
- Prefer local functionality first where practical; make cloud features explicit and optional.
- Test on a real Android device before calling a feature complete.

## Current limitation

This repository currently contains the Dart app entry point and package manifest. A full Flutter platform scaffold (including Android Gradle wrapper and native project files) must be generated with the Flutter SDK, then committed. No APK has been built or tested yet.
