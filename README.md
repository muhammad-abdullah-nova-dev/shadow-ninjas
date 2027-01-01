<div align="center">

# 🥷 Shadow Ninjas

**A 3D third-person action game built with Unity and C#**

*Infiltrate enemy strongholds, lock on to targets, and take them down with precision shuriken throws across four handcrafted levels.*

![Unity](https://img.shields.io/badge/Engine-Unity-black?style=for-the-badge&logo=unity)
![Language](https://img.shields.io/badge/Language-C%23-239120?style=for-the-badge&logo=csharp)
![Platform](https://img.shields.io/badge/Platform-Windows-0078D6?style=for-the-badge&logo=windows)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen?style=for-the-badge)

</div>

---

## 🎮 About the Game

Shadow Ninjas puts you in the shoes of a stealthy ninja navigating enemy-filled environments. You move through castle grounds guarded by patrolling knights and archer lookouts, using a target-lock system to aim and throw shurikens with precision. Clear each level, manage your limited lives and ammo, and push through to the credits.

The game features a full scene flow — from an animated main menu with a controls guide, through four gameplay levels, to a credits screen — with save/load persistence so progress carries between sessions.

---

## ✨ Features

| Feature | Details |
|---|---|
| 🥷 **Player movement** | WASD movement, jumping, ground detection via Rigidbody |
| 🎯 **Target-lock & throwing** | Right-click to lock on, left-click to throw a shuriken at the locked target |
| 🏹 **Enemy AI** | Archer enemies that shoot arrows on a timed cycle; knight enemies that patrol waypoints |
| 🗺️ **Patrol system** | Three traversal modes — Loop, Random, and Backtrack — with configurable waypoints |
| 🕯️ **Torch mechanic** | Shurikens extinguish torches, cutting enemy light sources and area visibility |
| 💾 **Save system** | Binary serialization saves life count, shuriken count, scene index, and world position |
| 📊 **HUD** | Three-life and three-shuriken UI icons that update in real time |
| 🏆 **Win / Lose flow** | Trigger-based win and lose detection with score display and level reload or progression |
| 🎬 **Cutscene** | Fade-based opening cutscene before Level 0 with animated text |
| 💡 **Tips system** | Context-aware hint panels that appear and disappear as the player enters trigger zones |
| 🔊 **Full audio** | Background music per level, footstep sounds, shuriken throws, arrow burns, torch crackle, crate impacts, and win/lose stings |
| ⏸️ **Pause menu** | Esc to pause and resume at any point during gameplay |

---

## 🕹️ Controls

| Input | Action |
|---|---|
| `W` `A` `S` `D` | Move |
| `Space` | Jump |
| `Right Mouse Button` | Aim / lock on to nearest target |
| `Left Mouse Button` | Throw shuriken at locked target |
| `Esc` | Pause / Resume |

---

## 🗂️ Project Structure

```
ShadowNinjas/
│
├── Assets/
│   ├── Animation/          # Animation clips and controllers (ninja, background, shuriken pickup)
│   ├── Audio/
│   │   ├── Music/          # Per-level background music
│   │   └── Sounds/         # SFX — footsteps, throws, burns, impacts, stings
│   ├── Backgrounds/        # UI and background images (forest, mountain village, HUD icons)
│   ├── Characters/
│   │   ├── Ninja/          # Player ninja FBX, textures, animation controller
│   │   ├── Knight/         # Knight enemy FBX, patrol animations, controller
│   │   └── Archer/         # Archer enemy FBX, shooting animations, controller
│   ├── Prefabs/            # All reusable prefabs (player, enemies, ammo, environment, UI)
│   ├── Scenes/             # MainMenu, Level_0 → Level_3, Credits
│   ├── Scripts/            # All C# game logic (see below)
│   ├── Textures/           # Environment and object textures
│   ├── Materials/          # Materials for environment and characters
│   ├── Meshes/             # UI meshes and life/ammo indicator sprites
│   ├── Shaders/            # Custom shaders
│   └── Fonts/              # UI fonts
│
├── Packages/               # Unity package manifest
├── ProjectSettings/        # Unity project and build configuration
└── UserSettings/           # Local editor preferences (not tracked in play)
```

---

## 🧠 Scripts Overview

| Script | Purpose |
|---|---|
| `PlayerController.cs` | Handles WASD movement, jumping, ground detection, shuriken throwing, and target-lock raycasting |
| `PlayerStats.cs` | Tracks life and shuriken counts, updates HUD icons, triggers lose condition on zero lives |
| `PlayerData.cs` | Serializable snapshot of player state (life, shurikens, scene index, world position) |
| `SaveSystem.cs` | Binary-formatter save/load to `Application.persistentDataPath/player.ninja` |
| `SavedInfo.cs` | Static class holding in-memory state between scene loads |
| `CameraController.cs` | Follows player with offset; performs an opening pan from goal to start on scene load |
| `EnemyShoot.cs` | Triggers archer shoot animation on a random interval; spawns an arrow prefab with forward force |
| `Arrow.cs` | Applies rotation to match velocity on spawn, plays burn audio, self-destructs after lifetime |
| `PatrolController.cs` | Moves enemies between waypoints in Loop, Random, or Backtrack mode with footstep audio |
| `TorchController.cs` | Manages particle system, lights, and audio on a torch; extinguishes when hit by a shuriken |
| `Crosshair.cs` | Handles target-lock UI crosshair positioning and target tracking |
| `Aura.cs` | Plays a pickup sound when the player enters the ammo pickup trigger |
| `ballAI.cs` | Roaming AI using a coroutine-based state machine for non-patrol enemy movement |
| `winTrigger.cs` | Shows win UI, plays gong, animates score counter, saves progress, loads next scene |
| `loseTrigger.cs` | Shows lose UI, plays audio sting, reloads current scene after a delay |
| `tipsTrigger.cs` | Activates and deactivates contextual hint panels as the player enters/exits trigger zones |
| `CrateSound.cs` | Plays an impact sound when a crate's Rigidbody comes to rest |
| `MainMenu.cs` | Manages main menu panel switching (main, controls, movement, aiming, lives, ammo, goal) |
| `PauseMenu.cs` | Toggles pause state on Esc, freezes `Time.timeScale`, shows/hides pause canvas |
| `creditsButton.cs` | Loads a named scene (used to return from credits to main menu) |
| `Cutscene1.cs` | Fade-based cutscene controller with timed text transitions before Level 0 |

---

## 🏰 Levels

| Scene | Description |
|---|---|
| `MainMenu` | Animated entry point with controls guide, movement tips, HUD explanation, and cutscene intro |
| `Level_0` | Tutorial — introduces movement, target-lock, shurikens, and torch mechanics in a contained space |
| `Level_1` | Open courtyard with patrolling knights and archer lookouts on walls |
| `Level_2` | Tighter corridors, more enemies, introduces crate obstacles and advanced patrol routes |
| `Level_3` | Final gauntlet — multi-wave enemy placement, limited ammo, and the hardest layout |
| `Credits` | Scrolling credits screen with a return-to-menu button |

---

## 🚀 Getting Started

### Requirements

- [Unity Hub](https://unity.com/download)
- Unity Editor **2022.x or later** (open the project and accept any upgrade prompts)
- A desktop machine capable of running the Unity Editor

### Open the Project

1. Clone or download this repository.
2. Open **Unity Hub** → **Add project from disk**.
3. Select the folder containing `Assets/`, `Packages/`, and `ProjectSettings/`.
4. Let Unity import all assets (first import takes a few minutes).

### Play in Editor

1. Open `Assets/Scenes/MainMenu.unity`.
2. Press **▶ Play**.
3. Start the game from the main menu.

### Build

1. Go to **File → Build Settings**.
2. Confirm the scene order: `MainMenu`, `Level_0`, `Level_1`, `Level_2`, `Level_3`, `Credits`.
3. Select your target platform and click **Build**.

---

## 📦 Dependencies

| Package | Purpose |
|---|---|
| Unity UI | Canvas, Image, Text, Button components |
| TextMesh Pro | High-quality UI text rendering |
| Timeline | Cutscene sequencing |
| Unity Test Framework | Editor and play-mode unit tests |

All dependencies are declared in `Packages/manifest.json` and resolved automatically by Unity Package Manager.

---

## ⚠️ Notes

- **Large assets:** One ninja FBX (`Ch24_nonPBR@Ninja Idle.fbx`) is ~51 MB. GitHub accepts it but warns about files over 50 MB. If you fork and add more large assets, consider setting up [Git LFS](https://git-lfs.github.com).
- **Save file location:** Progress is stored at `Application.persistentDataPath/player.ninja` — on Windows this is typically `%AppData%\..\LocalLow\<CompanyName>\<ProductName>`.
- **Asset licenses:** Verify that all included character models, textures, music, and sound effects are cleared for redistribution before making this repository public or using it commercially.

---

## 📄 License

No license file is included. Without an explicit license, others may not reuse or redistribute any part of this project. Add a license file (e.g. MIT) if you intend to share it openly.

---

<div align="center">
Made with Unity · C# · lots of shurikens 🌟
</div>
