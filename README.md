# PvZ-Godot

A small 3D **tower-defense game inspired by *Plants vs. Zombies***, built from scratch with **Godot 4.5** and GDScript.

> This project was developed as a class project.

> **Unofficial fan project.** This project is not affiliated with, endorsed by or sponsored by Electronic Arts or PopCap Games. *Plants vs. Zombies* and all related names and characters are the property of their respective owners.

## What is implemented

- **3D lawn grid** ([`map.gd`](game/scripts/map/map.gd)): a 5×9 board generated at runtime with a checkerboard pattern. Each tile is an `Area3D` that tracks whether it is occupied.
- **Mouse-driven planting** ([`camera.gd`](game/scripts/camera.gd), [`game_manager.gd`](game/scripts/game_manager.gd)): click a seed card, a preview of the plant follows the cursor, and a second click on a free tile plants it. Clicks are resolved with a ray cast from the camera.
- **Sun economy**: you start with 50 sun, sun falls from the sky at random intervals, and sunflowers produce more. Sun is picked up by clicking it and disappears (with a fade-out warning) if left too long.
- **Seed cards with cooldown** ([`seed_card.gd`](game/scripts/HUD/seed_card.gd)): each card has a cost and a recharge time, shown with a progress bar. Cards are greyed out when you cannot afford them.
- **Plants**
  - *Sunflower* (50 sun): produces sun periodically.
  - *Peashooter* (100 sun): detects zombies in its lane with a ray cast and shoots peas while one is in range.
- **Zombies** ([`zombie.gd`](game/scripts/zombie.gd), [`zombie_spawner.gd`](game/scripts/generators/zombie_spawner.gd)): the first wave arrives 12 seconds after the level starts, spawning in random lanes. Zombies walk forward, stop to eat any plant they meet and resume walking when it is gone.
- **Warning effect**: a flashing red shader ([`zombie_proximity.gdshader`](game/shaders/zombie_proximity.gdshader)) and an audio cue are triggered when a zombie reaches the front line.
- **Audio**: background music, UI sounds and zombie/peashooter effects, handled by an autoloaded `AudioManager`.

## Architecture

- **Autoloads**: `GameManager` (sun, selected plant, global signals) and `AudioManager` (all sound playback).
- **Plant class hierarchy**: `BasePlant` → `OffensivePlant` → `Peashooter`, and `BasePlant` → `ProducerPlant` → `Sunflower`.
- **State machine** ([`state_machine.gd`](game/scripts/state_machine/state_machine.gd)): a small node-based state machine drives the animations and behaviour of the peashooter, sunflower and zombie (`idle`, `attack`, `walk`, `producing`…).
- **Signals** are used to decouple the HUD, the map and the game logic.

## Project structure

```
.
└── game/                  # Godot project (open this folder)
    ├── project.godot
    ├── assets/            # UI textures and seed cards
    ├── fonts/
    ├── models/            # 3D models (glTF / scene files)
    ├── scenes/            # HUD, entities, level, map
    ├── scripts/           # Gameplay code, state machine, audio
    ├── shaders/
    └── sound/             # Music and sound effects
```

## How to run it

1. Install **[Godot 4.5](https://godotengine.org/download)** (standard version, no .NET needed).
2. Clone this repository.
3. In the Godot project manager choose **Import** and select `game/project.godot`.
4. Press **F5** to play. The main scene is `scenes/levels/level.tscn`.

On the first import Godot will generate a `.godot/` folder; it is excluded by `.gitignore`.

## Controls

| Action | Input |
|---|---|
| Select a seed | Left click on its card |
| Plant | Left click on an empty tile |
| Collect sun | Left click on it |

## Possible improvements

- No win or lose condition: zombies can reach the end of the lawn without ending the game (the game-over screen is not wired up yet).
- Only two plants and a single zombie type; no health bars or lawn mowers.
- Zombie waves have a fixed spawn rate and no progression.
- No main menu, pause or settings.
- Some scripts are unused leftovers (for example `alarms.gd` and `music_player.gd`, whose logic now lives in `AudioManager`).
- Ideas: more plants and zombies, wave system, level progress bar, shovel tool, menus.

## Credits and legal

- The **source code** is released under the license in [`LICENSE`](LICENSE).
- This license applies **only to the original code**. Artwork, audio, fonts and models that come from third parties, including anything from *Plants vs. Zombies*, remain the property of their respective owners and are **not** covered by it.
- The pixel font is *Pixellari* by Zacchary Dempsey-Plante.
- 3D models of the peashooter and sunflower were exported from [Blockbench](https://www.blockbench.net/).
