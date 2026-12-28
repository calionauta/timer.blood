# timer.blood — product spec

Breathing and strength timer for home training, **Android only**, built with Venule (Blood).
No accounts, no cloud, no weights. UI copy ships in English by default and switches to Português
(Brasil) in Settings; identifiers and stored keys stay English.

## Jobs

1. Run a guided breathing pattern (inhale, hold full, exhale, hold empty) by rounds or total
   duration, with an orb pacer, two progress rings (current phase and whole session), round
   progress, optional random variation between rounds, optional per-phase progression and a
   template picker offering method templates with localized how-to and purpose tags.
2. Run a self-made strength sequence of sets — timed or counted reps (manual tap or automatic
   pace) — with rests, pause, skip, +15 s rest extension, item rests and a summary.
3. Keep it quiet: synthesized cues and per-phase textures/ambient-style sounds with per-category switches and volume.
4. Pick up where you left off: Home offers a saved session snapshot after relaunch.
5. Review what was done: every completed session is appended to a local history log, and stopping
   an active session asks (default on) whether to save it as an incomplete log instead of
   discarding it; logs are shown under their own Breathing or Strength tab.

## Breathing

Program fields: id, optional name (empty falls back to the localized "Breathing"), inhale_ms, hold_full_ms, exhale_ms,
hold_empty_ms, hold_full_mode and hold_empty_mode (Timed | UntilTap), rounds (1–999), duration_mode
(Rounds | Total), total_ms (15 s–60 min), prepare_ms
(0–60 s, default from Settings), variation { enabled, per-phase toggles, amplitude 0–50% },
progressions { inhale, hold_full, exhale, hold_empty: { enabled, mode (Percent | Span), direction
(Increase | Decrease), step_pct 1–100, cadence (Rounds | Time), every_n, from_ms, to_ms } }.
Validation requires inhale and exhale >= 0.5 s, holds may be 0 (skipped). In Rounds mode rounds
must be 1..999; in Total mode the app derives rounds = nearest(total_ms / round base, min 1),
requires 1..999 rounds, and stores the matching round count; with progression the actual total
can differ from the target because the round count still comes from the base round. Progression
validation requires 1–100% step, cadence 1–999 rounds or 1–3600 s (Percent only), endpoints at
or above the phase floor, both endpoints within 60 minutes, and at least 2 rounds when a Span
changes duration. Open holds (UntilTap) require Rounds mode, act as open-ended phases with their
timed duration, variation and progression ignored by the plan, and reject Duration mode.
The effective total sums the actual planned rounds (progression + variation),
excluding the prepare lead-in. Editor uses stacked numeric fields (full-width label above trailing
− / + controls) (0.5 s phase steps, 1-round steps, 15 s total-duration steps, 1 s prepare steps)
and shows round total, calculated rounds and effective total duration; with an open hold it labels the
finite number as a timed total that excludes open holds. The editor has a random
Variation card followed by a per-phase Progression card: each phase expands to enable progress,
choose Percent (Increase/Decrease, step, every N rounds or every N seconds) or Span (start → end,
distributed across the program's rounds), and preview the first, middle and last round. In Span
mode the phase duration field mirrors the start value; random variation applies from round 2 on
top of the progressive baseline (round 1 stays fixed), and Time cadence counts planned active
breathing time using prior final round durations. Progression validation errors render under the
offending phase row.

Fresh installs start with an empty library. **New breathing** opens a scrollable full-screen page
with **From scratch** (or **Do zero** in pt-BR) and eight entries from
`core.breathing_templates()`, in method order: Buteyko, 4-7-8 breathing, Box breathing, Cyclic
sighing, Prolonged exhale, Coherent breathing, Alternate nostril breathing and Wim Hof method.
Each catalog entry is a `BreathingTemplate { program, purposes }`: `program` carries the editable
phase configuration and stable template id; `purposes` is a list of reusable `BreathPurpose` tags
(Relax, Sleep, Focus, Energize, Control), rendered as pill tags through shared localized labels
rather than repeated strings. Copy also supplies a localized method name and localized instruction
line keyed by template id. The page has a **Templates** / **Modelos** section heading, then each
method name as the action button followed by purpose pill tags, an unlabeled instruction line and
the phase summary; selecting a template copies its program with the localized method name and id
cleared; cancelling never adds it to the library, and saving adds a new program with a fresh id.

Buteyko keeps its original configuration: 3/1/7/8 s, 20 rounds, prepare 3 s, random ±10% on all
phases, hold empty Span 8 → 11 s; its baseline is 410 s of breathing (413 s with prepare,
≈ 7 minutes) and random variation keeps the realized total close to that. The other templates
keep variation and progression off and prepare 3 s: 4-7-8 (4/7/8/0 s, 5 min total), Box
(4/4/4/4 s, 5 min), Cyclic sighing (4/0/8/0 s, 5 min), Prolonged exhale (4/0/6/0 s, 5 min),
Coherent breathing (5/0/5/0 s, 5 min) and Alternate nostril breathing (5/0/5/0 s, 5 min). Wim Hof
method is a dedicated protocol (`protocol: WimHof`, `cycles` 1–MAX_CYCLES) rather than a single
four-phase round: 30 fast 2/0/2/0 breaths, then an open empty-hold retention ended by tap, then one
recovery breath (inhale, 15 s hold, exhale), repeated for each cycle. Its compact editor edits
breaths, pace, cycles, recovery hold and prepare; safety copy is shown in the editor and player.
Older saved State carrying the removed `templates_seeded` field is tolerated and never seeds.

Breathing session: phases count down with the orb (linear scale against phase progress; opacity stays full while shrinking) inside
two concentric rings centered in the shared player card: the inner ring fills with elapsed phase time and the
larger outer ring tracks total session time (prepare plus the actual progressed and varied rounds). The prepare lead-in starts
with a full orb and drains it linearly to empty at the phase start; inhale fills it and exhale
shrinks it linearly to full disappearance at the phase deadline so hold empty starts empty; reduced motion shows no orb
during hold empty and a static orb in other phases while both rings keep tracking progress. The player also shows phase
label, seconds, next-phase preview, current round, rounds done and rounds left. Open holds count up
without a deadline, keep progress rings indeterminate with a rotating full-contrast accent arc,
freeze while paused and end by tap (or Skip),
with the slot-specific action button; Wim Hof shows retention and recovery stages and counts cycles
in the player and history. Both active players
use the same card template and vertical slots: fixed-height title/subtitle head, shared ring-stack
component at the same position and responsive size (240 pt maximum, shrinking on short screens),
fixed-height timer/phase/next info block below the ring, and a reserved bottom controls area so
Pause/Resume, Skip and Stop stay aligned across breathing and strength (with a bottom safety margin
clear of the system navigation bar). The orb is drawn only on breathing; strength uses the empty
ring stack. While a
phase runs, one synthesized continuous phase sound (distinct texture per inhale, hold full, exhale
and hold empty) is built from seamless 8 s tiles with faded edges: timed phases cover their
remaining duration plus a short handoff tail; open phases renew a 15 s bed 3 s before its tail
using the same overlapping handoff. At a phase change (or renewal) the next sound starts before
the old player is cancelled, so the
outgoing sound covers synthesis and preparation without a gap and the platform player never has to
loop an 8 s seam. It stops on pause, stop, finish or when phase sound is off/volume is 0.
`sound.phase_loop` tiles and `BreathSoundChoice` (persisted in app State) give each of the four
phases its own sound style and semitone offset
(defaults: inhale `GentleTide` 0, hold full `HollowWood` 0, exhale `GentleTide` -2, hold empty
`HollowWood` -4). The sound list has 21 calm options, grouped and scrollable on the full-screen
picker page (native Back header): 10 realistic layered filtered-noise/formant/grain nature textures, `OrganicWave`
("Continuous tone"), and 10 diverse continuous ambient-style sounds that suggest movement (Ocean
swell, Waterfall, Night train, Drifting boat, Window fan, Open road, Distant storm, Flight cabin,
Meadow wind, Mill wheel). There is no separate ambient toggle: ambient sounds are chosen from the
same per-phase sound list. Each phase expands its own details in Settings (one at a time;
collapsed rows summarize sound and tone), with tone in semitones (-12..+12), labelled **Tone**
with a short hint (negative lowers, positive raises). Every texture layer, resonant band and event
grain shifts with the offset, and a soft tonal pitch layer in every non-continuous texture shifts
with it too so a one-semitone step stays perceptible instead of hiding in broadband noise; layer
energy is compensated so a lower tone darkens the mix. Settings previews a phase or style for
2 s; tapping the same preview button again stops it and the icon switches between play and stop
(an X mark, since the Android host symbol set has no `stop.fill`) while a preview is active.
Preview state is cleared when playback finishes or fails, on style pick, picker open, offset edit,
tab change, leaving Settings, picker Back or app Back. The picker marks the selected style explicitly
(visible and accessible).

## Strength

Program fields: id, optional name, ordered items. Each item: optional name, sets 1–99, set kind
Time (1–3600 s) or Reps (1–999, manual or auto pace 0.5–60 s/rep), rest between sets (only shown
when sets > 1), optional rest after item (only shown between items). Editor shows validation
problems, inline field context, a disabled Save when invalid, undo after removing an item, and
estimated duration (marked when manual reps are not counted).

Strength session: lead-in prepare countdown (from Settings), then Work (timed countdown, manual
complete-set action, or paced rep counter), Rest, optional item rest, done. When the Strength
warning is enabled, the last 3 s before any timed transition (prepare, set, paced reps, rest)
show a highlighted "In 3 s: next" banner in the shared next-line slot and emit 3/2/1 countdown
tones. The empty ring stack shares the same card template, position and responsive size as
breathing: the inner ring tracks the current phase/set (timed progress, paced reps or manual reps)
and the larger outer ring tracks total session time. The timer/reps value, phase label (Get ready,
Time, Reps or Rest) and next transition sit in the same info block below the ring as breathing.
Manual sets show the "Complete set" button in the reserved controls area above the shared
Pause/Resume, Skip and Stop rows, so all bottom controls stay in the same position across states
without scrolling at normal text size. At larger text sizes the card scrolls inside the space
above the pinned controls while the template order and positions remain shared by both players.
Controls: Skip (work/rest), Complete set on manual sets, +15 s and Skip rest during rest,
Pause/Resume, Stop with confirmation, summary (elapsed, sets, reps, skipped, finish). Both
Breathing and Strength summaries are top-anchored rather than vertically centered: a Summary card
shows completion status, total time as the primary figure, then aligned label/value rows (rounds
for breathing; repetitions done of total for phased strength; sets, reps and skipped when
non-zero for simple strength), with Finish/Concluir below the stats; the summary scrolls on
compact screens or large text. Stopping an active session opens a
confirmation sheet with a **Save as incomplete session** switch, on by default (time and rounds/sets
completed are kept in History); turning it off discards the session and writes no history entry.

Phased strength: a program may instead hold `phased: Some(PhasedStrength { order, plan })` where
`order` is `PhaseBlockOrder` (DownFirst or UpFirst) and `plan` is a `BreathingProgram` reused for
durations, variation and progressions. **New strength** opens a sheet with Simple and Phased; the
default phased plan is 3 s lowering, 1 s bottom pause, 2 s raising, 1 s top pause, 10 repetitions,
prepare from Settings, variation and progressions off. The shared breathing editor shows block
order rows (moving swaps semantic blocks with their durations, variation flags and progressions),
strength labels (Lowering/Bottom pause/Raising/Top pause, or Descendo/Pausa em baixo/Subindo/
Pausa em cima), and repetitions wording with strength-specific validation copy. Phased programs
play on the shared breathing phased engine and `BreathPlayer` screen: labels follow the program
order (DownFirst plays Lowering, Bottom pause, Raising, Top pause; UpFirst plays Raising, Top
pause, Lowering, Bottom pause), round lines and the summary use repetitions done/total, and
Pause, Skip, Stop with incomplete-save confirmation, Finish and background/foreground behave like
breathing. Its resume snapshot uses kind Strength with the outer strength program id and restores
the phased session, block order and current block/round; finished or stopped phased sessions are
logged as Strength history entries with `phased: true` and repetitions done/total. Phased programs
are hidden from superset program pickers. Settings > Strength adds a phased sound card with
`strength_phase` / `strength_phase_bell` and persisted `strength_tones`, using semantic phase
labels fixed independent of program order; playback maps block slots to those semantic tones by
program order, and phase bells/loops respect the strength toggles independently of breathing. The
sound picker follows `settings_tab`.

## Supersets

A superset combines saved programs of one kind (breathing or strength). Fields: id, kind,
optional name, entries [{ program_id, repeats (1–99), rest_after_ms (0–60 min) }], max 50
entries. Validation rejects empty entries, missing program references, out-of-range repeats/rest
and disallows deleting a program still referenced by a superset. Entries run in order; each entry
repeats its program N times, with the configured rest after every copy except the final copy of
the whole superset.

A shared editor/state (`src/superset_editor.blood`, `SupersetEditorMsg`) lets the user pick a
saved program per block, step repeats, toggle/edit rest, reorder/duplicate/remove blocks with undo,
see a live duration estimate (labeled as timed-only when any breathing block has an open hold),
and save/cancel with the existing unsaved-change guard. Strength
supersets accept simple strength programs only (phased programs are excluded from pickers) and
resolve to one flattened `StrengthProgram` (reusing the existing session/player/resume path);
breathing supersets resolve to a `Vec<BreathRoutineBlock>` consumed by `BreathSession`
(rest phases included, with per-copy round counters and resume snapshot support). History logs
the superset name and aggregated rounds/sets/reps.

## Library and settings

Home has Breathing and Strength tabs; each tab groups only its own program cards (Start, Edit,
More: Edit/Duplicate/Delete with confirmation), new-program action, **New superset** action and
superset cards when saved programs exist, matching "Resume session?" card, and separate Programs,
History and Rhythm tabs inside each kind. History lists every saved session newest first with
name snapshot, completion state (Complete/Incomplete), local date/time, compact duration, and totals:
rounds done of total for breathing, repetitions done of total for phased strength, or
exercises/sets/reps/skipped for simple strength. Each log has
remove with confirmation; **Clear history** removes only the current kind after confirmation.

Rhythm keeps an independent weekly routine per kind (`core.RhythmSettings`, one `KindRhythm` per
kind): enabled weekdays with ordered local times, or an empty schedule (off). `core.analyze`
scores history entries on local dates from the routine start (`started_at_ms`, today when unset):
by default saved **Incomplete** entries count as partial sessions and toward the streak; turning
off **Incomplete sessions count for streak** in General excludes them. Complete expected days build
the streak, an isolated incomplete expected day is
a tolerated "drift" (shown in the two-week summary and calendar), and two consecutive incomplete
expected days open a gentle "new beginning" (streak resets; no failure language). Manual save
compares per-weekday expectations (`WeeklyRhythm.same_expectations`): changing expected days or
counts starts a fresh baseline and re-arms the suggestion, while a time-only change keeps
progress and ends any trial. After two restarts with recent drifts, unless dismissed, a lighter
routine suggestion shows `≈ N drifts in 2 weeks` only when `WeeklyRhythm.can_lighten` (two days
or a day with two times, so never empty) and can be applied as a 2-week trial
(`WeeklyRhythm.lighten` removes one time from the busiest day, or the last day when all have
one); applying starts a fresh baseline, keeps `light_prev`, and a trial banner appears while
active; after expiry keep retains the trial baseline, revert restores the previous schedule and
starts fresh today. The Rhythm tab shows a week/month calendar (navigation with range tabs,
previous/next period, a Today jump when offset, legend, day detail sheet with done/planned and
extra practice on free days) and links to the routine editor (weekday switches, multiset times
via native time picker, duplicate-time guard, live sessions/week count, unsaved-change guard,
shared by both kinds). Settings Breathing/Strength tabs each show a routine summary and edit link.

Settings are split into three tabs (numeric fields use a full-width label above a right-aligned
−/value/+ control cluster so labels wrap only between words; a top status row shows a check icon
with a check icon and **Auto-saved** beside the title, its accent refreshing briefly after each
persisted change):
General (Language English/Português (Brasil), volume 0–100 numeric field (buttons step by 10),
completion sound, reduced motion with a one-line explanation, prepare lead-in in 1 s steps, keep
screen on, resume prompt, **Incomplete sessions count for streak** default on), Breathing (Rhythm
card before the Sound card; breathing phase sound, phase-change bell, the four per-phase sound
disclosures with sound picker and tone controls, and reset; plus a hint that per-phase time
variation lives in each breathing program editor), and Strength (Rhythm card before the Sound
card; phase-change bell, warn 3 s before exercise/rest/set transitions with visual banner and
countdown tone, set end, rest end, metronome during exercise, metronome during rest). Each tab ends with
**Reset to defaults**, confirmed through the shared confirmation sheet; it restores only that
tab's settings (including the General language and the default incomplete-streak switch, or the
Breathing/Strength sound and tone settings) and leaves programs, routines and history untouched.
Segmented choices (language, duration mode, set type)
highlight the active option with a filled accent background. Changes apply immediately.

The app overrides Venule's default look with a WCAG AA-tested palette (`app_look`): light and dark
text/background pairs meet 4.5:1, accent/danger fills, primary buttons, quiet buttons, icons,
focusable controls, custom switch states, field outlines and progress-ring tracks/arcs meet 3:1
non-text contrast, and the palette remains readable in grayscale/monochrome. See `docs/accessibility.md` for the criterion-by-criterion
assessment and remaining device checks.

## Persistence and platform

Venule's `Simple` wrapper saves app State as JSON; the library, settings (including
`strength_phase`, `strength_phase_bell` and `strength_tones`), history log, routine
schedules (including the lighter-trial state) and rhythm view state persist locally. Existing
saved State without `progressions` or strength phase sound fields decodes with defaults (all
progressions off; strength phase sound on); removed `templates_seeded` is ignored. Settings
shows a compact header badge beside its title (check icon + **Auto-saved**, accent refresh after
persisted changes) instead of a body row. `App.forget` strips live sessions before save and returns player screens to
Home. Active sessions are stored as a resume snapshot with kind (Breathing or Strength), program
id (outer strength id for phased sessions), step, current-step progress, total active elapsed
time, extended-rest time and simple-strength set/reps/skipped counters; Resume restores all of
them accurately, including phased strength's domain, block order and shared phased session (or
clears the snapshot if the program was deleted or it is older than 24 h). Screen stack
is `venule.Stack`, so Back and edge-swipe pop screens; system Back on Home leaves the app.
