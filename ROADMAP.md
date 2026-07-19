# Music Wizard — Roadmap

## Vision

A solfège / ear-training combat RPG. Seven worlds, one per church mode, each themed to a
natural element (e.g. Aeolian = fire). You fight by identifying what you hear:

- **Attacks are recognition challenges** — identify scale degrees, intervals, chords, or
  combinations. More/faster/harder recognition = bigger attacks.
- **Leveling:** using an attack builds skill and unlocks harder variants of it.
- **Cross-mode play:** attacks learned in one mode remain usable in worlds of other
  modes — deliberately harder, because you must hear the attack outside the ambient mode.
- **Difficulty knobs:** time limits, irregular rhythms, and "silent" stretches where the
  drone drops out and you must hold the root in memory. This keeps even low-level attacks
  useful late-game.
- **Enemies have modal weaknesses** — choosing the right mode/attack matters.
- **Turn-based combat:** encountering enemies freezes the world into round-based combat.
- Exploration gates (doors/chests) use **timbre** recognition — name the instrument.

## Architecture principles

- **World = root, challenge = mode.** The world provides the tonic: the Drone owns a
  `root_offset` and pitches itself to it. Each challenge/attack carries its own scale.
  The guesser reads the world's drone offset and shifts every challenge note by the same
  amount, so notes and drone always share a key.
- **Recognition vs combat.** `tone_guesser` is a *recognition service only*: it plays a
  challenge and judges it, emitting a pure `correct_guess` signal. Damage and element are
  *combat* data owned by a (future) combat layer — never in the guesser or the challenge
  record.
- **Data-driven.** Scales are offset lists in a table (`scales`), keyed by name; a
  challenge is a data record (`{type, count, scale, range, ...}`) handed to
  `start_challenge(Dictionary)`. New scales and attacks are *data*, not new code.
- **Ownership ≠ control.** Components (Drone, guesser) own their state and expose
  interfaces; other nodes read and command them through those interfaces rather than
  containing them.

## Status

### Done

- Player movement (`CharacterBody2D` + `move_and_slide`), collision, MVP world + enemy.
- Two worlds + reusable **Portal** (scene switching via `change_scene_to_file`).
- **Data-driven scale engine** — any scale as an offset list (modes + pentatonic +
  chromatic); `calc_scale` builds pitch ratios from the loaded scale.
- **Challenge engine:** data records; degree-**sequence** challenges (`count`); random
  **multi-octave** generation with octave-independent answers; **phase-gated** input
  (`input_active`) so guesses can't land mid-playback; external `start_challenge(record)`
  entry point.
- **Drone:** per-world tonic reference, owns `root_offset`; challenges auto-tune to it.
- **Interval challenges — generation:** semitone-precise (distinguishes major/minor),
  root/octave-shifted, supports compound (beyond-octave) intervals.
- Combat seam: `correct_guess` → enemy takes damage (placeholder).

### In progress

- **Interval answer UI (input picker).** Semitone intervals span more values than the
  number keys allow, so answering them needs an on-screen picker. Generation logic is
  done; the input layer is next.

### Next

- Interval **judging** (compare the player's picked interval to `target`).
- **Chord** challenges — identify the root degree (reuses degree-key input; arpeggiated
  first, since one `AudioStreamPlayer` plays one pitch at a time).
- Refactor: extract a shared `play_note(offset, octave)` helper to de-duplicate the pitch
  math currently copied between the degree and interval branches.

### Backlog / bigger pillars

- **Turn-based combat state machine** (freeze world; explore ↔ combat). This becomes the
  combat layer that owns damage/element and hears `correct_guess`, retiring the
  enemy-hardcodes-damage placeholder.
- **Leveling + autoload/singleton** for player state that must survive world switches
  (`change_scene_to_file` frees everything).
- Attack menu, per-attack animations, difficulty modifiers (time limit, rhythm, wavering
  drone as a recognition-difficulty param).
- Polyphony for real (simultaneous) chords; background music per level.
- Content: per-element world art, enemies with modal weaknesses, instrument-ID doors.
- Hardening: dedicated `move_*` input actions (currently on built-in `ui_*`), collision
  layers, `Camera2D`.

## Known cruft / cleanup

- Early learning-experiment files (`low_level.*`, `node_2d.*`, `sub_rect.*`) — safe to
  delete.
- `type: "scale"` in the challenge record should be renamed `"degree"`.
- The drone-offset→multiplier `if/else` collapses to `2 ** (offset / 12.0)` (handles
  negatives directly); duplicated in two spots.
