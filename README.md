# Music Wizard

A 2D top-down **ear-training RPG** built in Godot 4 (GDScript). You explore worlds and
fight enemies by **recognizing music by ear** — naming scale degrees, intervals, and
chords played over a droning tonic. Each world is a different **church mode**, themed to
a natural element.

## The idea

- Every world **drones its root note** (a constant tonic reference) and is set in one
  musical **mode**.
- Encountering an enemy starts a **recognition challenge**: the game plays tones /
  intervals / chords, and you identify them on the keyboard.
- Correct recognition = a successful **attack**. Harder challenges (longer sequences,
  intervals, chords, later: time limits and irregular rhythms) become stronger attacks.
- Attacks learned in one mode stay usable in other worlds — harder there, because the
  ambient mode differs from the attack's.

## Tech

- **Godot 4.x**, GDScript (not C#).
- Main scene: `worlds/ionian/ionian.tscn`. Press **F5** in the editor to run; **F6** runs
  the currently open scene.

## Layout

- `worlds/<mode>/` — one scene per mode. Each world instances the shared reusable
  components below and configures them (its drone's root, its background).
- `game/audio/` — `tone_guesser` (the recognition / challenge engine) and audio samples.
- Reusable component scenes: **Drone** (the per-world tonic), **Portal** (walk-in scene
  switching), **Player** (`CharacterBody2D` movement), **Enemy**.

See [ROADMAP.md](ROADMAP.md) for architecture principles, current status, and what's next.

## Notes

- The `.godot/` folder is Godot's regenerated cache and is git-ignored — never commit it.
  If dependencies ever "fail to resolve" after moving files, reload the project rather
  than editing `.tscn` files by hand.
