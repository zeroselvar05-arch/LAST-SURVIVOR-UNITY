# LAST SURVIVOR — Production Game Project

**Engine:** Godot 4.8 stable  
**Renderer:** Compatibility  
**Status:** First production implementation slice in progress.

This is the production project, separate from the isolated feasibility prototype in `prototypes/godot-android-feasibility/`.

## Current implementation

- Offline-first 3D exploration scene.
- Third-person placeholder player and camera.
- Keyboard and initial mobile touch controls.
- Procedurally assembled Verdant Reach blockout using primitive geometry.
- Five landmark discovery areas loaded from the structured region content pack.
- Atlas discovery progress saved locally in `user://last_survivor_save.json`.
- Five linked exploration quests: the first waymark, Canopy Observatory lens, Forgotten Shrine symbols, Mistfall Basin route lights, and the Great Root restoration.
- Canopy Observatory uses a physical three-beacon sequence puzzle (Leaf → Tide → Sky) with progress validation and Atlas unlock.
- Two NPC interactions: Tavi introduces the first waymark; Keeper Elin explains the shrine symbols.
- Data-driven quest progression, prerequisite gating, reward unlocks, and local persistence for discoveries and completed steps.
- Android debug export preset for the public GitHub Actions build workflow.

## Controls

- Desktop: WASD / arrow keys to move, right mouse button to capture the camera, Space to jump, E to interact, Q to use the current utility ability, C to cycle characters.
- Touch: left virtual joystick to move, drag the right side to look, ACT to interact, JUMP to jump, SKILL to use the current utility ability, CHAR to cycle characters.
- Aerin: Breeze Step; Rowan: Root Bridge; Sora: Echo Reveal; Nami: Tide Steps. These are traversal and discovery abilities, not combat abilities.

Touch input is code-level implementation and still requires the consolidated Android device validation milestone.

## Menus and settings\n\nThe title screen is the project entry point. Continue is enabled when a local save exists. Character selection and settings are available before entering the region. During play, the pause button or Escape opens the pause menu. Settings persist separately from game progress.\n\n## Build

Open this folder in Godot 4.8 stable, or use the repository's GitHub Actions workflow to export a debug APK. The workflow uses matching official Godot export templates, JDK 17, Android SDK components, and a temporary debug signing key.

The debug APK is not a release build. Never use the temporary CI debug key as a production signing identity.

The CI suite also runs `tests/quest_progress_smoke.gd` to verify the first quest's step order, reward unlocks, the Canopy beacon sequence and reset behavior, Atlas discovery, four-character roster loading, character cycling, settings persistence, and offline save/reload.

## Content and assets

- `data/verdant_reach.json` mirrors the engine-neutral content pack in `GAME_CONTENT/verdant_reach.json`.
- The current region uses placeholder primitive geometry only.
- Third-party art assets are not yet integrated. Add them only after source, license, attribution, format, and mobile performance are checked in `GAME_LIBRARY/catalog.json`.
