# Verdant Reach — Implementation Status

Date: 2026-12-16  
Status: **First production vertical slice in progress — not a complete game**

## Implemented in the production Godot project

Project location: `game/`

- Godot 4.8 project using the Compatibility renderer.
- Third-person player controller, camera, keyboard input, and initial touch joystick/look/jump/interaction controls.
- Procedural first-region blockout with five landmarks: Riverglass Crossing, Canopy Observatory, Forgotten Shrine, Mistfall Basin, and the Great Root.
- Two NPC interactions: Tavi and Keeper Elin.
- Five linked exploration quests with prerequisite gating and step progression.
- Atlas discovery tracking and local save persistence under `user://last_survivor_save.json`.
- Save schema migrations through version 4, including discovered locations, quest steps, completed quests, unlocked rewards, and selected character.
- Title screen with new journey/continue, character selection, and settings.
- Pause/resume/return-to-title flow.
- Persistent master volume, camera sensitivity, and reduced-effects settings.
- Four character profiles with safe traversal/discovery abilities:
  - Aerin — Breeze Step.
  - Rowan — Root Bridge.
  - Sora — Echo Reveal.
  - Nami — Tide Steps.
- Character cycling, ability cooldown, touch buttons, and selected-character persistence.
- Automated regression test for the first quest, reward unlocks, character roster, character cycling, and offline save/reload.
- Automated headless project import, scene launch, and Android debug APK export.

## Latest verified build — menu and settings update\n\n- GitHub Actions run: https://github.com/zeroselvar05-arch/LAST-SURVIVOR-UNITY/actions/runs/49750147819\n- Title, gameplay, character-selection, and settings scenes: passed headless smoke tests.\n- Quest, reward, character roster, settings, and offline save regression test: passed.\n- Android debug APK export and artifact upload: passed.\n- APK size: 27,516,509 bytes.\n- SHA-256: `f226396d330d758a91bf5d7aa093f05602e81bcd77157836a4e74d9604e0d4d1`.\n\n## Earlier verified build

- GitHub Actions run: https://github.com/zeroselvar05-arch/LAST-SURVIVOR-UNITY/actions/runs/49749207563
- Result: production project smoke test and quest/save regression test passed; Android debug APK export and artifact upload passed.
- Artifact: `LAST-SURVIVOR-Android-Debug-APK`.
- APK size: 27,498,775 bytes.
- SHA-256: `4844552f08bc1cc48744feb40e743ed0166f5e94acf23df97ef4d56113bb482d`.

This APK is a debug build of the current early slice. It is not a release build and has not been installed or performance-tested on the target phone.

## Still outstanding before this region can be called production-ready

1. Replace primitive character capsules with rigged character models and retargeted locomotion/idle animations.
2. Replace the procedural placeholder environment with curated stylized nature, rock, water, and landmark assets.
3. Turn the current step-sequence interactions into distinct lens-alignment, symbol-matching, and route-light puzzles.
4. Add polished title/menu flow, character selection screen, pause/settings, accessibility, and save recovery UI.
5. Add ambience, interaction sounds, music, and localization.
6. Profile the region on the target Android device and tune draw calls, textures, lighting, and memory.
7. Complete a consolidated touch-control and offline-resume test on the device.
8. Only after the offline solo loop is stable, evaluate local hotspot multiplayer.

## Asset integration note

The approved library contains CC0 base-character and stylized-nature resources. The official pack pages confirm that free subsets exist and that the models are offered in engine-neutral formats. No third-party binary files have been copied into the repository yet; exact free-subset contents and mobile suitability must be checked before integration.

- Universal Base Characters: https://quaternius.com/packs/universalbasecharacters
- Stylized Nature MegaKit: https://quaternius.com/packs/stylizednaturemegakit

## Completion rule

Do not mark Verdant Reach complete until its quests, puzzles, character movement/abilities, art assets, save behavior, touch controls, and target-device performance pass their respective gates. Do not mark LAST SURVIVOR complete until all planned regions and release requirements are delivered.
