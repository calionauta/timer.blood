# 0001 — UI stack: Blood `pkg/ui` on first principles (not bone-native)

Status: accepted

## Context

timer.blood is a breathing timer and a strength timer (time and/or rep sets, no weight tracking) targeting **Android and macOS desktop**, written in Blood.

Two paths were on the table:

- **Blood's official `pkg/ui`** — part of Blood itself. Ships a macOS desktop backend (AppKit/Metal), an Android Surface driver (`ui.android`, C23 `AndroidApp.h` ABI, Java `BloodView`) and headless test hosts suitable for CI.
- **[bone-native](https://github.com/tuancookiez-hub/bone-native)** — a third-party project on top of Blood, not part of `pkg/ui`. Facts as of evaluation: pure-Blood, iPhone + Android only (no macOS desktop), version v0.1.0, its own view system layered over Blood, and its Android target validated only in an emulator.

This app needs both Android and macOS desktop from one UI codebase, long-lived maintainability, and a way to test session logic (breathing rounds, strength sets, cue planning) without rendering anything.

## Options

### Option A — build on bone-native

Pros

- Ships a ready-made view system, so some screen structure would come for free.

Cons

- **No macOS desktop support at all** — the app's desktop target would be impossible on it, or would force a second UI stack.
- It is **not `pkg/ui`**: adoption means depending on a v0.1.0 third-party layer whose lifetime we do not control, between our UI code and Blood's own ui/platform layer.
- Android validated only in an emulator → unproven on real device for our most timing-sensitive flows.
- To reach macOS we would end up writing against `pkg/ui` anyway, leaving two view systems in one app.

### Option B — build on Blood's `pkg/ui`

Pros

- Official Blood package, so our UI code tracks Blood's own release cadence and platform backends.
- Covers both targets from one codebase: **macOS desktop (AppKit/Metal)** and **Android Surface driver** (`ui.android` with the C23 `AndroidApp.h` ABI and Java `BloodView`).
- **Headless test hosts**: the same UI and state code can be exercised in CI without a display, which keeps breathing/strength state machines and the cue planner cheap to test.
- We own the structure: screen count is small (home/library, two editors, two session players, settings), so a plain view layer is all we need.

Cons

- The view code is ours to write; nothing about bone-native's view system is borrowed.
- Android packaging is not handed to us — we must script the APK assembly ourselves.
- macOS binaries must be built on a Mac.

### Option C — thin platform-native UIs per target (no shared UI)

Out of scope: duplicates all screen logic twice and still needs the headless session core for tests. Rejected as more work for the same coverage.

## Decision

Build the UI on **Blood's `pkg/ui`** in a **shared, pure-Blood UI** that renders on both Android and macOS desktop.

Layering we adopt:

1. **UI-agnostic core, pure Blood** — breathing program/session, strength program/session, cue planner, codec, store interfaces. No UI, platform or clock global dependencies; injectable clock.
2. **Shared UI layer** on `pkg/ui` — screens, theme/typography, breathing animation, driven by the core's state.
3. **Platform adapters only for sound playback and storage** — sound sink and local store implementations; whatever else `pkg/ui`/Blood already provides (window, surface, input, timers) is used as-is.

Explicitly **do not** take a dependency on **bone-native** — it lacks the macOS desktop target the product needs, is v0.1.0 with its own view system, and is not `pkg/ui`.

Borrow from bone-native **only the scripted APK assembly technique**: an offline, scripted pipeline that turns our compiled artifact into an APK with `aapt2` / `javac` / `d8` / `apksigner`. No code, headers or runtime dependency is vendored; only the build recipe idea is reused.

## Consequences

- One UI codebase and one state core serve Android and macOS; no second view system, no duplicate screen logic.
- Session logic and cue planning are headless-testable; UI shells can be smoke-tested on headless hosts.
- We must write and own a scripted Android APK build (manifest, compiled resources with `aapt2`, Java glue compiled with `javac` against the `BloodView`/`AndroidApp.h` surface, dexing via `d8`, signing via `apksigner`), and a macOS bundle/build script.
- Build constraints by platform:
  - **macOS builds happen on a Mac** (AppKit/Metal toolchain is only available there).
  - **Android APK builds happen on Linux** with Android SDK/NDK and JDK provisioned.
  - **This Linux host can verify only** `blood check`, headless tests, and the Android APK build — not the macOS app.
- Upgrading Blood means updating against `pkg/ui` and the `AndroidApp.h` C23 ABI, which is the same surface the platform backends use; no third-party abstraction layer sits in between.
- If macOS support were ever dropped and bone-native matured, Option A could be revisited — not planned.
