# Implementation Readiness Gate — LAST SURVIVOR

Status: implementation has begun; Godot 4.8 provisionally selected after a verified Android debug APK build.  
Date: 2026-12-16

## 1. Why implementation is not started yet

The project has a design baseline, a first-region proposal, an engine-neutral architecture, Android input/save requirements, local-play feasibility notes, art direction, route flow, and player UX/progression specifications.

However, a production implementation still needs a verified path from this phone-accessible workflow to a reproducible Android build. Selecting an engine based only on familiarity or a repository name would create avoidable risk.

## 2. Required decisions before gameplay implementation

### A. Engine and renderer
- Compare Android editor usability, 3D feature support, import pipeline, performance controls, and export reliability.
- Confirm the selected renderer is supported by the target Android device range.
- Confirm the project can be maintained without requiring a desktop-only workflow for every change.

### B. Build and export
- Demonstrate a repeatable Android APK build path.
- Record required SDK/JDK/tool versions and whether they can be accessed without a paid service.
- Confirm signing and package configuration.
- Keep build instructions reproducible and documented.

### C. Project foundation
- Establish folder structure, naming rules, scene/resource conventions, and version-control rules.
- Add a minimal boot flow and error handling.
- Add a small automated validation workflow.
- Define asset import and license notice handling.

### D. Representative vertical slice
The first implementation slice should prove:
- App launch and return to title.
- One representative anime-style character model.
- Basic movement, camera, and touch controls.
- One small traversable Verdant Reach blockout.
- One landmark interaction and Atlas discovery.
- Offline save and reload.
- Performance settings and diagnostics.

This is a technical proof of the production pipeline, not a separate final game or a substitute for the planned full experience.

## 3. Engine evaluation scorecard

Score candidates against evidence, not assumptions:

| Criterion | Weight | Evidence required |
|---|---:|---|
| Android build reliability | 25% | Reproducible APK export and install path |
| Phone-based development usability | 20% | Realistic editing workflow on Android |
| 3D performance controls | 15% | Renderer options, profiling, LOD/visibility |
| Input and UI support | 10% | Touch input, aspect ratios, accessibility |
| Offline persistence | 10% | Reliable local storage and migration support |
| LAN capability | 5% | Documented APIs plus later hotspot test |
| Asset pipeline | 10% | Model, animation, texture import and licensing |
| Maintenance and cost | 5% | Open tooling, version stability, no required paid tier |

A candidate cannot pass based on documentation alone if the critical APK path has not been demonstrated.

## 4. Risk register

| Risk | Impact | Mitigation |
|---|---|---|
| Android editor is uncomfortable on touch | High | Evaluate actual workflow before committing |
| Export requires unavailable desktop tools | High | Prove build route early |
| Starter project has incompatible engine version | Medium | Pin versions and inspect project metadata |
| Mobile 3D performance is insufficient | High | Small representative scene and quality tiers |
| Asset licenses are misunderstood | High | Keep exact source and license record |
| Hotspot networking is unreliable | Medium | Keep offline solo independent |
| Scope grows before first region is proven | High | Finish one coherent region slice first |

## 5. Suggested implementation sequence after the gate

1. Select engine and pin version.
2. Create project foundation and reproducible Android export.
3. Import one representative character and environment sample.
4. Implement boot, title, hub, and settings.
5. Implement touch movement, camera, and interaction.
6. Build Verdant Reach blockout and landmark route flow.
7. Implement Atlas discovery and local save.
8. Add first-pass UI and accessibility settings.
9. Profile and optimize on Android.
10. Expand region content and only then revisit optional local multiplayer.

## 6. Release quality gates

- Clean install and first launch.
- Offline operation after installation.
- Stable save/reload and recovery.
- Touch usability across supported aspect ratios.
- Performance on the declared minimum device profile.
- License notices for all third-party content.
- No unresolved critical crashes or data-loss issues.
- Final APK generated from a documented, repeatable build.

## 7. Current status

- Design documents: established; engine-neutral content remains the source of truth.
- Resource library: cataloged; starter projects remain references, not integrated production bases.
- Engine: Godot 4.8 provisionally selected, Compatibility renderer.
- Android build path: proven for a minimal feasibility project through GitHub Actions.
- Production gameplay: Verdant Reach has a traversable blockout, five linked exploration quests, two NPCs, Atlas discovery, local save, four characters and traversal/discovery abilities, plus title, character-selection, settings, and pause screens.
- Automated coverage: title, gameplay, character-selection, and settings scene smoke tests pass; first-quest/reward/character/settings/save regression test passes.
- APK: production vertical-slice debug APK with menus/settings built successfully; it is not a release build and has not been device-validated.
- Device validation: intentionally deferred until a representative game slice is ready.
- Local hotspot multiplayer: still unverified and remains behind the offline solo experience.

## Recommendation

The next engineering task is a focused comparison and proof of Android build workflows. Once one path passes the critical checks, implementation can begin without locking the project into an unsuitable toolchain.
