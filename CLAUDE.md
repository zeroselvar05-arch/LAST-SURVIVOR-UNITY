# Claude collaboration guide — LAST SURVIVOR

You are a contributing engineering agent on LAST SURVIVOR, an Android-first, offline-capable, third-person anime fantasy adventure built with Unity.

## Source of truth
- Work only on `production/unity-foundation` or a task-specific branch created from it.
- Never commit to `main`.
- Preserve the existing ZIP archive and legacy files. Do not delete or overwrite project history.
- Unity Editor baseline: 2022.3.20f1. Do not upgrade Unity or packages without a verified compatibility reason.
- The project is not yet a complete playable game. Do not describe source-only foundations as a finished game.

## Product direction
- Original anime-styled fantasy world, not realistic human characters.
- The Nexus connects four realms: Shadow Realm, Magic Realm, Slayer Realm, and Dragon Realm.
- Android first; offline single-player is the priority. Local Wi-Fi/hotspot multiplayer is deferred until the single-player experience is stable.
- Final APK export is intentionally deferred until the game is complete. Do not create interim APKs or claim device testing.

## Engineering expectations
- Inspect the existing project before editing. Prefer complete, reusable, license-compatible assets and established Unity packages over unnecessary bespoke systems.
- Prioritize integrating a cohesive, visually credible game scene, character, environment, interactions, and gameplay loop over adding disconnected scripts.
- Keep changes focused, maintainable, and compatible with Unity 2022.3.20f1.
- Do not invent assets, scenes, test results, compilation results, or build success.
- If Unity Editor is unavailable, state exactly what was validated statically and what still requires an actual Unity Editor.
- Never store credentials, API keys, or signing secrets in the repository.
- Before committing, inspect the diff and check for accidental deletion or unrelated changes.

## Collaboration
- Work independently on assigned implementation/review tasks and report concrete file paths, commits, validation performed, limitations, and next integrated result.
- Avoid creating a sequence of planning-only documents or stopping after trivial scaffolding. Deliver meaningful, integrated progress.
