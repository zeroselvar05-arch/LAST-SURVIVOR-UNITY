# LAST SURVIVOR — Core Experience and World Design Proposals

Research/design record: 2026-12-16  
Status: **proposal set, not owner-approved canon**.

This document advances the design without silently deciding the story, map size, player count, match duration, or final rules. The goal is to make the next design review concrete while keeping the project engine-neutral.

## 1. Experience statement

LAST SURVIVOR is envisioned as a mobile-first, anime-styled 3D survival competition set in a connected fantasy world. Players choose a distinct character, enter a region, explore and adapt to changing conditions, use that character's fictional abilities, and try to be the final active competitor or complete the selected mode's objective.

The presentation should feel like an anime adventure rather than a realistic military simulation. Character expression, readable movement, dramatic environmental events, and memorable locations carry the identity.

## 2. Proposed player loop

1. **Prepare:** choose a character, review their profile and ability summary, and select an available mode.
2. **Enter:** load the selected region from local game data for offline play.
3. **Explore:** move through readable landmarks, discover routes, and respond to environmental conditions.
4. **Adapt:** use character abilities and region interactions thoughtfully; keep feedback clear and non-graphic.
5. **Compete:** navigate the session's challenge and changing play space. Exact rules remain open.
6. **Conclude:** show placement or objective result, earned progress, and a clear route back to the hub.
7. **Save:** write progression locally and recover safely after an interrupted session.

## 3. Three world-story directions

These are alternatives for later selection, not established lore.

### A. The Shattered Atlas
A once-connected world has separated into drifting regions. Characters from different cultures enter a recurring trial to restore the paths between them.

- Strength: naturally supports distinct biomes and varied architecture.
- Visual signature: floating land fragments, luminous map lines, ancient gateways.
- Narrative question: who created the trial, and why are the regions disconnected?

### B. The Celestial Tournament
A series of fantastical realms host a prestigious competition watched by mysterious celestial keepers.

- Strength: clear reason for varied arenas and a repeatable session structure.
- Visual signature: ceremonial hubs, sky bridges, themed arenas, large spectacle landmarks.
- Narrative question: what is the true purpose of the tournament?

### C. The Lost Frontier
A remote world contains forgotten settlements and unstable natural phenomena. Explorers compete to prove themselves while uncovering the world's history.

- Strength: supports exploration, environmental storytelling, and discovery.
- Visual signature: overgrown ruins, unusual ecosystems, abandoned observatories.
- Narrative question: what happened to the civilization that came before?

## 4. Proposed region set

Use these as art-direction placeholders. Names and exact layouts are not final.

| Placeholder region | Visual identity | Navigation landmark | Environmental character |
|---|---|---|---|
| Verdant Reach | layered forests, bright foliage, ancient stone | enormous rooted arch | winding paths and open clearings |
| Azure Expanse | coastal cliffs, turquoise water, pale stone | lighthouse-like crystal tower | bridges, terraces, sea views |
| Emberglass Basin | warm red rock, dark glassy formations, glowing flora | split monolith | broad sightlines and sheltered passages |
| Skybound Ruins | suspended architecture, clouds, pale gold accents | central floating citadel | vertical routes and connected platforms |
| Frostveil Hollow | blue-white forests, frozen cascades, soft aurora | luminous frozen gate | narrow passages and sheltered courtyards |

Each region should have a distinct color identity, silhouette language, landmark rhythm, and audio ambience. The first production region should be selected based on asset availability and mobile performance, not only visual ambition.

## 5. Character design system

Every character receives a consistent design sheet:

- Name and short identity statement.
- Origin region and a concise backstory.
- Personality traits and expressive animation notes.
- Strong silhouette readable at mobile screen size.
- Main, secondary, and accent colors.
- Outfit materials and signature visual motif.
- Fictional ability concept, its visual cue, duration/feedback language, and accessibility considerations.
- Idle, movement, turn, jump, landing, and result-pose animation needs.
- Portrait, profile-card, selection-screen, and in-session presentation requirements.

### Roster planning proposal

Begin with a small, visually diverse founding cast rather than designing dozens of unfinished characters. A useful first set would cover contrasting silhouettes and visual themes. The exact count, names, origins, and abilities remain open until the world direction is chosen.

Avoid abilities that rely on unreadable visual clutter. Every effect needs a clear start cue, active state, end cue, and counter-readable visual language.

## 6. Art direction

- **Character rendering:** stylized anime proportions, expressive faces, intentional hair and outfit shapes, clean material separation.
- **Environment rendering:** stylized forms and controlled detail density; prioritize strong silhouettes and memorable landmarks.
- **Lighting:** coherent region-specific color temperature; avoid excessive bloom that obscures navigation.
- **Effects:** concise, readable, and performance-aware; effects must not hide important movement or interface information.
- **Animation:** responsive anticipation and recovery, clear locomotion states, expressive but economical motion.
- **Camera:** maintain character readability and predictable orientation on touch screens.
- **UI:** original graphic language inspired by maps, emblems, region symbols, and character identity; do not imitate another game's interface.
- **Mobile optimization:** use texture budgets, level-of-detail strategy, culling, baked lighting where appropriate, and limited simultaneous effects.

## 7. Offline-first content and save design

- The core solo experience must not require login, remote matchmaking, or a live server.
- Character definitions, region metadata, UI text, and required solo content should be available locally after installation.
- Save data should include local profile, unlocked content, settings, and session progression.
- Use versioned save data and a safe write strategy so updates can migrate old saves without silently losing progress.
- Optional online features, if ever added, must not block the offline core.

## 8. Local play — separate feasibility track

Nearby play over a shared Wi-Fi hotspot remains a desired feature, not a confirmed commitment.

Before it is included in a release plan, a dedicated technical proof must establish:
- Two devices can discover or connect to a host on the same local network.
- Joining and leaving are handled cleanly.
- Session state remains sufficiently synchronized.
- A temporary connection loss has a defined recovery behavior.
- The feature works without an external internet service.
- Device performance remains acceptable.

Do not design the entire game around local networking until that proof exists. Keep the offline solo mode independently complete.

## 9. Scope and production gates

### Gate 1 — Design lock
Choose one story direction, define the first region, outline the initial character cast, and write the session rules.

### Gate 2 — Technical feasibility
Select a development workspace only after the Android/browser research is compared with practical evidence. Confirm a neutral 3D scene, animation import, local save, offline launch, and Android package output.

### Gate 3 — Content foundation
Create reusable character, region, UI, and save-data specifications. Validate asset licenses before acquisition.

### Gate 4 — Production implementation
Only after the above gates, implement the approved systems in the selected engine. Keep offline solo as the baseline; treat local play as separately gated.

## 10. Decisions still open

- Which story direction is canon?
- What is the final world name and how are its regions connected?
- Which region is the first playable destination?
- What are the exact session rules and objective?
- How does character progression work?
- What is the initial character roster?
- What Android device profile defines the minimum target?
- Which engine/workspace passes the feasibility gate?
- Is local play technically feasible within the project constraints?

**Current status:** design proposals have been expanded. No gameplay code, engine selection, playable build, or APK is claimed.
