# timer.blood — product spec

Breathing timer and strength timer for **home training**, one shared UI codebase on
Blood `pkg/ui` targeting **Android and macOS desktop** (see
`docs/decisions/0001-ui-stack.md`). No accounts, no cloud, no weights.

All UI copy (labels, buttons, cues, dialogs, summaries) ships in **English** by default and
can be switched to **Português (Brasil)** in Settings. Identifiers, routes and stored JSON keys
stay in English.

## Jobs

1. **Breathe on purpose.** Run a guided breathing pattern (inhale, hold full, exhale,
   hold empty) for a number of rounds, with a visual pacer and optional natural
   variation so the rhythm does not feel mechanical.
2. **Train strength without a gym log.** Run a self-made sequence of sets — either
   timed (seconds under tension) or counted reps (tap each rep, or follow a pace in
   seconds per rep) — with rest, pause, skip and extend-rest controls. No exercise
   catalog, no weights, no history charts: the timer only runs what you configured
   now.
3. **Keep it quiet and unobtrusive.** Soft, synthesized cues and a breathing ambient
   bed; sound failures never block a session.
4. **Pick up where you left off.** Everything lives on the device in versioned JSON;
   a session in progress offers to resume after the app is relaunched.

## Breathing

A **breathing program**:

| Field | Type | Notes |
|---|---|---|
| `id` | string | stable local id |
| `name` | string | optional; default `"Breathing"` |
| `inhale_ms` | int | ms, ≥ 0 |
| `hold_full_ms` | int | ms, ≥ 0 |
| `exhale_ms` | int | ms, ≥ 0 |
| `hold_empty_ms` | int | ms, ≥ 0 |
| `rounds` | int | 1..999 |
| `prepare_seconds` | int \| null | optional lead-in countdown, 0..60 s (0/null = off) |
| `variation` | object | natural variation settings, below |

**Validation** (rejected before a session starts, with a localized message (English by default)):

- `rounds >= 1` and `rounds <= 999`.
- Not all four phase durations zero.
- `inhale_ms` and `exhale_ms` are each **≥ 500 ms** when non-zero (holds may be 0;
  a phase of 0 is simply skipped).
- `variation.amplitude_pct` in **0..50** (integer or float accepted, stored as int).

**Natural variation** (toggle, seeded):

- `variation.enabled: bool`
- `variation.phases`: subset of `["inhale","hold_full","exhale","hold_empty"]` — any
  subset, including empty (empty subset = enabled but no phase varies, allowed and
  saved as-is).
- `variation.amplitude_pct`: 0..50; each varied phase duration is multiplied by
  `1 + delta`, `delta` uniform in `[-amplitude/100, +amplitude/100]`. Holds may
  shorten to 0; inhale/exhale are clamped to ≥ 500 ms after variation.
- Each **session** draws a `seed` (uint32, random at session start) and stores it in
  the session snapshot. Per-round, per-phase deltas come from a PRNG seeded by that
  seed, in a fixed phase order (inhale, hold_full, exhale, hold_empty), so a session
  with the same seed reproduces identical durations. Round 1 uses the program
  durations unchanged; variation applies from round 2 on.

**Session behavior**

- Phases display with localized labels and a scaling visual pacer:
  `Inspire`, `Segure`, `Expire`, `Segure vazio`.
- Optional prepare countdown (`Prepare-se`) before round 1, skippable by tap.
- Pause/resume, stop with confirmation, and a completion summary (elapsed time,
  rounds completed).

## Strength

**No exercise catalog and no weights.** A **strength program** is an ordered list of
items:

| Field | Type | Notes |
|---|---|---|
| `id` | string | stable local id |
| `name` | string | optional item label, shown if set |
| `sets` | int | ≥ 1, ≤ 99 |
| `set_type` | `"time"` \| `"reps"` | |
| `duration_ms` | int | for `"time"`: ≥ 1000 |
| `target_reps` | int | for `"reps"`: ≥ 1, ≤ 999 |
| `reps_mode` | `"manual"` \| `"pace"` | for `"reps"` only |
| `seconds_per_rep_ms` | int \| null | for `"reps"`+`"pace"`: ≥ 500 |
| `rest_between_sets_ms` | int | ≥ 0 |
| `rest_after_item_ms` | int \| null | optional rest between items; ≥ 0 |

Program-level: `lead_in_seconds` (default **5 s**, 0..60, skippable by tap), optional
`name`.

**Session behavior**

- Lead-in countdown before the first set (default 5 s, skippable).
- Each set runs according to its type:
  - **Time**: countdown timer; shows remaining seconds and set index
    (`Série 2 de 4`).
  - **Reps / manual**: counts up on tap (`+1 repetição`), ends when `target_reps`
    is reached; sets complete on tap.
  - **Reps / pace**: counts reps automatically at `seconds_per_rep_ms` per rep until
    `target_reps`; tapping early is not required.
- Between sets: rest countdown, with **`+15 s`** to extend the current rest. After an
  item, an optional `rest_after_item_ms` runs before the next item.
- Controls: **pause/resume**, **skip** (current segment — set, rest or countdown —
  ends immediately; a skipped set counts as skipped, not done), **stop** with a
  confirmation dialog (`Encerrar treino?`).
- **Completion summary**: total elapsed time, sets completed, reps completed,
  items skipped; plus `Concluído` / `Encerrado` framing when stopped early
  (early stop still shows the summary, marked as incomplete).

## Sound

Synthesized, not sampled — soft tones generated by the platform adapter:

- **Categories** (each independently toggleable in settings, all default on):
  `phase` (breathing phase change), `set` (strength set start/end), `rest` (rest
  start and end), `countdown` (lead-in/prepare ticks), `complete` (session end).
- **Distinct gentle tones**: each category has its own short envelope/pitch pair
  (e.g. rising two-note for `complete`, single soft sine pulse for `phase`); no harsh
  square waves, no sudden loud transients.
- **Breathing ambient bed**: a low, loopable synthesized pad that fades in with a
  breathing session and out at stop/complete; separate toggle.
- **Silent-on-failure playback**: any synthesis/device error (no audio backend, denied
  permission, device lost) is caught by the sound adapter and the session continues
  silently; the failure is logged once, never surfaced as a blocking dialog.
- **Cue planning**: `core` maps session events to ordered cues; a paused, stopped or
  finished session emits nothing, a countdown burst keeps only its final tick,
  duplicate same-category cues within 120 ms are dropped, and a disabled category or
  volume 0 yields an empty plan.

## Flows

1. **First launch** — Home screen in the selected language (English default: `Breathing`,
   `Strength`), settings, and — if a session snapshot exists — a resume prompt
   (English: `Resume session?`).
2. **Breathing** — create/edit program (four phase fields in seconds, rounds,
   prepare toggle, variation toggle with phase checkboxes and amplitude slider) →
   validate → session player (pacer, phase label, round counter, pause, stop) →
   completion summary.
3. **Strength** — create/edit program (ordered items: name, sets, type, duration or
   target reps, pace option, rests, lead-in) → validate → session player (countdown,
   set timer/counter, rest with `+15 s`, pause, skip, stop) → completion summary.
4. **Relaunch mid-session** — on launch the app loads the snapshot and shows
   `Resume session?` with `Resume` / `Discard`; resuming restores the exact
   segment and remaining time.
5. **Settings** — language (English / Português (Brasil)), per-category sound toggles, ambient bed, volume, reduce motion, keep screen on, prepare duration and resume prompt, persisted on change.

Persistence: **local only**, a single versioned JSON document (`schema_version`),
written via the platform store adapter; programs and settings are saved on edit,
and the **active session snapshot** is saved on every state transition (phase/set
start, pause, skip, extend) so a relaunch can resume. Unknown future schema
versions are not silently overwritten: the app reads what it can and reports in the
active language that stored data has an unsupported version.

## Edge cases

- All phase durations zero → validation error (English: `Enter at least one phase`).
- Inhale or exhale non-zero but < 500 ms → validation error.
- Holds set to 0 → phase skipped, no cue for it, no visual stall.
- Rounds = 0 or > 999 → validation error.
- Amplitude outside 0..50 → validation error; amplitude with no phases selected →
  allowed, no variation applied.
- Natural variation that would push inhale/exhale under 500 ms → clamped to 500 ms;
  holds clipped at 0.
- Resuming a snapshot after the app was killed mid-rest, mid-countdown or mid-set →
  resumes that segment with remaining time (not from zero).
- Screen lock/backgrounding during a session: timing is computed from the injected
  clock's absolute timestamps, so elapsed time stays correct on return; cues that
  were missed while backgrounded are not replayed in a burst.
- Skipping the last set, skipping during a countdown, and stopping during rest →
  each goes to the summary with correct skipped/done counts.
- `+15 s` pressed when not in a rest → ignored.
- Sound backend unavailable or fails mid-session → silent session continues; toggles
  still persist.
- Empty strength program or item with 0 sets → validation error; reps target 0 →
  validation error.
- Very long session (999 rounds / many sets) → no unbounded accumulation of
  per-round state; summary counts only.
- Corrupt or missing JSON → app falls back to defaults without crashing
  (English: `Could not read saved data`), preserving the file for recovery.

## Non-goals

- Accounts, login, cloud sync or multi-device.
- Exercise library / catalog, suggested workouts, videos.
- Weight tracking, 1RM, progression charts, history/analytics.
- Wearables, heart-rate or sensor integration.
- iOS/iPhone target (Android + macOS desktop only; see decision 0001).
- Social features, reminders/notifications, localization beyond English and Português (Brasil).

## Assumptions

- **Open questions for the human** are listed below as assumptions to confirm; each
  is implemented as stated here until corrected.
- A1: Phase durations are entered in **seconds with 0.1 s precision** in the UI and
  stored as integer milliseconds.
- A2: Natural variation uses amplitude ±% per phase, keeps round 1 unchanged, and
  applies from round 2 onward; confirming this is the intended feel.
- A3: Strength reps in manual mode count up only (no decrement) and a set completes
  when the target is reached or on the explicit `Concluir série` action.
- A4: Pace mode paces reps at a fixed `seconds_per_rep_ms`; the last rep is counted
  at the pace tick, then the set ends.
- A5: Rest between items defaults to off unless `rest_after_item_ms` is set.
- A6: The breathing ambient bed is a single looping pad, not per-phase music.
- A7: Sound categories map one-to-one with the five cues (`phase`, `set`, `rest`,
  `countdown`, `complete`); the ambient bed has its own toggle.
- A8: The resume prompt appears on every launch while a snapshot exists, even if the
  snapshot is stale (open question: should old snapshots expire, e.g. after 24 h?).
- A9: Default `lead_in_seconds` is 5 s and can be set 0..60 s per program.
- A10: Schema migrations run forward on load; the stored file keeps the version it
  was written with until the next save.
