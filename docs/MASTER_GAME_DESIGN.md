# LAST SURVIVOR — Master Game Design

**Project type:** Original anime-styled 3D battle-royale survival game  
**Working title:** LAST SURVIVOR  
**Design status:** Active master direction  
**Production rule:** One continuously developed game project. Internal tests and checkpoints are quality gates, not separate game releases.

## 1. Product vision

Create a substantial, replayable anime battle-royale game with its own identity. The player enters a large connected arena inspired by multiple distinct fantasy/anime worlds, chooses a character with a recognizable identity and abilities, gathers equipment, survives encounters, and competes to be the last survivor.

The game must grow as one coherent product. Do not redefine each engineering milestone as a separate game or shrink the vision merely to produce an early APK.

## 2. Core pillars

1. **Anime-first visual identity:** unmistakably stylized anime characters, expressive silhouettes, readable ability effects, and a cohesive art direction. Do not use realistic human models as the target character style.
2. **Battle-royale loop:** deploy, explore, loot, encounter opponents, manage the danger zone, survive, and win.
3. **Character identity:** each playable character has a name, backstory, role, signature ability, progression hooks, and a coherent visual design.
4. **World variety:** one connected large arena with distinct regions/biomes drawing on different original fantasy-world themes. Avoid copying protected anime characters or settings.
5. **Offline-first play:** a complete solo match against AI opponents must be playable without an internet connection.
6. **Local multiplayer ambition:** investigate and implement same-local-network/hotspot play as a separate networking capability, without making it a prerequisite for solo development.
7. **Mobile-aware production:** scalable quality, efficient assets, touch-first controls, responsive UI, and measurable Android performance.

## 3. Primary gameplay loop

- Enter the lobby and choose a character/loadout.
- Start a solo offline match or a supported local session.
- Deploy into the arena.
- Search buildings, landmarks, and supply locations for equipment and resources.
- Engage, evade, use character abilities, and manage health/armor.
- Move as the safe zone changes.
- Survive until the match resolves and review rewards/statistics.
- Save progression locally and return to the next match.

## 4. Game systems

- Third-person movement, camera, touch controls, traversal, and interaction.
- Combat framework: weapons, aiming, firing, reload, damage, armor, healing, and hit feedback.
- Character roster, abilities, cooldowns, animation states, and unlock/progression data.
- AI opponents: navigation, perception, looting, combat decisions, retreat, and zone awareness.
- Arena streaming/visibility, landmarks, loot tables, safe-zone logic, and match orchestration.
- Lobby, match flow, HUD, inventory, map, results, settings, accessibility, and localization.
- Offline persistence, save migration, recovery, and deterministic test fixtures.
- Local-network session discovery, host/join flow, replication, reconnect policy, and authority validation.

## 5. World direction

The arena is a connected multi-region world, not a set of unrelated menus. Each region needs a distinct silhouette, palette, traversal profile, landmark language, loot identity, and combat rhythm. Verdant Reach may be retained as one region, but its current non-combat exploration-only prototype is not the product definition and must be adapted to support the battle-royale loop.

## 6. Production and technology policy

- Keep the game source in the existing repository and preserve traceable changes.
- Use the current Godot 4.8 Compatibility Android pipeline as the proven baseline while remaining open to other tools or engines when measured evidence justifies a change.
- Use engine-neutral asset formats where practical (glTF/FBX/PNG/WAV/OGG), and verify license, provenance, size, rig, animation compatibility, and mobile performance before integration.
- Use generated art for original character/world direction; convert selected approved designs into production-ready assets through a documented pipeline.
- Prefer reusable systems and data-driven content over duplicated scene logic.
- Do not add real-money monetization, ads, analytics, or account dependencies to the offline core. Any later optional monetization must be transparent, compliant, and isolated from core play.

## 7. Quality gates

Automated CI and internal builds are continuous verification tools, not separate product releases. Test project import, scene startup, controls, combat, AI, match completion, save/reload, performance budgets, and Android export as each system is integrated. Validate on actual target hardware before making performance claims.

## 8. Current repository alignment work

The existing Godot project proves a reproducible Android debug export and contains an early exploration slice, menus, character profiles, quests, and offline saves. The next design/engineering task is to align that foundation with the intended anime battle-royale product: retain reusable foundation systems, identify exploratory-only code, and introduce the arena/combat/AI/match loop without throwing away useful work.

This document is the master product direction. More detailed systems documents may extend it but must not silently contradict it.
