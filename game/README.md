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

## Battle Royale foundation

The project now includes an integrated Battle Royale arena scene at `res://scenes/battle_royale_arena.tscn`, reachable from the title screen through **ENTER BATTLE ARENA**. This is part of the same game project, not a separate product or release.

Current connected systems:
- Five arena AI combatants and one player combatant.
- Reusable health/shield component with healing, restoration, elimination, and reset behavior.
- Hitscan weapon foundation with magazine, reserve ammunition, fire cadence, reload, raycast hit resolution, and damage application.
- Match phase/roster/elimination/winner state machine.
- Shrinking safe-zone simulation with time-scaled outside damage.
- Combat HUD for alive count, health, shield, and ammunition.
- Desktop fire/reload inputs and touch fire/reload controls in the shared touch layer.

Battle controls: desktop uses right mouse button to capture the camera, left mouse button to fire, and R to reload. Mobile uses the on-screen FIRE and LOAD controls, the left movement joystick, and right-side look drag.

The arena currently uses a procedural greybox and capsule combatant placeholders. These establish the connected gameplay loop and are not final anime character art or final environment assets. The current bots are first-pass combat AI; navigation, cover tactics, animation, and advanced behavior remain to be developed.

CI imports and launches the arena scene and runs dedicated match-flow, safe-zone, and combatant health tests. Passing headless tests confirms project/script/scene startup and tested logic, not full real-device gameplay or performance.


### Battle Royale combat loop expansion

The current arena slice now also includes:
- Twelve distributed pickup points with health kits, shield cells, and ammunition crates.
- Automatic proximity collection with no waste when a health/shield pool or ammunition reserve is already full.
- Capped reserve ammunition and a reusable ammunition grant API.
- Bot-versus-bot target acquisition in addition to player targeting, with eliminated actors excluded from target selection.
- A final-circle phase transition when the roster reaches four living combatants.
- A dedicated loot smoke test covering healing, shield restoration, ammunition capacity, duplicate collection protection, and full-health pickup rejection.

These are functional greybox systems. Pickup presentation, balancing, loot rarity, tactical bot behavior, and final art remain active production work.


### Weapon inventory expansion

- Data-driven weapon profiles: Vanguard AR, Phantom SMG, Eclipse DMR, and Breach Shotgun.
- Two-slot inventory with pickup-based unlocks and active weapon switching.
- Per-weapon magazine and reserve-ammo state is preserved when switching.
- Weapon pickups are distributed into the arena loot field; full inventories reject additional weapons instead of silently deleting a slot.
- Ammo pickups route through the active inventory and respect that weapon's reserve cap.
- Desktop weapon switching is bound to F. Existing touch fire/reload/movement/look controls remain in place; a dedicated touch weapon-switch affordance is a remaining UX task.
- CI includes a weapon-inventory smoke test for profile application, switching, ammo persistence, capacity limits, duplicate rejection, and ammo pickups.

The weapon profiles now apply distinct handling: the Vanguard AR and Phantom SMG are automatic with different spread/recoil behavior; the Eclipse DMR is semi-automatic with a tight precision cone; the Breach Shotgun is pump-action and fires eight individually spread pellets whose combined damage is capped by its profile. Recoil accumulates into shot dispersion and recovers over time. The core implementation remains hitscan; projectile weapons, camera recoil animation, weapon-specific audio/VFX, reload animations, and final art remain later production tasks.

### Tactical Battle Royale bot AI

- Bots patrol around their deployment position when no valid opponents are detected.
- Target selection scores visible opponents by distance and remaining health, while excluding eliminated combatants.
- Bots strafe while engaging at weapon range and only attack when line of sight is clear.
- Bots seek nearby arena cover or retreat when line of sight is blocked or their health falls below the configured threshold.
- Arena cover objects are registered in the `battle_cover` group for AI queries.


### Verdant Reach Battle Royale environment pass

- Replaced the flat greybox arena with a deterministic, procedurally assembled Verdant Reach battlefield.
- Added four readable biome zones: Fernwood Glade, Mosslight Wetlands, Old Kingdom Ruins, and Canopy Reach.
- Added the Riverglass waterway and two bridge crossings, plus the Great Root, Canopy Observatory, Forgotten Shrine, Mistfall Basin, and Wayfinder Camp landmarks.
- Added forest canopy clusters, understory, moss rocks, old path stones, Atlas waymarks, and tactical cover registration for trees, rocks, bridges, and ruins.
- Added atmospheric distance fog and a dedicated smoke test for landmark presence, water features, foliage, waymarks, and AI cover.
- The environment is assembled from native low-cost Godot primitives and cached materials so it remains self-contained while final art assets are being produced.
- This is a substantial environment greybox, not final art: detailed character models, foliage atlases, terrain textures, ambient effects, and device performance profiling remain active production milestones.


### Distinct weapon handling pass

- Added per-profile spread, recoil accumulation/recovery, pellet count, and trigger mode.
- AR and SMG support automatic fire with different handling; DMR requires individual trigger presses; shotgun uses pump-action cadence and eight-pellet spread.
- Shotgun shell damage is divided across pellets, so the total damage at a perfect close-range hit remains bounded by its profile.
- Player input now respects automatic versus semi-auto/pump-action trigger behavior.
- CI verifies the shotgun pellet count, spread, and pump-action configuration alongside existing inventory and ammo tests.


### Distinct weapon handling pass

- Added per-profile spread, recoil accumulation/recovery, pellet count, and trigger mode.
- AR and SMG support automatic fire with different handling; DMR requires individual trigger presses; shotgun uses pump-action cadence and eight-pellet spread.
- Shotgun shell damage is divided across pellets, so the total damage at a perfect close-range hit remains bounded by its profile.
- Player input now respects automatic versus semi-auto/pump-action trigger behavior.
- CI verifies the shotgun pellet count, spread, and pump-action configuration alongside existing inventory and ammo tests.


### Battle Royale zone feedback

- Added an emissive boundary ring that follows the live safe-zone radius as the circle contracts.
- Added a dedicated integration smoke test that advances the safe-zone simulation and verifies the visible ring shrinks with it.


### AI combat weapon integration

- Tactical bots now use the same hitscan weapon component as the player instead of applying abstract direct-damage calls.
- Bot fire consumes magazine ammunition, respects weapon cooldowns and spread, and reloads when the magazine is empty and reserve ammunition remains.
- AI damage is scaled through the weapon profile for balance while retaining real raycast collision and hit confirmation.
- Added a dedicated headless combat smoke test that verifies a bot expends ammunition and damages a target through the weapon system.


### Verdant Resonance Trial

The offline exploration scene now includes an optional, non-combat timed traversal challenge. Find five glowing resonance waymarks across Verdant Reach before the three-minute timer expires. The gates use proximity detection, a compact on-screen timer and progress counter, and a completion signal. The dedicated `verdant-trial.yml` workflow imports the production exploration project and tests all five gate activations without running the separate combat arena.
