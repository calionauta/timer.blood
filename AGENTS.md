# Agent instructions

Plan and track work on the Kanvas board; follow .agents/skills/kanvas/SKILL.md.

## Commands

The app is a Venule project (Venule 0.0.3 + Blood 0.0.23); use `scripts/venule` for everything.
Scripts that need the Android SDK source `scripts/android-env.sh` (`ANDROID_HOME` = `~/services/android-sdk`).

| Task | Command |
|---|---|
| Doctor / prerequisites | `bash scripts/venule doctor` |
| App check | `bash scripts/venule check` |
| Tests (all / filter) | `bash scripts/venule test` · `bash scripts/venule test "<substring>"` |
| Static analysis | `bandage --fail-on warn` |
| Build Android APK | `bash scripts/build-android.sh` (output `dist/timer-blood.apk`) |
| Verify APK | `bash scripts/check-android-apk.sh` |
| Full gate | `bash scripts/verify-all.sh` |
| Android SDK setup / check | `bash scripts/setup-android-sdk.sh` · `bash scripts/check-android-sdk.sh` |

## Layout

- `package.blood` — Venule app package (deps: `ui`, `ui.android`, `audio`); `package.lock` pins them.
- `src/main.blood` — `venule.App` state/messages/update, persistence, audio sync, snapshots.
- `src/views.blood` — Venule views: home, settings, editors, players, sheets, canvas orb.
- `src/editors.blood`, `src/players.blood`, `src/model.blood`, `src/copy.blood` — editor/player logic,
  summaries and English/pt-BR copy.
- `src/core/` — pure Blood models, sessions, cue planner, validation, JSON codecs (no host access).
- `src/sound/` — synthesized cues, 21 phase/ambient textures and WAV16 encoder on `audio`.
- `src/app_tests.blood` — end-to-end UI tests via `venule.try_app`; core/sound tests live beside them.
- `assets/` — launcher icon only. Android-only: no macOS/desktop target, no `pkg/ui` shell.

## Rules

- State persists through Venule `Simple` (`State` is `std.Json`); `App.forget` clears live sessions,
  preview state and transient flags before saving. Active sessions survive only as `resume` snapshot.
- Run `blood lint` on edited files and resolve warnings and applicable advice; keep touched functions within `bandage` complexity limits (`bandage complexity`). Never add `blood-lint.json` allow lists, weaken checks to pass, or add unjustified `bandage-ignore-next-line` comments; fix the code.
- `dist/`, `build/` are gitignored build outputs.
- **Scope & stdlib first:** Check `blood guide packages`, `std.sig`, and `pkg.sig` before writing helpers — never duplicate official Blood primitives (`html`, `std.Redacted`, `std.enc`, `std.url`, `std.bytes` SIMD), and keep test-only or optional tooling in separate `pkg/*` workspace members (`test_deps`).
- **Orthogonal, immediate-mode APIs:** Keep one primary verb per operation — let Blood carry the semantics (`mut buf`, defaulted `options = ...` with struct labels, `Vec.push`, `linear` frame tokens) instead of adding single-field wrappers, preset variants, or intermediate trees/buffers that force double passes.
