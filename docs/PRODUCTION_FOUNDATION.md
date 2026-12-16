# LAST SURVIVOR — Production Foundation

Status: planning baseline, not a completed game.
Working branch: development/production-foundation
Baseline: existing Unity project on main (Unity 2022.3.20f1 per ProjectSettings/ProjectVersion.txt).

## Product target

Build an Android-first anime-styled battle royale experience with:
- A complete offline solo mode that works without internet.
- Local multiplayer over the same Wi-Fi network or phone hotspot (LAN), with no cloud server required for a local match.
- A mobile-friendly third-person action camera, touch controls, readable combat feedback, and scalable graphics settings.
- A distinctive world made of four connected themed regions, introduced in a staged and performance-conscious way.
- Character progression, skills, equipment, loot, AI opponents, environmental encounters, and replayable matches.

## Important scope decision

Do not attempt a giant seamless open world as the first deliverable. Build one polished, compact battlefield first, then expand it into four connected regions. This reduces memory use, loading risk, and Android performance problems while preserving the long-term world vision.

## World and character direction

The long-term creative brief references Solo Leveling, Black Clover, Demon Slayer, and Ragna Crimson. Those are third-party intellectual properties. For a publicly distributable release, use licensed characters/assets or replace them with original characters, names, silhouettes, lore, and skill effects. The production pipeline should therefore support data-driven character definitions and swappable visual assets rather than hard-wiring copyrighted characters into gameplay code.

Initial original archetypes:
1. Shadow sovereign — summonable allied shades, stealth and dark-energy control.
2. Anti-magic swordsman — close-range sword techniques and ability disruption.
3. Breathing-style swordsman — precise mobility, elemental visual language, and combo timing.
4. Silver dragon hunter — heavy counterattacks, aerial pursuit, and anti-monster combat.

## Core match loop

1. Choose a character and loadout.
2. Enter a battlefield with AI opponents in solo mode, or join a LAN host.
3. Explore, collect equipment, and complete optional encounters.
4. Fight while the safe combat zone gradually contracts.
5. Become the last survivor or last surviving team.
6. Receive progression rewards and return to the lobby.

## Technical direction

- Keep the existing Unity project and its history intact.
- Use a separate development branch for all new work.
- Target Android first; use URP and mobile-scalable rendering.
- Prefer modular, data-driven systems: character definitions, abilities, weapons, loot tables, match rules, and map regions.
- Build the offline game loop before networking.
- Evaluate an open-source LAN networking solution (Mirror is a candidate) only after the offline architecture is stable. Do not introduce an online-service dependency for hotspot play.
- Use AI navigation and combat behaviours sized for mobile CPU budgets.
- Use object pooling, baked lighting where practical, LODs, occlusion, compressed textures, and additive region loading.
- Keep art assets replaceable and track their source/licensing.

## Delivery milestones

### M0 — Repository and project integrity
- Audit all scenes, prefabs, scripts, packages, input settings, and Android settings.
- Identify missing Unity project files and broken references.
- Preserve the current baseline; do not delete legacy files until references are understood.
- Confirm the project opens and compiles in the selected Unity editor.

### M1 — Playable offline vertical slice
- Main menu and settings.
- One test arena with a clear boundary.
- Player movement, camera, touch controls, health, damage, and basic combat.
- One playable original character with one active skill and one passive.
- Loot pickup, inventory/loadout, and a small set of weapons.
- AI opponents with navigation, perception, combat, and elimination.
- Match start, shrinking zone, win/loss, results, and restart.
- Android build and on-device performance verification.

### M2 — Content and systems
- Add the remaining original character archetypes.
- Add weapon variety, equipment, drops, progression, and encounter events.
- Expand the arena into four connected regions with controlled streaming.
- Add audio, animation, VFX, UI polish, and accessibility settings.

### M3 — Local hotspot multiplayer
- LAN host discovery or direct local connection.
- Host-authoritative match state and basic anti-desync safeguards.
- Player synchronization, combat replication, reconnect/error handling.
- Test across multiple Android devices on Wi-Fi and hotspot, including host departure and network interruption.

### M4 — Release candidate
- Android performance and memory profiling on low-, mid-, and high-tier devices.
- Device compatibility, save-data, permissions, offline-start, and regression tests.
- Build reproducibility, versioning, release notes, and installable APK/AAB artifacts.
- Publish source and build instructions in GitHub; attach a verified APK only after a successful build.

## Definition of done

A milestone is complete only when its acceptance checks pass and evidence is recorded. A repository upload alone is not proof that the game builds. A successful Android build is not proof that it runs correctly on a device. The final handoff must include the tested build, source revision, installation instructions, known limitations, and a clear test report.

## Current verified limitations

- The existing repository is a Unity starter foundation, not a finished battle royale.
- The checked project version is Unity 2022.3.20f1.
- The existing scripts are basic prototypes and require a full gameplay architecture.
- No successful Android build has yet been verified.
- This branch contains the production plan only; gameplay implementation and build validation are still outstanding.
