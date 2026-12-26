# timer.blood — product spec

Breathing and strength timer for home training, **Android only**, built with Venule (Blood).
No accounts, no cloud, no weights. UI copy ships in English by default and switches to Português
(Brasil) in Settings; identifiers and stored keys stay English.

## Jobs

1. Run a guided breathing pattern (inhale, hold full, exhale, hold empty) by rounds or total
   duration, with an orb pacer, elapsed/remaining ring, round progress and optional natural
   variation between rounds.
2. Run a self-made strength sequence of sets — timed or counted reps (manual tap or automatic
   pace) — with rests, pause, skip, +15 s rest extension, item rests and a summary.
3. Keep it quiet: synthesized cues/ambient bed with per-category switches and volume.
4. Pick up where you left off: Home offers a saved session snapshot after relaunch.

## Breathing

Program fields: id, name (default "Breathing"), inhale_ms, hold_full_ms, exhale_ms,
hold_empty_ms, rounds (1–999), duration_mode (Rounds | Total), total_ms (15 s–60 min), prepare_ms
(0–60 s, default from Settings), variation { enabled, per-phase toggles, amplitude 0–50% }.
Validation requires inhale and exhale >= 0.5 s, holds may be 0 (skipped). In Rounds mode rounds
must be 1..999; in Total mode the app derives rounds = nearest(total_ms / round base, min 1),
requires 1..999 rounds, and stores the matching round count. The effective total excludes the
prepare lead-in. Editor uses 0.5 s phase steppers, 1-round steps, 15 s total-duration steps,
1 s prepare steps, and shows both round total, calculated rounds and effective total duration.

Breathing session: phases count down with the orb (scale/opacity eased by phase progress) inside
an outer ring that fills with elapsed phase time and leaves the rest as remaining time; reduced
motion keeps a static orb and ring. The player also shows phase label, seconds, next-phase
preview, current round, rounds done and rounds left. Controls Pause/Resume, Skip, Stop
(confirmation sheet) and a summary (elapsed, rounds, finish). Ambient bed plays only on the
breathing player when enabled and volume > 0.

## Strength

Program fields: id, optional name, ordered items. Each item: optional name, sets 1–99, set kind
Time (1–3600 s) or Reps (1–999, manual or auto pace 0.5–60 s/rep), rest between sets (only shown
when sets > 1), optional rest after item (only shown between items). Editor shows validation
problems, inline field context, a disabled Save when invalid, undo after removing an item, and
estimated duration (marked when manual reps are not counted).

Strength session: lead-in prepare countdown (from Settings), then Work (timed countdown, manual
complete-set action, or paced rep counter), Rest, optional item rest, done. The center shows a
pulsing effort core (dumbbell-like weights, static under reduced motion) with an outer ring
tracking elapsed time for timed phases and paced sets; manual sets show the target reps and a
"Complete set" button (the ring stays empty until the set ends). Controls: Skip (work/rest),
Complete set on manual sets, +15 s and Skip rest during rest, Pause/Resume, Stop with
confirmation, summary (elapsed, sets, reps, skipped, finish).

## Library and settings

Home lists breathing and strength programs as cards with Start, Edit (pencil) and More
(ellipsis: Edit, Duplicate, Delete with confirmation). A "Resume session?" card appears when a
snapshot exists (Resume / Discard). Settings: Language (English, Português (Brasil)), sound
switches (phase, set, rest, countdown, complete, ambient), volume 0–100 in steps of 10, reduced
motion, prepare lead-in in 1 s steps, keep screen on, resume prompt. Changes apply immediately.

## Persistence and platform

Venule's `Simple` wrapper saves app State as JSON; `App.forget` strips live sessions before save
and returns player screens to Home. Active sessions are stored as a resume snapshot with program
id, step and progress; Resume restores it (or clears it if the program was deleted or the snapshot is older than 24 h). Screen stack
is `venule.Stack`, so Back and edge-swipe pop screens; system Back on Home leaves the app.
