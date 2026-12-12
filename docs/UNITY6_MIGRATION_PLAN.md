# LAST SURVIVOR — Unity 6 migration plan

Status: audit branch only. No Unity editor upgrade or Android build has been performed.

## Verified baseline
- Repository: `zeroselvar05-arch/LAST-SURVIVOR-UNITY`.
- Recorded editor version: Unity 2022.3.20f1.
- The Assets root currently exposes only `Scripts/`; no scenes, prefabs, materials, models, textures, or input-action assets were found in the inspected root.
- The visible scripts are minimal starter components:
  - `GameManager.cs`: score and game-over fields.
  - `Player.cs`: legacy Input Manager axes and direct Transform translation.
  - `WaveManager.cs`: a wave counter with zombie-specific naming.
  - `Weapon.cs` and `Zombie.cs` are legacy files; retained unchanged and not adopted into the current product direction.
- `Packages/manifest.json` currently lists only `com.unity.collab-proxy`.
- The V16 archive is stored in the separate `LastSurvivor-V16` repository; it has not been extracted or merged.

## Migration guardrails
1. Keep `main` and the V16 archive unchanged as recovery points.
2. Perform Unity 6 conversion only in a separate copy/branch using the actual Unity editor; do not edit `ProjectVersion.txt` by hand and call that a migration.
3. Inventory scenes, prefabs, script references, package dependencies, input settings, Android Player Settings, graphics APIs, and build scenes before conversion.
4. Resolve compile errors and package compatibility before adding new gameplay systems.
5. Keep the current design direction: original realistic battle-royale setting, no zombies, no borrowed franchise characters or assets.
6. Add gameplay systems in independent folders and scenes; do not delete legacy scripts until their references are understood and a reversible replacement exists.
7. Treat local hotspot multiplayer as a separate networking acceptance test. Do not assume internet multiplayer and hotspot play are interchangeable.

## Required Unity 6 acceptance gates
- Unity 6 editor opens the migrated copy without unresolved package errors.
- All C# scripts compile with zero errors.
- A boot scene and player scene are present and load correctly.
- Android target is selected and Android build support is installed in the cloud editor.
- Development APK builds successfully and installs on a test Android device.
- Touch controls, camera, scene loading, pause/resume and device orientation are checked on-device.
- A later networking test validates local discovery and connection over a phone hotspot; no multiplayer readiness claim before this test.

## Current blocker
The connected GitHub source alone does not include a complete Unity project (no scenes or prefabs were found in the inspected Assets root), and this session has no Unity Editor/Build Automation action exposed to run a real Android build. The next step is to recover/import the complete project assets or confirm that the cloud Unity workspace already contains them, then perform the editor-driven migration and build.
