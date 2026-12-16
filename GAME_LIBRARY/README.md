# OVERLORD Game Library

A reusable, engine-neutral library for LAST SURVIVOR and future OVERLORD game projects.

This is a curated index and integration workspace, not a dump of copied assets. Actual third-party files should only be added after their source, exact license, attribution requirements, file size, and compatibility have been checked.

## Library areas

- `engines/` — engine evaluations, export notes, and approved integrations.
- `templates/` — starter projects and reusable project structures.
- `characters/` — character models, rigs, animation sets, and documentation.
- `environments/` — terrain, buildings, props, vegetation, and world kits.
- `animations/` — locomotion, interactions, expressive and cinematic animation.
- `gameplay-systems/` — inventory, navigation, character state, save/load, progression, and networking.
- `audio/` — sound effects, ambience, voice, and music.
- `vfx/` — particles, shaders, and environmental visual effects.
- `ui/` — menus, HUD elements, icons, and interaction patterns.
- `tools/` — importers, converters, validators, and development utilities.

## How to add a resource

1. Find the official source or original creator page.
2. Verify the exact license and whether modification, redistribution, and commercial use are permitted.
3. Check maintenance, version, platform, engine compatibility, and known limitations.
4. Add a record to `catalog.json` using `ASSET_INTAKE_TEMPLATE.md`.
5. Keep required attribution and license notices with the resource.
6. Add binary files only when redistribution is explicitly permitted. Otherwise store the source link and integration notes, not a copied download.

## Engine neutrality

No engine is approved by this library. Existing engine-specific files in the parent repository are treated as candidate material only. Every catalog record must declare compatibility honestly; use `engine_agnostic` only when that is verified.

## Automated checks

GitHub Actions validates the resource catalog and the engine-neutral game content on pushes, pull requests, and a weekly schedule. It creates a downloadable JSON library index artifact for inspection. These checks do not download third-party assets, make engine decisions, compile the game, or build the game APK.

See `catalog.json`, `RESOURCE_SHORTLIST.md`, `STARTER_PROJECT_EVALUATION.md`, `ENGINE_DECISION_FRAMEWORK.md`, `ENGINE_CANDIDATE_EVIDENCE_GODOT.md`, `ANDROID_BUILD_WORKSPACE_RESEARCH.md`, `ASSET_INTAKE_TEMPLATE.md`, and `LICENSE_POLICY.md`.

## Production game project\n\n- `../game/README.md` describes the current Godot production project and its build instructions.\n- `../docs/PRODUCTION_ENGINE_DECISION.md` records the provisional Godot 4.8 decision and verified Android build path.\n- `../docs/VERDANT_REACH_IMPLEMENTATION_STATUS.md` records implemented systems, the latest verified APK, and remaining vertical-slice gates.\n\n## Engine-neutral game content\n\nThe `../GAME_CONTENT/` folder contains structured region, character, NPC, quest, route, and reward data. The first pack is `../GAME_CONTENT/verdant_reach.json`. It is proposed content, not a playable level; see `../GAME_CONTENT/README.md` and run `python tools/validate_game_content.py` to validate its references.\n\n## Project design records

- `../docs/GAME_DESIGN_BASELINE.md` records the established product direction, player journey, design-readiness gates, and open decisions.
- `../docs/CORE_EXPERIENCE_AND_WORLD_DESIGN_PROPOSALS.md` records story, world, and experience proposals without treating them as final canon.
- `../docs/RECOMMENDED_FIRST_PRODUCTION_SLICE.md` proposes a practical first region and session loop, clearly marked as a recommendation.
- `../docs/VISUAL_IDENTITY_AND_CHARACTER_ART_DIRECTION.md` defines the proposed anime visual language, character motifs, mobile readability, and asset acceptance criteria.
- `../docs/VERDANT_REACH_LEVEL_FLOW.md` defines landmark roles, route connectivity, first-visit flow, and blockout checks for the first region.
- `../docs/PLAYER_EXPERIENCE_AND_UI_FLOW.md` defines the proposed screen flow, HUD, accessibility, and offline-first behavior.
- `../docs/PROGRESSION_ATLAS_AND_SAVE_SPEC.md` defines the Atlas discovery loop, progression layers, and local save/recovery requirements.
- `../docs/IMPLEMENTATION_READINESS_GATE.md` records the evidence required before choosing an engine and starting production implementation.
- `../docs/ENGINE_NEUTRAL_SYSTEM_ARCHITECTURE.md` proposes modular system boundaries without choosing an engine.
- `../docs/ANDROID_CONTROLS_AND_OFFLINE_SAVE_SPEC.md` defines touch-input, accessibility, and offline-save requirements.
- `../docs/LOCAL_PLAY_FEASIBILITY.md` records what is documented about LAN play and what remains unverified on Android hotspots.
- `ENGINE_DECISION_FRAMEWORK.md` defines the evidence-based engine comparison process. No engine is selected.
- `ENGINE_CANDIDATE_EVIDENCE_GODOT.md` records current official documentation for Godot as a candidate only, including Android-editor limitations.
