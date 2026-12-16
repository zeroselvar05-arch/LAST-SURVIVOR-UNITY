# LAST SURVIVOR — Active Production Brief

Status: ACTIVE WORKING DESIGN (2026-12-16)
Branch: `production/last-survivor-active-build`
Source baseline: `feature/overlord-game-library-automation`
This brief authorizes design and implementation work. It does not claim the full game or an APK already exists.

## Product promise
A distinctive, mobile-first, 3D anime multiverse survival game. Players select original anime heroes, enter a connected world of contrasting fantasy regions, explore, collect equipment, use character abilities, and compete to become the last survivor. The first release must have a complete offline solo loop. Nearby hotspot multiplayer is a major target, but it is shipped only after real-device validation.

## Creative direction
- Original anime fantasy, never realistic-human military presentation.
- Strong silhouettes, expressive faces, readable costumes and clear ability language.
- Spectacle comes from memorable locations, traversal, environmental events and character animation—not visual clutter.
- No copying protected anime characters, names, logos, maps, music, UI or recognizable signature designs. All heroes and regions are original.
- Visual identity: luminous atlas motifs, fractured gateways, region emblems, deep indigo night-sky framing, and bright region-specific accents. Treat this as a working art direction, not final logo approval.

## World premise — The Shattered Atlas
An ancient Atlas once connected five distant realms. A mysterious fracture scattered its paths and caused the realms to overlap. The player enters the Atlas trials to restore the routes and uncover who fractured the world. Story is delivered through short character moments, landmarks, discoveries and match events; it must never obstruct the playable loop.

### Five macro-regions
1. Verdant Reach — layered forest, turquoise rivers, ancient roots and overgrown observatories.
2. Azure Expanse — coastal cliffs, pale stone, sea bridges and a crystal beacon.
3. Emberglass Basin — red rock, volcanic glass, warm luminous flora and broad arena sightlines.
4. Skybound Ruins — suspended architecture, floating platforms and cloud routes.
5. Frostveil Hollow — blue-white woodland, frozen cascades and aurora-lit ruins.

The long-term world map connects these regions through the Atlas. The first playable production slice uses a compact, art-directed portion of Verdant Reach; do not attempt the entire world before the core loop is fun and performant.

## Founding hero concepts
These are original working concepts; names and abilities may evolve after visual and gameplay tests.
- Aerin, Wind Pathfinder: agile traversal and short controlled air-current movement.
- Rowan, Grove Warden: creates temporary natural cover or traversal paths at marked locations.
- Sora, Echo Seeker: reveals nearby points of interest and hidden routes.
- Nami, Tide Weaver: creates temporary water-step platforms in designated areas.

In the survival mode, abilities must be fair, counter-readable, cooldown-limited and useful without making any character mandatory. Keep utility and combat balance data-driven.

## Core game modes
- Offline Expedition: fully playable without login or network; teaches movement, exploration, equipment, character abilities and survival rules.
- Offline Survival Trial: local AI opponents, equipment collection, shrinking play area, match results and persistent local progression.
- Hotspot Party: optional nearby host/join mode over the same Wi-Fi hotspot. This is a target, not a shipping claim, until a two-device proof passes discovery, join, synchronization, disconnect and recovery tests.
- Ranked/online competitive play is not part of the first deliverable and must not block offline completion.

## First vertical slice — Verdant Reach: Survival Trial
A complete, small, polished slice rather than a giant empty map:
1. Title screen and local profile.
2. Hero selection with at least two fully distinguishable playable hero kits.
3. One compact Verdant Reach arena with a readable central landmark, three sub-areas, alternate routes and safe traversal.
4. Third-person touch movement, camera control, jump/traversal and contextual interaction.
5. A small equipment loop: find, collect, equip/use, and show inventory feedback.
6. Character ability with clear activation, active state, cooldown and counterplay.
7. AI opponents with navigation, perception, decision states and match participation.
8. Survival boundary/event that changes the playable space and communicates danger clearly.
9. Match start, active state, elimination/result, victory/defeat summary and restart.
10. Versioned offline save for settings, unlocked heroes/cosmetics and progression.
11. Android touch HUD, safe-area handling, scalable quality and pause/settings.
12. Automated checks for content data, save migration, match state and reward idempotency.

Acceptance: a new player can launch offline, start a match, move, collect an item, use a hero ability, complete a match against AI, see a result, restart and retain valid progression after closing/reopening.

## Gameplay feel and controls
- Third-person camera by default; evaluate optional aim mode only if it improves mobile clarity.
- Left-side virtual movement, right-side camera look, contextual action buttons, ability button and clear interaction prompts.
- Support configurable sensitivity, inversion, button layout/size and reduced effects.
- Controls must remain usable on narrow Android screens and respect system safe areas.

## Engine and production strategy
No engine is permanently selected by the repository name or by an earlier prototype. Compare candidates against the actual game slice:
- Android export and reproducible APK pipeline from the user's phone/browser workflow.
- 3D anime rendering, character rigs, animation and camera.
- Offline packaging, save system and AI/navigation.
- LAN/hotspot networking feasibility.
- Asset import and mobile profiling.
- Licensing, maintenance, cost and migration risk.

Run practical proof projects and keep the content/data/contracts engine-neutral. Existing Unity scripts, Godot prototypes and web prototypes are evidence/resources—not mandates. Select the implementation path per verified capability; a hybrid toolchain is acceptable if boundaries remain maintainable.

## Production stages
A. Design lock: core loop, hero sheets, arena blockout, UI flow, performance targets.
B. Technical proofs: Android build, animated character, touch controls, offline save, AI, two-device LAN.
C. Vertical slice: integrate and test the complete Verdant Reach Survival Trial.
D. Content expansion: add regions, heroes, quests, equipment and modes using proven pipelines.
E. Polish and release: performance, accessibility, audio, device compatibility, signing, APK and release notes.

## Quality and trust gates
- Never mark a feature complete without a reproducible test or visible artifact.
- Never overwrite the user's main branch; work on this production branch and use reviewable commits.
- Keep original source projects and prototypes intact.
- Verify every external asset's exact license and attribution before copying or shipping.
- No fake online mode: bots/local play must be labelled honestly.
- No fake APK claim: report build status, artifact link, install test and device test separately.
- If a blocker appears, compare alternative routes and record why the selected workaround is safer.
