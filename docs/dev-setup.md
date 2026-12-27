# Dev setup

Timer Blood targets **Android only** with Venule 0.0.3 (Blood 0.0.23). The Linux host can check,
test headlessly and build the APK; it cannot run the app on screen.

## Prerequisites

- Blood 0.0.23 installed under `$HOME/.blood` (Venule's `scripts/venule` fetches pinned Venule
  0.0.3 with `npx` when there is no local install, and defaults `BLOOD_TOOLCHAIN` to `0.0.23`
  so a newer global default does not break the pin; `bash scripts/venule doctor` prints what it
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

`State` in `src/main.blood` is `std.Json`; Venule's `Simple` wrapper autosaves it, including the
home tab and the `core.History` workout log (`src/core/history.blood`). `App.forget`
clears live players, preview state, sheet and transient flags in the saved copy and sends
player screens back to Home. An interrupted session is kept as a `resume` snapshot (`has_resume`)
and offered on Home after relaunch; it records step, current progress, total elapsed time,
extended rest and strength counters so resume keeps rings/history accurate. `App.start` drops
snapshots older than 24 h.

## Manual Android checks

1. Install `dist/timer-blood.apk` with `adb install -r dist/timer-blood.apk`.
2. On a device (not just emulator): create a breathing program (by rounds and by total duration),
   run a session, check phase changes, centered orb with inner phase ring and outer total-session
   ring, rounds done/left text, pause/resume/skip/stop and resume card after force-closing the app.
3. Strength: centered inner/outer rings with time/reps inside, bottom controls visible without
   scrolling, manual tap set, paced reps, rest `+15 s`, item rest, summary; verify touch targets.
   Check that active segmented choices (language, duration mode, set type) are visually clear.
4. Listen to cues and per-phase textures/ambient sounds; check the continuous breathing phase sound starts/stops on
   phase change, pause/resume, stop/finish and the phase-sound switch; check the strength
   metronome toggles independently for exercise and rest (one click per second, no drift, no
   duplicate after pause/resume). Toggle each sound switch; volume 0 mutes all.
4b. Check the orb is still visible with 1 s left in exhale, empties exactly at 0 s, stays empty
   on hold empty and returns on inhale; enable Reduce motion and confirm hold-empty stays hidden while rings/text still progress.
4c. Check Settings and both players in light/dark and Android grayscale/monochrome: primary/quiet/
   danger buttons, switches, segmented choices, field outlines, progress-ring tracks/arcs and
   disabled controls stay distinguishable and readable.
4d. Start a breathing session, advance to a later phase, background the app and resume: total
   elapsed and ring progress should continue from the saved point. Repeat on strength with a
   skipped set and an extended rest (`+15 s`); resume should keep the extra rest and skipped count.
4e. Settings → Breathing: tap each collapsed phase (Inhale, Hold, Exhale, Hold empty) to expand
   its own sound and tone (only one open at a time), scroll the grouped 21-option full-screen picker to
   the last ambient sound, preview several styles (check the stop icon is visible while playing and
   previews cancel on pick/Back/tab change), select independent sounds for different
   phases, adjust tone by ±1 semitone and confirm the pitch center change is audible even on
   nature/ambient textures, then verify phase sound uses the chosen style/offset in a breathing
   session. Check Rhythm appears before Sound and Reset to defaults confirms per tab.
   Also check the Settings header shows a check icon + Auto-saved beside the title and refreshes
   its accent after changes.
4f. Rhythm tab per kind: build a schedule with multiple times/day, check sessions/week, duplicate
   time ignored, save/cancel guard, calendar week/month navigation + Today jump, day detail,
   history remove/clear confirmations, streak/tolerance and lighter trial keep/revert on device.
5. Finish and stop both a breathing and a strength session; check each summary is top-anchored
   with stats above the finish action. Stop once with the default incomplete-save toggle on
   (appears in History as Incomplete with duration/totals) and once with it off (no history log).
   Check the General incomplete-streak toggle changes the Rhythm streak, and each reset tab
   restores only its own defaults.
6. Rotate, use system Back on home (exits), editor Back (discard prompt when dirty), player Back
   (stop confirm), and TalkBack labels on orb/numeric fields/sheets.
7. Portuguese: switch language in Settings and check labels, sheets, tabs, history and summaries.
8. Run a WCAG device pass (TalkBack reading order/labels, keyboard/focus, focus not obscured by
   the keyboard, grayscale contrast, text scaling) using `docs/accessibility.md`.
