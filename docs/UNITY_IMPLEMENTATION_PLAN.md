# LAST SURVIVOR — Unity implementation plan

## Product target
Android-first, offline-capable, third-person 3D anime fantasy adventure. The opening hub is the Nexus, connecting four distinct realms. Preserve the intended art direction: anime-stylized characters and environments, not primitive placeholders presented as finished content.

## Delivery principles
- Build on Unity, as selected by the project owner.
- Preserve the existing `main` branch and archived ZIP.
- Develop on `production/unity-foundation`.
- Prefer complete, reusable, licence-verified assets and existing Unity packages over writing bespoke replacements for common systems.
- Keep the initial game loop playable offline; treat local-network multiplayer as a later milestone after the single-player foundation is stable.
- Every milestone needs a reproducible validation record. A source commit is not proof of a successful Unity build.

## Milestones

### 0 — Repository recovery and build feasibility
- Inspect the archived Unity ZIP and compare it with tracked files.
- Confirm Unity Editor version, render pipeline, Android module availability, and project settings.
- Establish a reproducible build route. The current chat has no Unity Editor connection and the repository has no CI workflow; do not claim compilation or APK export until verified.
- Keep current Unity 2022.3.20f1 baseline until a real Editor compatibility/build pass justifies upgrading.

### 1 — Playable vertical slice: Nexus
- Boot/menu scene and gameplay scene.
- Anime-style player character placeholder that is a proper rigged model, not a capsule presented as a character.
- Third-person camera and responsive mobile movement.
- A compact, visually coherent Nexus environment with terrain, paths, landmarks, lighting, atmosphere, and collisions.
- One NPC interaction, one short quest, and local save/load.
- Pause, settings, and safe-area-aware mobile HUD.

### 2 — Core gameplay
- Non-graphic fantasy encounters and readable gameplay feedback.
- Character abilities, cooldowns, progression, and balanced challenge.
- Collectibles, inventory, equipment progression, and quest journal.
- Enemy behaviours and encounter variety.

### 3 — Four realms
- Shadow Realm, Magic Realm, Slayer Realm, Dragon Realm, each with distinct environment palette, landmarks, NPCs, quests, and traversal identity.
- Nexus transitions and story progression.
- Reusable environment kits and performance budgets for Android.

### 4 — Multiplayer and release
- Evaluate local Wi-Fi/hotspot multiplayer only after offline gameplay is stable.
- Device profiling, memory/thermal checks, accessibility, save migration, and release signing.
- Final Android build and device testing.

## Immediate next action
Recover and inspect the ZIP archive before deciding whether to reuse or replace the old tutorial-style scripts. The archive is preserved; its contents have not yet been verified.
