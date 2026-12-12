# LAST SURVIVOR repository audit

Updated: 2026-12-12

## Verified from the repository
- Repository: `zeroselvar05-arch/LAST-SURVIVOR-UNITY`, default branch `main`.
- Unity editor version recorded in `ProjectSettings/ProjectVersion.txt`: `2022.3.20f1`. This does not match the requested Unity 6 target.
- `Packages/manifest.json` currently lists only `com.unity.collab-proxy` version `2.0.5`.
- `Assets/` currently exposes only `Scripts/`; no scenes, prefabs, materials, models, textures or input-action assets were found in the inspected root. The visible scripts are minimal starter components: `GameManager.cs` stores score/game-over state, `Player.cs` uses legacy Input Manager axes and direct Transform translation, and `WaveManager.cs` has zombie-specific wave naming. `Weapon.cs` and `Zombie.cs` are retained legacy files and are not adopted into the current no-zombie direction.
- A ZIP archive is also present at the repository root.

## Compatibility and preservation notes
- Do not delete or overwrite existing scripts or the archive as part of migration.
- The presence of `Zombie.cs` conflicts with the current product direction that excludes zombies; quarantine/deprecate it only through a reviewed, reversible change after inspecting references.
- The project currently identifies as Unity 2022.3.20f1. A Unity 6 migration needs a controlled editor/package compatibility pass and a cloud build verification; changing only the version string is not a valid migration.
- No successful Android build is claimed by this audit.

## Next steps
1. Inspect all scene, prefab, package and script references.
2. Confirm Unity Cloud Build configuration and target Android settings.
3. Create a preserved migration branch or snapshot before Unity 6 conversion.
4. Implement safe core systems in isolated folders and verify each change with Unity compilation/build.
