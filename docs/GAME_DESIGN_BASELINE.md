# LAST SURVIVOR — Product and Experience Baseline

Status: **working baseline; open to revision**  
Research/design record: 2026-12-16

This document records the project's established direction and separates confirmed goals from decisions that still need evidence or owner review. It is not a claim that the game has been implemented.

## 1. Product identity

- Working title: **LAST SURVIVOR**.
- Genre direction: anime-styled 3D survival arena / battle-royale experience.
- Visual identity: clearly anime-inspired characters, not realistic human character art.
- Platform priority: Android, with an installable APK as a required delivery format.
- Development constraint: the owner currently works from an Android phone and browser-based services; avoid assuming a desktop computer or paid build service.
- Engine: **not selected**. The repository name is historical and does not authorize a Unity decision.

## 2. Experience pillars

1. **Distinct anime identity** — memorable character silhouettes, expressive faces, coherent outfits, readable animations, and a consistent art direction.
2. **A world worth exploring** — a large fantasy setting composed of visually distinct regions. Region names, themes, lore, and exact map layout remain to be designed.
3. **Character identity** — each playable character should have a clear background, personality, visual signature, and a distinct set of fictional abilities. The roster and abilities are not finalized.
4. **Offline-first solo experience** — the core single-player experience should remain playable without an internet connection.
5. **Optional local play** — playing with nearby friends over a shared Wi-Fi hotspot is a desired feature, not a proven capability. It must be validated separately before it is promised.
6. **Mobile-aware presentation** — preserve the anime visual quality while designing around memory, storage, thermal limits, battery use, and stable frame delivery on Android.

## 3. High-level player journey

The following is a neutral flow to guide later UX design; details remain open:

1. Launch the game and load local profile/save data.
2. Enter the main hub.
3. Review character information and available progression.
4. Select a solo experience or, if later validated, a local session.
5. Choose an available region or arena.
6. Play the match/session with clear objectives and readable feedback.
7. View the result and progression summary.
8. Return to the hub; local progress is saved.

No exact player count, match duration, map dimensions, or network protocol is fixed by this document.

## 4. Content structure to design

- **Characters:** identity sheet, visual references, backstory, personality, animation needs, ability descriptions, accessibility/readability notes.
- **Regions:** visual theme, landmarks, navigation landmarks, environmental storytelling, performance budget, and loading boundaries.
- **Game modes:** solo/offline mode first; local multiplayer remains a separate validation track.
- **Progression:** transparent unlocks and cosmetic/skill progression rules; no pay-to-win assumptions.
- **Interface:** title screen, hub, character profile, settings, accessibility, session setup, in-session HUD, pause, results, save status.
- **Audio:** original identity, ambience per region, interface feedback, and accessibility controls.
- **Accessibility:** adjustable controls, readable UI, subtitles where dialogue exists, and scalable text.

## 5. Technical principles independent of engine

- Keep gameplay rules, content definitions, save data, and UI specifications documented separately from engine-specific implementation.
- Prefer reusable, well-licensed assets and modular content; do not copy files into the repository without verified redistribution rights.
- Build the offline save/load path as a first-class requirement.
- Treat local networking as optional until a two-device proof confirms discovery, joining, synchronization, disconnection handling, and recovery.
- Use measurable Android budgets for memory, package size, loading, frame stability, and thermal behavior.
- Keep the project reproducible: versioned source, documented dependencies, automated checks, and recoverable backups.

## 6. Open decisions — deliberately not guessed

- Final title and logo system.
- Story premise, world history, and region names.
- Character roster and final anime art direction.
- Match rules, win conditions, session length, and map scale.
- Exact player count and whether local multiplayer is feasible.
- Progression and reward balance.
- Minimum supported Android device profile.
- Engine and production workspace.
- Release packaging, signing, and distribution plan.

## 7. Definition of design readiness

The project is ready to move from design into implementation only when:

- The core experience and match loop are written clearly.
- A first world/region layout and character roster are approved.
- Interface flows and save behavior are specified.
- Android target-device requirements and performance budgets are recorded.
- Engine candidates have been compared using the evidence framework.
- The offline plan is technically credible, and the local-play feature has either passed a small proof or been explicitly deferred.
- Every external asset has a recorded source and verified license.

**Current stage: design and technical validation.** No gameplay implementation, engine selection, multiplayer capacity, or APK release is claimed by this document.
