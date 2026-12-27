# 0002 — Reusable supersets for breathing and strength

Status: accepted

## Context

Both training modes need a way to combine several saved programs with repeat counts and optional
rest between copies. Duplicating editor state, validation and execution per mode would drift.

## Decision

One persisted `core.SupersetProgram` model (`kind`, optional name, ordered entries with
`program_id`, `repeats`, `rest_after_ms`) and one reusable editor/message/state component serve
both modes. Core validation fails fast with a typed `SupersetError`; resolution has two adapters:

- **Strength**: `resolve_strength_program` flattens copies and inter-copy rests into an ordinary
  `StrengthProgram`, reusing the existing session, player, sounds, history and resume flow.
- **Breathing**: `resolve_breath_blocks` yields `BreathRoutineBlock`s consumed by `BreathSession`,
  adding a `Rest` phase, per-copy round tracking/healing counters and the same snapshot/resume
  semantics.

## Consequences

- DRY/KISS: one model/editor, two small adapters; no parallel superset session/player stacks.
- SOLID: core owns pure validation/resolution, the app owns editor/screen wiring, players stay
  mode-specific behind existing interfaces.
- Fail fast: malformed/missing references are rejected on save/decode/start; deleting a referenced
  program is blocked with an explanation.
- Convention over configuration: `SessionKind`, library arrays, `ss-N` ids and schema defaults
  follow existing project conventions; old saves decode with `supersets: []`.
