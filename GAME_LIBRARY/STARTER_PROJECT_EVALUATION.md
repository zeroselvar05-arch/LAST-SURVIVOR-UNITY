# Starter Project Evaluation — LAST SURVIVOR

Research date: 2026-12-16  
Status: candidate review only. No project has been forked, imported into production, or integrated into LAST SURVIVOR.

## Evaluation rules

A starter project is not accepted merely because it is open source or looks similar. Review code and bundled art licenses separately, verify the exact engine version, check mobile rendering and touch input, and test the actual Android export path. Reuse only small components that serve the approved design.

## Candidate 1 — Kenney: Starter Kit 3D Platformer

- Repository: https://github.com/EthannYakabuski/3dplatformerStarterKit
- What the repository documents: a 3D character controller, camera controls, double jump, collectible objects, moving platforms, gamepad support, and sound effects.
- License check: the repository contains a LICENSE.md with MIT terms for the template code. Its README identifies the included 2D sprites, 3D models, and sound effects as CC0.
- Version check: README describes Godot 4.3, while project.godot metadata declares Godot 4.5 and Forward Plus. This discrepancy must be resolved before import.
- Useful parts to study: scene organization, generic character movement, camera handling, reusable pickups, audio routing, and basic UI flow.
- Not suitable unchanged: it is a platformer starter, not LAST SURVIVOR's intended game loop or anime art direction.
- Missing proof: Android touch controls, performance on mobile renderer, offline package behavior, APK export, and compatibility with the selected future engine version.
- Decision: **candidate** for selective reuse after validation; not a production base yet.

## Candidate 2 — Hayward Morihara: Simplest Third-Person Controller Example

- Repository: https://github.com/HaywardMorihara/simplest-third-person-controller-example
- What the repository documents: a minimal 3D third-person camera and character movement learning example.
- License check: the repository contains a CC0 1.0 LICENSE file.
- Project status: the README says the simplest branch has known gaps and is not ready to serve as a game base. A separate template branch is described as still in development.
- Useful parts to study: a small camera-follow and movement implementation, if its engine version is compatible.
- Missing proof: exact current engine compatibility, mobile touch input, Android export, save system, and performance.
- Decision: **reference candidate only**, not a production foundation.

## Candidate comparison

| Requirement | Kenney 3D Platformer Kit | Hayward Controller Example |
|---|---|---|
| Source license evidence | MIT code; CC0 bundled assets | CC0 repository license |
| 3D movement/camera reference | Yes | Yes |
| Broader reusable project structure | Some | Minimal |
| Mobile touch controls documented | Not found | Not found |
| Android APK export proven | No | No |
| Offline behavior proven | No | No |
| Version clarity | README/project metadata mismatch | Needs verification |
| Recommended role | Selective systems reference | Learning/reference only |

## Reuse decision

Neither candidate should be copied wholesale into the production project. The Kenney kit is the more useful first import candidate because it contains a broader neutral 3D project structure and reusable movement/camera foundations. That is a research priority, not an engine selection or integration approval.

Before any adoption:
1. Import a clean copy into a disposable project with the exact tested engine version.
2. Resolve renderer compatibility and replace any non-mobile rendering assumptions.
3. Confirm that the character, camera, and scene remain responsive on Android.
4. Add and evaluate touch controls separately.
5. Verify an offline Android export.
6. Record performance and package measurements.
7. Preserve all license and attribution notices.

## Current conclusion

The reviewed public projects offer useful components, not a finished LAST SURVIVOR foundation. The project should be assembled from verified modular systems and coherent art assets rather than adopting a visually similar demo wholesale. The engine remains unselected.
