# Accessibility and WCAG 2.2 AA assessment

Scope: Android app code and headless Venule tests on the Linux host. This is a code/static
assessment plus automated contrast tests, **not** a certified on-device audit: TalkBack,
keyboard/focus, soft-keyboard occlusion, real font scaling, rotation and audio output still need
a device pass.

## Changes made for this pass

- **Contrast, including monochrome:** `app.app_look(dark)` replaces Venule's default red accent
  with a tested teal palette. Primary buttons use `accent` + `on_accent`, quiet/danger buttons use
  accent/danger text on a tinted background, and muted text stays above 4.5:1 in both themes.
  `src/app_tests.blood` asserts WCAG ratios (`ui.tokens`) for normal text, quiet buttons, danger
  buttons, icons/fills, off/on switches and knobs, field outlines and ring tracks/filled arcs
  (>= 3:1 non-text) in light and dark.
- **Switch states:** `app.setting_switch` keeps the 44 pt target, switch semantics and an explicit
  track border; light off-track and dark off/on states retain >= 3:1 against their surfaces and
  knobs. Grayscale no longer depends on red versus dark grey alone.
- **Fields and rings:** settings/editor numeric labels take the full row width above a fixed
  44/96/44 control cluster, avoiding mid-word breaks and large-text squeeze; every Venule text field is wrapped in a 1 pt `ink` 55% outline
  (>= 3:1 against page/card surfaces in both themes); both players share the same responsive progress ring stack (up to 240 pt, shrinking on short
  screens and placed in the same slot), whose rings use a solid track (black in light, ink in
  dark) and accent filled arc, so progress remains visible in grayscale without relying on
  alpha-blended tones. Contrast pairs are asserted in `src/app_tests.blood`.
- **State beyond colour:** selected segmented tabs use a filled accent background, semibold text
  and `SELECTABLE | SELECTED` semantics; checks use checked/unchecked icons; errors and status
  have text; session phase/time/rounds remain visible as text alongside the rings.
- **Motion:** Reduce motion is explained on screen. Exhale collapses the orb fully to nothing
  and hold empty stays empty (hidden in reduce motion); other phases keep a static orb under
  reduce motion, and the progress rings/text remain. Users still pause/stop sessions.
- **Labels and targets:** buttons/icons/switches/fields carry labels; icon controls and switches
  are 44 pt, fields 48 pt; canvas orb/rings are marked decorative and duplicated by text.
- **Timing:** users start all timers explicitly; pause/resume and skip exist; rest supports +15 s;
  warnings and completion cues are also shown as text/visual banners; sound previews toggle
  between play and stop and clear when leaving the screen or backgrounding the app.
- **Settings feedback and sound picker:** the Settings header shows a check icon with
  **Auto-saved** beside the title; its accent refreshes briefly after persisted changes (icon and
  wording stay present, not colour-only). Each per-phase sound row is one full-row labelled
  button whose label includes the phase, selected sound and tone; tapping anywhere on the row,
  including the summary, expands or collapses it. The picker is a full-screen page with a native
  Back header, a grouped list and normal page scrolling, so all 21 options and Back stay reachable
  on compact screens.

## Criterion checklist (AA/Level A unless noted)

| Criterion | Status | Evidence / remaining check |
|---|---|---|
| 1.1.1 Non-text content | Implemented | Buttons/icons have labels; orb/rings canvas decorative with phase/time text; device TalkBack wording to verify. |
| 1.2 Media alternatives | N/A | No prerecorded media. |
| 1.3.1 Info and relationships | Implemented | Screen titles/headings described; editor cards, groups and fields ordered; device reading order to verify. |
| 1.3.2 Meaningful sequence | Implemented | Vertical page order, controls pinned in player; logic order matches visual order. |
| 1.3.3 Sensory characteristics | Implemented | Instructions name controls/steps, not only colour/sound. |
| 1.3.4 Orientation | Device check | No app-level portrait lock in project config; verify on device. |
| 1.3.5 Identify input purpose | N/A | No identity/personal-data inputs. |
| 1.4.1 Use of colour | Implemented | Fill + weight + icon shapes + text labels; monochrome palette still differs by luminance/shape. |
| 1.4.3 Contrast (minimum) | Implemented + tested | Light/dark ink, muted, accent, on-accent, danger and quiet-button pairs pass 4.5:1; disabled controls are exempt but remain labelled. |
| 1.4.4 Resize text | Partially verified | Headless tests render compact 360x640 and text scale 2.0, including both players with controls on-screen; player cards scroll at large text while controls stay pinned; real Android font-scale pass still needed. |
| 1.4.10 Reflow | Partially verified | Settings/editors, the full-screen sound picker list and large-text player cards scroll vertically; compact tests pass; device pass at large text needed. |
| 1.4.11 Non-text contrast | Implemented + tested | Accent/danger fills and text, quiet buttons, icons, custom switch tracks/knobs/borders, field outlines and ring tracks/arcs pass 3:1; native Venule focus ring not device-verified. |
| 1.4.12 Text spacing | N/A/device | Native Android text (no web stylesheet); large-text test covers layout only. |
| 1.4.13 Content on hover/focus | N/A | No hover/focus-only content. |
| 2.1.1 Keyboard | Device check | Venule controls are focusable and custom switch uses `focus_for`; physical keyboard/TalkBack pass needed. |
| 2.1.2 No keyboard trap | Device check | Sheets and screens close with Back/Cancel; no modal traps in code; verify on device. |
| 2.1.4 Character shortcuts | N/A | No single-key shortcuts. |
| 2.2.1 Timing adjustable | Essential/implemented | User-started timers; pause/resume, skip, +15 s rest, stop; timer durations are the app's purpose. |
| 2.2.2 Pause, stop, hide | Implemented | Motion starts only with a user-started session, pause/stop available, reduce motion supported; sound previews toggle play/stop and stop on exit/background. |
| 2.3.1 Three flashes | Implemented | No flashing content; calm tonal cues. |
| 2.4.3 Focus order | Device check | Logical screen stack/order; verify keyboard/TalkBack traversal. |
| 2.4.6 Headings and labels | Implemented | Titles/headings and control labels are described; tests cover labels. |
| 2.4.7 Focus visible | Device check | Venule focus styles and `focus_for` on custom switches; visual check needed on device. |
| 2.4.11 Focus not obscured | Device check | Forms scroll above keyboard; previous keyboard issue requires device confirmation. |
| 2.5.1 Pointer gestures | Implemented | No multi-point/path gesture required; system Back button and edge-swipe both supported. |
| 2.5.3 Label in name | Implemented | Visible button labels match accessibility labels; test taps use those labels. |
| 2.5.4 Motion actuation | N/A | No tilt/shake actuation. |
| 2.5.7 Dragging movements | N/A | No drag-only actions. |
| 2.5.8 Target size (minimum) | Implemented | Icon buttons/switches 44 pt, fields 48 pt; custom switches keep 44 pt row target. |
| 3.1.1 Language of page | Device check | UI copy switches English/pt-BR in-app; Android/TalkBack voice language follows system and must be checked on device. |
| 3.2.1 On focus | Implemented | Focus does not change context; action activates controls. |
| 3.2.2 On input | Implemented | Inputs edit local draft; none navigate unexpectedly. |
| 3.2.6 Consistent help | N/A | No help mechanism; contextual hints shown inline. |
| 3.3.1 Error identification | Implemented | Inline validation messages beside affected card/control; invalid Save disabled. |
| 3.3.2 Labels or instructions | Implemented | Every field/switch has a label; reduced-motion/variation hints added. |
| 3.3.3 Error suggestion | Implemented | Validation copy states allowed ranges. |
| 3.3.4 Error prevention | Implemented | Delete/stop/discard confirmations; validation before save. |
| 3.3.7 Redundant entry | Implemented/N/A | Single-screen editors; no repeated multi-step data entry. |
| 3.3.8 Accessible authentication | N/A | No authentication. |
| 4.1.2 Name, role, value | Implemented | Buttons/fields/switches/tabs use semantics (`describe_switch`, selectable/selected); custom switch adds switch role and checked state. |
| 4.1.3 Status messages | Device check | Errors/summaries appear as text; whether TalkBack announces transient validation messages automatically needs device verification. |

## Minimum device pass before claiming conformance

1. TalkBack: labels, switch state, selected tabs, validation announcement, reading order, language.
2. Keyboard/switch access: focus visibility, order, no trap, soft keyboard not covering fields/buttons.
3. Contrast on device in light, dark and grayscale/monochrome; screenshots of Settings/Home/player.
4. Text scale up to 200% and compact/landscape screens; rotation if supported.
5. Audio: continuous breathing phase loop and metronome work/rest toggles (start/stop/pause, no overlap).
