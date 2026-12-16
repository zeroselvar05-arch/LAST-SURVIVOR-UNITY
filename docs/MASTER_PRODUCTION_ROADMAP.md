# LAST SURVIVOR — Master Production Plan

**Plan version:** 1.0  
**Date:** 2026-12-16  
**Implementation branch:** `feature/overlord-game-library-automation`  
**Current engine:** Godot 4.8 stable, Compatibility renderer (provisional production choice)  
**Target:** Android APK; offline solo play is the baseline.

This roadmap is the execution source of truth. Each phase is planned before implementation. Work advances only when its exit checks pass. A green APK export alone does not mean a phase is complete.

## Product principles

1. Deliver a coherent exploration adventure, not disconnected technical demos.
2. Offline solo play and local save must work independently of networking.
3. Reuse open-source assets and code only after checking exact license, attribution, source, compatibility, and mobile performance.
4. Keep world/quest data structured and engine-independent where practical.
5. Build and test remotely through reproducible CI; reserve device validation for consolidated checkpoints.
6. Never claim visual, gameplay, performance, multiplayer, or release readiness based only on headless tests.
7. Keep all implementation on the feature branch until a separately reviewed integration decision.

## Phase 0 — Baseline, architecture, and project governance

**Goal:** establish a reliable baseline and avoid uncontrolled scope or branch risk.

**Plan**
- Confirm project entry points, autoloads, scene ownership, data files, test scripts, and Android export settings.
- Identify duplicate/prototype projects and distinguish them from production game files.
- Record engine and renderer assumptions, CI tool versions, save schema, and branch/PR boundaries.
- Define the acceptance checklist and keep design decisions traceable.

**Implementation**
- Maintain this roadmap and the implementation status document.
- Keep the structured region content as the source for quest IDs, landmarks, rewards, and character abilities.
- Preserve the feature branch and open PR; do not merge or retarget without explicit approval.

**Exit checks**
- Production project imports cleanly.
- All key scenes launch headlessly.
- CI import, scene, progression, and content validation tests pass. APK export is deliberately disabled until the entire game reaches final completion.
- No unresolved critical parse errors.

## Phase 1 — Core gameplay foundation

**Goal:** make the player, world, interactions, and save loop dependable.

**Plan**
- Audit player controller, camera, touch controls, interaction range, pause flow, and character ability manager.
- Define consistent interactable/discovery interfaces and feedback signals.
- Review save/load, schema migration, reset behavior, and corrupted-save handling.
- Ensure pause and scene transitions do not leave inputs or timers in invalid states.

**Implementation**
- Fix defects discovered by regression tests before adding more content.
- Add focused tests for movement-independent gameplay logic, interaction gating, save migration, and reset.
- Keep controls configurable and effects-reduction setting respected.

**Exit checks**
- Title → gameplay → pause → title works.
- Character and settings selections persist as specified.
- Save/reload preserves quest steps, completed quests, rewards, discoveries, and selected character.
- No duplicate reward or quest completion on repeated interaction.

## Phase 2 — Verdant Reach: complete playable region

**Goal:** turn the five-landmark blockout into a coherent first region with five meaningful quest experiences.

**2A. Riverglass Crossing**
- Tutorial conversation and route-reading.
- Inspect and activate first waymark.
- Validate first quest, rewards, Atlas entry, and onboarding prompts.

**2B. Canopy Observatory**
- Physical three-beacon sequence: Leaf → Tide → Sky.
- Invalid sequence resets with clear feedback.
- Correct sequence records route and completes quest.
- Add accessibility/readability cues without relying only on color.

**2C. Forgotten Shrine**
- Physical symbol seals: Moon → River → Leaf.
- Keeper Elin clue, prerequisite checks, reset feedback, and Atlas story-fragment reward.
- Ensure clue and actual puzzle order always agree.

**2D. Mistfall Basin**
- Design a route-navigation puzzle using visible environmental lights and safe stepping areas.
- Add clear start, intermediate checkpoints, and a final beacon interaction.
- Keep the challenge readable in reduced-effects mode and on small screens.
- Test wrong route, recovery, and successful completion.

**2E. The Great Root**
- Build a multi-stage region finale using the fragments/route records earned from the other landmarks.
- Provide clear progress feedback and a satisfying region-completion moment.
- Unlock the region completion Atlas entry and final reward.
- Test prerequisite gating and replay/idempotency.

**2F. Region integration**
- Connect the landmark routes into one navigable layout.
- Add NPC placement, signposting, quest journal/Atlas access, and discovery feedback.
- Confirm that optional shrine content and basin route integrate correctly with the Great Root prerequisites.

**Exit checks**
- All five quests complete in the intended dependency order.
- Every landmark is discoverable and correctly represented in Atlas.
- No soft locks; players can recover from failed puzzle attempts.
- Full region progression survives save/reload.
- Automated integration tests pass.

## Phase 3 — Visual production and licensed asset integration

**Goal:** replace prototype primitives with a consistent anime-inspired 3D art direction.

**Plan**
- Audit candidate Quaternius and Poly Haven assets by exact source file, license, attribution, format, polycount, texture sizes, rig, and Android suitability.
- Select one representative playable character, one NPC, and a compact environment kit before bulk import.
- Define art scale, material conventions, skeleton/animation naming, LOD policy, texture compression, and asset folder structure.
- Keep placeholder assets until replacements are imported and verified.

**Implementation**
- Integrate one complete character model with idle, walk/run, jump, landing, and interaction animations.
- Integrate environment meshes, foliage, rocks, water treatment, landmark props, and readable collision.
- Add consistent lighting, sky, fog, color palette, and restrained visual effects.
- Add source/license/attribution records for every external asset.

**Exit checks**
- Imported assets load in Godot 4.8 without missing dependencies.
- Rig and animation retargeting work in the actual player scene.
- No license or attribution ambiguity.
- Scene remains within defined mobile memory and draw-call budgets (budgets to be set from device profiling).

## Phase 4 — UX, audio, and accessibility polish

**Goal:** make the game understandable and comfortable to play.

**Plan**
- Audit title, character selection, settings, pause, HUD, quest prompts, dialogue, Atlas, and map flows.
- Define consistent typography, iconography, safe-area behavior, touch target sizes, and text scaling.
- Plan ambient audio, interaction sounds, puzzle feedback, and music using original or properly licensed material.

**Implementation**
- Complete quest journal and Atlas screens.
- Add contextual interaction prompts, objective updates, and clear puzzle-state feedback.
- Add audio settings and accessible visual feedback.
- Verify reduced effects and audio settings apply consistently.

**Exit checks**
- Every core action is discoverable without external instructions.
- UI remains usable across target aspect ratios and touch layouts.
- Audio can be adjusted/disabled.
- No important puzzle information depends on color alone.

## Phase 5 — Android performance and device validation

**Goal:** prove the experience works on real Android hardware.

**Plan**
- Define minimum supported Android profile after identifying actual test devices.
- Profile startup, frame pacing, memory, scene transitions, thermal behavior, and save reliability.
- Check touch controls, screen cutouts, pause/resume, app backgrounding, and offline mode.

**Implementation**
- Set quality tiers, visibility ranges, LODs, texture budgets, and effect budgets based on measurements.
- Fix crashes, stalls, input issues, and save regressions.
- Run clean install, upgrade install, and offline restart tests.

**Exit checks**
- No critical crash or data-loss issue in the test matrix.
- Stable controls and readable UI on representative devices.
- Performance targets documented and met on declared minimum device.
- Debug build artifact and test report archived.

## Phase 6 — Additional regions and world content

**Goal:** expand beyond Verdant Reach without weakening the core loop.

**Plan**
- Define the world map, region themes, narrative progression, character-specific traversal opportunities, and cross-region unlock structure.
- Create a reusable region template for landmarks, NPCs, quests, puzzles, rewards, and Atlas records.
- Estimate content scope and asset needs before production.

**Implementation**
- Build one region at a time using the validated region template.
- Reuse stable systems, not copy-pasted bespoke scripts.
- Add narrative fragments and character stories through structured data.

**Exit checks**
- Each new region has a complete route graph, quest dependency map, landmark list, reward table, and save integration.
- New content does not break existing region saves or progression.
- Each region passes its own CI and integration checks.

## Phase 7 — Optional local multiplayer feasibility

**Goal:** assess hotspot/LAN play without putting offline solo mode at risk.

**Plan**
- Research Godot Android networking constraints and local discovery options.
- Define a minimal cooperative exploration scenario and authority model.
- Decide which state is synchronized: player transforms, interactions, puzzle state, and session state.
- Identify disconnect/reconnect and host-leave behavior.

**Implementation**
- Build a separate small LAN proof of concept before integrating networking into the main game.
- Test on two physical Android devices and a hotspot.
- Keep solo progression and local save independent of network availability.

**Exit checks**
- Stable two-device session on the target Android versions.
- Reconnect and host-loss behavior defined.
- No regression to offline mode.
- Only then decide whether to integrate multiplayer into the main game.

## Phase 8 — Release engineering

**Goal:** produce a safe, reproducible, installable release APK.

**Plan**
- Set application ID, versioning, icons, permissions, export settings, privacy disclosures, and release signing process.
- Store signing credentials only in secure CI secrets; never commit keys or passwords.
- Define backup/recovery and release artifact retention.

**Implementation**
- Create signed release APK/AAB as appropriate.
- Run clean-install, update, offline, save migration, and final smoke tests.
- Generate release notes, license notices, and build provenance.

**Exit checks**
- Release artifact is signed with the intended release identity.
- No debug key in production.
- All critical tests pass.
- Artifact, checksum, version, and release notes are recorded.

## Execution protocol for every task

Before touching code:
1. State the objective and why it is next.
2. Inspect the actual files and dependencies.
3. List intended file changes and acceptance tests.
4. Check for contradictions with structured game content and existing architecture.

After implementation:
1. Run the narrow test first.
2. Run the complete CI suite. Do not export any APK during development; APK creation is reserved for the final completed-game release gate in Phase 8.
3. Inspect logs for warnings/errors; passing automated checks does not by itself establish final-game readiness.
4. Update status and roadmap checkboxes only with verified outcomes.
5. If a test fails, stop adding features, diagnose the failure, fix it, and rerun.

## Current verified baseline (2026-12-16)

- Godot 4.8 Compatibility production project exists under `game/`.
- Android debug APK export succeeded in workflow run [49754673921](https://github.com/zeroselvar05-arch/LAST-SURVIVOR-UNITY/actions/runs/49754673921).
- In that same run, production import and scene smoke tests passed, but the quest progression regression test failed at the Forgotten Shrine symbol-order assertion. Therefore the run is **not green** and the new shrine puzzle is **not yet verified**.
- The run used the PR merge ref; APK export success does not validate the failed progression test.
- Current production game still uses placeholder geometry and character visuals.
- No real Android device validation has been completed.
- Hotspot multiplayer is unproven and intentionally deferred.

## Current next action

Fix the shrine puzzle test to match the authored clue order (Moon → River → Leaf), verify the Keeper Elin prerequisite and quest progression, then rerun the full workflow. Do not proceed to new puzzle content until the regression suite is green.


## APK export hold (user requirement)

- **No APK may be exported during development**, including debug, preview, or test APKs.
- The Android APK export job has been removed from the development workflow.
- Automated validation may continue without producing installable packages.
- APK export is permitted only after all game content, visual production, UX/audio/accessibility, Android device validation, and release-engineering exit checks are complete and the game is ready for handoff.
- Do not re-enable or manually invoke APK export before that final completion gate.
