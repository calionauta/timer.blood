# timer.blood

Timer Blood is an Android training timer built with Venule (Blood): guided breathing sessions and
strength sessions (time or reps), with synthesized cues and a local library. UI copy is English by
default and can be switched to Português (Brasil) in Settings.

## Features

- Home library: breathing and strength program cards with start/edit/more actions; optional
  resume card after an interrupted session.
- Breathing editor: name, four phase steppers (0.5 s steps), duration mode by rounds or by total
  duration (app calculates rounds and actual total), prepare lead-in, natural variation per phase
  (0–50% amplitude), live round-total and total-duration preview.
- Strength editor: ordered items, optional name, sets of time or reps, manual complete-set or
  auto pace, rest between sets (shown when sets > 1), optional rest after an item (between items),
  live duration estimate, undo after removing an item.
- Players: breathing orb with an outer elapsed/remaining ring, rounds done/left text, phase
  countdown and next-up text (reduced motion keeps a static orb + ring); strength has a pulsing
  effort core with its own elapsed/remaining ring, plus numbered target reps and a "Complete set"
  button for manual sets, +15 s on rest and extend/rest controls; pause/resume, skip, stop with
  confirmation and summary.
- Settings: language, per-category sound switches (phase, set, rest, countdown, complete,
  ambient), volume, reduced motion, prepare lead-in, keep screen on, resume prompt.
- Android-only Venule app; state autosaves through Venule and active sessions snapshot for resume.

## Repository layout

| Path | Contents |
|---|---|
| `src/main.blood` | Venule App state/messages/update, audio/ambient sync, snapshots |
| `src/views.blood` | Venule screens, sheets, breathing/strength canvas visuals |
| `src/editors.blood`, `players.blood`, `model.blood`, `copy.blood` | editor/player helpers, summaries, copy |
| `src/core/` | pure session logic, models, cue planner, validation, codecs |
| `src/sound/` | cue/ambient synthesis and WAV16 encoding |
| `src/app_tests.blood` | UI tests via `venule.try_app` |
| `scripts/` | Venule wrapper, Android SDK checks, build/APK verification, `verify-all.sh` |
| `docs/` | user guide (pt-BR), dev setup, product spec, UI stack decision |

## Requirements

- Linux dev host with Blood 0.0.23 toolchain under `$HOME/.blood` (Venule CLI is fetched pinned
  by `scripts/venule`).
- Android APK build: JDK 17, Android SDK platform 36/build-tools 36, NDK `28.2.13676358` under
  `~/services/android-sdk` (`scripts/android-env.sh`), provisioned by `scripts/setup-android-sdk.sh`.
- The app cannot be run on this Linux host; tests run headless via Venule.

## Quick commands

```sh
bash scripts/venule check           # type/check pass
bash scripts/venule test            # headless UI + core/sound tests
bash scripts/venule doctor          # toolchain and Android SDK/NDK prerequisites
bash scripts/build-android.sh       # build dist/timer-blood.apk
bash scripts/check-android-apk.sh   # verify signature, package, ABI and contents
bash scripts/verify-all.sh          # full gate
```

## Docs

- `docs/user-guide.md` — user guide (pt-BR)
- `docs/dev-setup.md` — toolchain, Android SDK setup, build and manual device checks
- `docs/product-spec.md` — product behavior
- `docs/decisions/0001-ui-stack.md` — why Venule, Android-only

Verified on the Linux host by `scripts/verify-all.sh`: Venule doctor prerequisites, app check,
all tests, Android debug APK build and static APK verification. Not verified here: installing and
running the app on a real Android device, real audio output, touch/rotation/Back behavior.
