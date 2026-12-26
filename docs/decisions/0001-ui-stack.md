# 0001 — UI stack: Venule on Blood, Android only

Status: accepted

## Context

The earlier Blood `pkg/ui` shell + separate macOS/Android hosts produced poor UI and doubled
maintenance. The app is now focused on Android only; macOS/desktop code was removed. We compared
three community UI projects before rewriting:

- **blood-native** — React Native Fabric + Expo views; iOS/Android, heavy JS toolchain, not a
  Blood-native view layer.
- **vein** — rich native views, but iOS/macOS/Windows only (no Android).
- **venule** — Blood-native UI framework: View components (rows/cards/fields/switches/choices/
  sheets/steppers/screens/stack), canvas, dark/light look, accessibility, Android host, headless
  `try_app` tests, pinned CLI and APK build.

## Decision

Use **Venule** (pinned CLI 0.0.3, Blood 0.0.23) for the app. It provides functional components and
principles out of the box (accessible buttons/steppers, native screen stack with Back, sheets,
keyboard-aware fields, dark mode, headless tests) while keeping session logic in pure Blood
(`src/core`) and sound synthesis in `src/sound` on the existing `audio` dependency.

## Consequences

- Android-only: no macOS/desktop target, no `pkg/ui` shell or custom native hosts.
- State persistence is handled by Venule `Simple` with `State: std.Json`; `App.forget` clears
  live session fields before saving and a resume snapshot supports interrupted sessions.
- Android build/verification runs through `scripts/venule` / `scripts/build-android.sh`;
  behavior is covered by `src/app_tests.blood` and core/sound tests on the Linux host.
