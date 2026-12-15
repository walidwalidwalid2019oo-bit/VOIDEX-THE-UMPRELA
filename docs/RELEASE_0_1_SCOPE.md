# VOIDEX THE UMBRELLA — Release 0.1 Scope

**Target milestone:** 2027-01-12  
**Release posture:** foundation preview, not feature-complete ecosystem  
**Status:** proposed scope; acceptance must be demonstrated by CI and a device test.

## Release promise

Release 0.1 should prove that VOIDEX is a coherent, installable Android-first shell with a clear module model, safe navigation, and stable visual identity. It must not imply that every planned room, cloud service, AI provider, or hardware integration is already implemented.

## P0 — required for the foundation preview

- A clean-checkout Android debug build succeeds in CI.
- The app launches on a supported Android device and displays the VOIDEX identity.
- A responsive home/navigation shell works on the target phone form factor.
- The module catalog has stable IDs, display names, status, and explicit capability declarations.
- Unavailable modules are clearly marked as planned or experimental; no dead control pretends to work.
- Module boundaries are tested: a module cannot access another module's private data by importing its implementation.
- Identity and authorization contracts are documented; privileged actions deny by default.
- No secrets, signing credentials, or private user data are committed.
- A concise privacy/security notice explains which features are local, remote, or not yet available.

## P1 — only after P0 is stable

- PICKEL, VEXA, and GAIA appear as separate module entries with independent identity, settings, and capability boundaries.
- GAIA's seven systems are represented as GAIA-owned subsystems: GAIA, APOLLO, HEPHAESTUS, MINERVA, ARTEMIS, POSEIDON, and DEMETER.
- Vault remains a locked design/prototype until encryption, key handling, recovery, and independent review are complete.
- Record Room, MP3 Room, Photo Lab, Voice Lab, Video Lab, Stories, PURPLE HAZE, Websites, Development, defensive Cybersecurity, and AEROS may be catalogued as planned/experimental rooms.
- Shared service interfaces may be documented, but cloud sync, search, maps, automation, and multi-model routing must not be advertised as operational until implemented and tested.

## Explicitly out of scope for 0.1

- Production cloud accounts, cross-device sync, or hosted storage.
- Real payments, subscriptions, or public deployment.
- Production-grade encrypted Vault or claims of end-to-end encryption.
- Unreviewed AI provider integrations or automatic background actions.
- Drone hardware control, autonomous flight, or flight authorization workflows.
- A complete music/video production suite or a complete game library.
- Any feature that needs secrets embedded in the mobile application.

## Release gates

### Gate A — source and CI
- `flutter pub get` succeeds from a clean checkout.
- `flutter analyze --fatal-infos` succeeds.
- `flutter test` succeeds.
- `flutter build apk --debug` succeeds.
- CI uploads the resulting debug APK artifact.

### Gate B — device smoke test
- Install the CI-produced APK on a real supported Android device.
- Launch, navigate between available screens, return to home, and relaunch.
- Check layout overflow, keyboard behavior, back navigation, and app restart.
- Record device model, Android version, APK commit SHA, and test outcome.

### Gate C — security and honesty
- No credentials or private data in repository history.
- Every visible action either works or is explicitly disabled/labeled planned.
- Permissions are checked at the service boundary, not only hidden in the UI.
- No claim of encryption, cloud sync, AI execution, or hardware control without evidence.

## Suggested delivery order

1. Resolve the Android host scaffold and package/application ID decision (tracked by Issue #6).
2. Stabilize the module registry and module-boundary tests (PR #4).
3. Review and integrate the identity/authorization contract (PR #5).
4. Complete the home shell and honest module-status presentation.
5. Run the release gates and publish a private/test-only preview artifact before considering any public release.

## Change control

Any proposed addition to 0.1 must identify the P0 requirement it supports, its security/privacy impact, its test evidence, and what existing scope it displaces. Prefer a smaller verified preview over a broad collection of unfinished rooms.
