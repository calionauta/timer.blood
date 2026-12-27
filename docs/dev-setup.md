# Dev setup

Timer Blood targets **Android only** with Venule 0.0.3 (Blood 0.0.23). The Linux host can check,
test headlessly and build the APK; it cannot run the app on screen.

## Prerequisites

- Blood 0.0.23 installed under `$HOME/.blood` (Venule's `scripts/venule` fetches pinned Venule
  0.0.3 with `npx` when there is no local install; `bash scripts/venule doctor` prints what it
  found).
- `bandage` on `PATH` (from `anveld-dev/bandage` releases; used by `verify-all.sh` and CI).
- JDK 17, `zip`/`unzip`.
- Android SDK platform 36, build-tools 36.0.0 and NDK `28.2.13676358` under
  `$HOME/services/android-sdk`. Provision idempotently:
  `bash scripts/setup-android-sdk.sh`. `scripts/android-env.sh` exports `ANDROID_HOME`,
  `ANDROID_NDK_HOME` and `JAVA_HOME`.

## Commands

```sh
bash scripts/venule doctor              # prerequisites
bash scripts/venule check               # app check
bash scripts/venule test                # all tests (add a substring to filter)
bandage --fail-on warn                  # static analysis (dead code, dupes, complexity)
bash scripts/build-android.sh           # dist/timer-blood.apk
bash scripts/check-android-apk.sh       # APK signature/package/ABI/activity checks
bash scripts/verify-all.sh              # full Linux host gate
```

`src/app_tests.blood` drives real screens through `venule.try_app` (taps, waits, sheets, language).
Core/sound tests live in `src/core/` and `src/sound/`.

## State and persistence

`State` in `src/main.blood` is `std.Json`; Venule's `Simple` wrapper autosaves it. `App.forget`
clears live players, ambient requests, sheet and transient flags in the saved copy and sends
player screens back to Home. An interrupted session is kept as a `resume` snapshot (`has_resume`)
and offered on Home after relaunch; `App.start` drops snapshots older than 24 h.

## Manual Android checks

1. Install `dist/timer-blood.apk` with `adb install -r dist/timer-blood.apk`.
2. On a device (not just emulator): create a breathing program (by rounds and by total duration),
   run a session, check phase changes, orb with elapsed/remaining ring, rounds done/left text,
   pause/resume/skip/stop and resume card after force-closing the app.
3. Strength: effort core pulse/ring, manual tap set, paced reps, rest `+15 s`, item rest,
   summary; verify touch targets.
4. Listen to cues and ambient; toggle each sound switch in Settings; check volume at 0 mutes all.
5. Rotate, use system Back on home (exits), editor Back (discard prompt when dirty), player Back
   (stop confirm), and TalkBack labels on orb/steppers/sheets.
6. Portuguese: switch language in Settings and check labels, sheets and summaries.
