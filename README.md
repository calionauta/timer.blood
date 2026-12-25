# timer.blood

Timer Blood is a training timer for **Android** and **macOS desktop** with two kinds of practice:

- **Breathing training** — a paced timer over four phases (inspire, hold, expire, hold empty), with
  rounds, an optional prepare lead-in and optional natural variation of the phase lengths from
  round to round.
- **Strength training** — ordered items made of sets timed by clock or by repetitions, with rests
  in between. No weights to log: you only choose times, reps, cadence and rests.

One Blood codebase draws the whole UI with Blood's `ui` package (`pkg/ui`): the shared `shell`
package renders through `ui.app` on macOS and `ui.android` on Android. UI text is English by
  default, with a Português (Brasil) option in Settings.

See `docs/user-guide.md` (pt-BR) for how to use the app.

## Features

- Library of breathing and strength programs stored on the device; start, quick-start the last
  used program, duplicate, delete.
- Breathing editor: phases in 0.5 s steps, 1–999 rounds, prepare 0–60 s, variation per phase
  (any subset of the four phases, amplitude 0–50 %), live first-round preview and round total.
- Strength editor: items with optional name, 1–99 sets, sets of **time** (1 s–3600 s) or **reps**
  (1–999) either manual (tap to complete) or with automatic cadence (0.5–60 s per rep), rest
  between sets, optional rest after an item, live duration estimate.
- Session players: pacer orb with phase countdown (or a static progress ring with reduced
  motion), next-up preview, pause/resume, skip, +15 s on a rest, stop with confirmation, summary.
- Sound: synthesized cues (breathing phases, set end, rest end, countdown, completion) and a
  looping ambient bed during breathing sessions; per-category toggles and volume 0–100.
- Settings: language (English default, Português (Brasil)), sounds, volume, reduced motion, keep screen on (macOS), resume prompt, prepare lead-in.
- Resume: a session snapshot survives app restarts (24 h window) and asks `Resume session?`.
- Platform hosts: Android `NativeActivity` with a JNI `AudioTrack` sink; macOS AppKit window with
  an `AVAudioPlayer` sink and IOKit keep-awake.

## Repository layout

| Path | Contents |
|---|---|
| `core/` | Pure Blood (no host access): breathing and strength models, sessions, cue planner, persistence codecs, validation |
| `sound/` | Cue synthesizer and ambient bed on Blood's `audio` DSP package |
| `platform/` | Local store over `std.sys.Fs` (atomic writes, backups, snapshot staleness), sound-sink interfaces and feeder |
| `shell/` | Shared UI on `pkg/ui`: home/library, editors, players, settings, summary, English/pt-BR copy |
| `android/` | Android entry (`blood_android_*` ABI), JNI `AudioTrack` sink, manifest/resources, bundled `pkg/ui` Android host C/Java sources |
| `desktop/` | macOS entry over `ui.app`, `AVAudioPlayer` sink, IOKit keep-awake, window shim, `Info.plist` template |
| `scripts/` | `blood` wrapper, toolchain and Android SDK setup/checks, APK build, macOS bundle checks/build, `verify-all.sh` |
| `docs/` | `user-guide.md` (pt-BR), `dev-setup.md`, `build-macos.md`, `product-spec.md`, `decisions/` |
| `workspace.blood`, `package.lock` | Workspace members and pinned `pkg/ui` dependency |

## Prerequisites

The Linux dev host is what the scripts target; it cannot run the app itself.

- `clang-19` (Blood's C compiler driver for `pkg/ui` host sources) and Blood 0.0.23 installed under
  `$HOME/.blood` — `scripts/blood` runs it, details in `docs/dev-setup.md`.
- Android build: JDK 17, `zip`/`unzip`, Android SDK platform 34, build-tools 34.0.0 and NDK
  `28.2.13676358` under `$HOME/services/android-sdk`. Provision with
  `bash scripts/setup-android-sdk.sh`, then check with `bash scripts/check-android-sdk.sh`.
- macOS build: a Mac with Xcode command line tools (the Linux host only runs static checks).

## Quick commands

```sh
sh scripts/blood check              # whole-workspace type/check pass
sh scripts/blood lint               # lint (advice is informational; warnings fail)
sh scripts/blood test               # all workspace tests
bash scripts/verify-all.sh          # full gate: toolchain, check, lint, test, macOS static, APK

bash scripts/check-toolchain.sh     # blood + clang-19 versions, headless ui smoke test
bash scripts/setup-android-sdk.sh   # idempotent Android SDK/NDK/JDK provisioning
bash scripts/check-android-sdk.sh   # verify the Android toolchain
bash scripts/build-android.sh       # build dist/timer-blood.apk (arm64-v8a, signed debug)
bash scripts/check-android-apk.sh   # APK signature, contents, badging, exported symbols
bash scripts/check-macos-bundle.sh  # static check of the macOS handoff (no Mac needed)
bash scripts/build-macos.sh         # build the macOS bundle (run on a Mac)
```

## Docs

- `docs/user-guide.md` — user guide in pt-BR.
- `docs/dev-setup.md` — dev host setup, toolchain, workspace and package limitations, device
  install and audio listening checklists.
- `docs/build-macos.md` — macOS bundle build and manual test steps.
- `docs/product-spec.md` — product spec; `docs/decisions/0001-ui-stack.md` — UI stack decision.

## What is verified where

Verified on the Linux host by `scripts/verify-all.sh`: toolchain versions and the headless `pkg/ui`
smoke test, workspace check, lint, all Blood tests (core sessions, persistence, sound synthesis,
shell players/editors/wiring, Android PCM/feeder logic, macOS WAV/PCM encoding), the static macOS
bundle check (sources, `Info.plist`, build script syntax, docs) and the Android APK build plus
static APK verification.

Not verified on the host — needs hardware: running the macOS app (manual steps in
`docs/build-macos.md`), installing and running the APK on an Android device, real audio output, and
touch/rotation/Back behavior (manual steps in `docs/dev-setup.md`).
