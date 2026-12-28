# Timer Blood

A local-first breathing and strength training timer for Android. Timer Blood helps you build and
run guided breathing patterns, strength workouts made of timed sets or counted reps, reusable
supersets and weekly routines — with synthesized cues and sound textures, progress rings and a
plain local history of what you finished.

It is an Android-only app built with **Venule (Blood)**, uses no account, cloud service or
network connection, and ships in **English** by default with a **Português (Brasil)** switch in
Settings.

## What it does

### Guided breathing

- Build breathing programs from inhale, hold full, exhale and hold empty phases, with an optional
  name, prepare lead-in and either a fixed number of rounds or a total duration.
- Hold full and hold empty can each be timed or open until tap. Open holds count up, freeze with
  pause and require rounds instead of a total duration; variation and progression are disabled on
  open phases.
- Optional natural variation per phase (0–50% amplitude, applied from round 2) keeps sessions from feeling mechanical.
- Per-phase progression, independent for inhale, hold full, exhale and hold empty: increase or
  decrease a phase by a percentage every N rounds or every X seconds, or interpolate a phase from
  its starting duration to its ending duration across the program. Random variation, when enabled,
  is calculated on top of the progressive baseline.
- **New breathing** opens a scrollable picker with **From scratch** and eight method templates:
  **Buteyko** (unchanged: 3 s inhale, 1 s hold, 7 s exhale, 8 s hold empty; 20 rounds ≈ 7 minutes;
  random ±10% and hold empty progressing from 8 s to 11 s), **4-7-8 breathing**, **Box breathing**
  (4-4-4-4), **Cyclic sighing**, **Prolonged exhale** (4-6), **Coherent breathing** (5-5),
  **Alternate nostril breathing** (5-5) and **Wim Hof method** (30 fast 2-2 breaths, open retention,
  15 s recovery breath per cycle). Each entry shows purpose pill tags (Relax, Sleep, Focus, Energize,
  Breathing control) and an unlabeled localized instruction line; the other five-minute templates
  have variation and progression off.
- The player shows two concentric progress rings (current phase and whole session), an orb that
  expands and collapses with the breath, round/subtitle context, phase countdown, next phase and
  a top-anchored summary of what was completed (status, total time, aligned stat rows and the
  finish action). Breathing and strength share the same card template, ring position and
  responsive size, with bottom-aligned shared controls clear of the system bar.
- Shared player controls: Pause/Resume, Skip and Stop with a confirmation that saves the session
  as incomplete by default or discards it without writing history.
- Choose each phase's own sound and **Tone** (−12..+12 semitones) from a scrollable, grouped
  list: 10 calm, realistic synthesized nature textures (Gentle tide, Pine breeze, Fine rain, Calm
  river, Wind in leaves, Low hearth, Valley echo, Hollow wood, Mist and Grass wind), the original
  **Continuous tone**, and 10 continuous ambient-style sounds that suggest movement (Ocean swell,
  Waterfall, Night train, Drifting boat, Window fan, Open road, Distant storm, Flight cabin,
  Meadow wind, Mill wheel). Ambient sounds live in that same list instead of a separate toggle.
  Inhale, hold full, exhale and hold empty are configured independently in collapsible rows;
  every semitone shifts the texture's filters, grains and soft tonal center so the change stays
  perceptible. Previews last two seconds and toggle to a visible stop button while playing.

### Strength training

- **New strength** offers **Simple** (ordered exercises with sets of time or reps, optional names,
  rest between sets and an optional rest after each exercise) or **Phased** (a repeated
  lowering / bottom pause / raising / top pause cycle with **Lower / Bottom pause** or
  **Raise / Top pause** block order, sharing variation, progression and repetition counts).
- Timed sets count down; rep sets can be counted manually or paced automatically.
- Phased strength plays on the shared breathing phased player with lowering/raising/pause labels,
  round/repetition counts and the same Pause, Skip, Stop and summary flow. Its sound textures and
  phase bells are configured independently in Settings > Strength.
- During a simple set the rings show the current set progress and total session time; time or reps
  sit in the shared info block below the ring, matching breathing. Manual sets include a **Complete
  set** action.
- Pause/Resume, Skip, Stop with confirmation, rest extension (+15 s) and finish-to-summary.
- Optional 3-second pre-change warning (banner and 3-2-1 tones), set/rest cues and separate
  exercise/rest metronomes.
- Phased programs are excluded from superset pickers.

### Supersets, routines and history

- **Supersets:** combine saved breathing or strength programs into ordered blocks with repeat
  counts and optional rest after each copy. One shared editor and runtime handles validation,
  duration estimates, resume snapshots and aggregated history for both kinds.
- **Rhythm:** each kind has an independent weekly routine with chosen weekdays and any number of
  local times. The Rhythm tab shows a week or month calendar, a Today jump, a streak that
  tolerates an isolated **drift**, and a gentle **new beginning** after two consecutive incomplete
  expected days. After two restarts with recent drifts, the app can suggest a lighter routine as
  a two-week trial that can be kept or reverted.
- **History and resume:** every finished session is saved locally with date, duration and totals;
  phased strength logs under Strength with repetitions done of total. Stopped sessions are saved as
  **Incomplete** when confirmed (default on) or discarded. Individual logs can be removed, or all
  logs of one kind cleared, always after confirmation. An interrupted session offers to resume
  after relaunch (phased strength restores its domain, block order and round). Incomplete logs can
  optionally count toward the routine streak, controlled by a General setting (on by default).

### Accessibility and local data

- Settings are split into **General**, **Breathing** and **Strength** cards, with language, volume,
  reduced motion, prepare lead-in, keep-screen-on, resume prompt, incomplete-streak toggle,
  per-kind sound/tone options and a confirmed **Reset to defaults** per tab. Rhythm appears before
  Sound in both training tabs. In the Settings header, beside the title, a check icon with
  **Auto-saved** refreshes its accent briefly after each persisted change.
- Light and dark palettes use tested WCAG AA contrast for text, controls, fields and progress
  rings; selected options, switches and status use shape, weight and labels as well as color so
  the app remains usable in monochrome. See `docs/accessibility.md` for the assessment and
  remaining on-device checks.
- All state, programs, routines and history live on the device and autosave through Venule;
  interrupted sessions are stored as resume snapshots.

## Technology

- **Platform:** Android only, packaged as an APK.
- **Language and UI:** Blood 0.0.23 with Venule 0.0.3 (`ui`, `ui.android`, `audio`).
- **Audio:** cues, per-phase nature/ambient textures and breathing loops are synthesized on device in Blood — no
  bundled recordings, sample packs or external audio libraries.
- **Persistence:** Venule `Simple` state with JSON codecs and saved resume snapshots.

## Build and test

Requirements for a Linux host:

- Blood 0.0.23 toolchain under `$HOME/.blood`; `scripts/venule` fetches the pinned Venule CLI.
- JDK 17, Android SDK platform 36, build-tools 36 and NDK `28.2.13676358` for the APK build,
  provisioned with `scripts/setup-android-sdk.sh` under `~/services/android-sdk`.

```sh
bash scripts/venule doctor          # check toolchain and Android prerequisites
bash scripts/venule check           # app type/check pass
bash scripts/venule test            # headless UI, core/session, routine, superset and sound tests
bash scripts/build-android.sh       # build dist/timer-blood.apk
bash scripts/check-android-apk.sh   # verify signature, package, ABI and contents
bash scripts/verify-all.sh          # full gate: doctor, check, tests, APK build and verification
```

The app cannot run on the Linux host; UI and audio logic are verified headlessly. Installing and
running the APK on a real Android device, real audio output and touch/rotation/Back behavior
still need a device pass.

## Project layout

| Path | Contents |
|---|---|
| `src/main.blood` | Venule app state, messages, update loop, audio sync and snapshots |
| `src/views.blood` | Screens, sheets, settings and breathing/strength canvas visuals |
| `src/editors.blood`, `src/players.blood`, `src/model.blood`, `src/copy.blood` | Editor/player helpers, summaries and English/pt-BR copy |
| `src/superset_editor.blood` | Shared superset editor and validation state |
| `src/core/` | Pure session logic, models, routine analysis, cue planner, history and JSON codecs |
| `src/sound/` | Cue synthesis, 21 phase/ambient textures and WAV16 encoding |
| `src/app_tests.blood` | End-to-end UI tests via `venule.try_app` |
| `scripts/` | Venule wrapper, Android SDK setup/checks and build/verification scripts |
| `docs/` | User guide (pt-BR), product spec, dev setup, accessibility and decisions |

## Documentation

- [`docs/user-guide.md`](docs/user-guide.md) — user guide (pt-BR)
- [`docs/product-spec.md`](docs/product-spec.md) — detailed product behavior
- [`docs/dev-setup.md`](docs/dev-setup.md) — toolchain, Android SDK setup, build and manual checks
- [`docs/accessibility.md`](docs/accessibility.md) — WCAG 2.2 AA assessment and device checks
- [`docs/decisions/0001-ui-stack.md`](docs/decisions/0001-ui-stack.md) — why Venule, Android-only
- [`docs/decisions/0002-supersets.md`](docs/decisions/0002-supersets.md) — shared superset design
