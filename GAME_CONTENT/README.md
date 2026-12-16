# LAST SURVIVOR — Engine-Neutral Game Content

This folder contains structured game content that can be consumed by a future engine integration. It is separate from engine-specific scenes, prefabs, scripts, and imported assets.

## Current content pack

- `verdant_reach.json` — proposed first-region content: world-story direction, navigation bands, five landmarks, route graph, four character concepts with utility abilities, two NPCs, a five-quest progression chain, and unlock rewards.

## Content principles

- Offline-first: all content needed for the solo region should ship locally.
- Exploration-first: this slice focuses on traversal, observation, environmental puzzles, and discovery.
- Character abilities are utility and traversal tools in this content pack.
- Rewards are transparent and cosmetic/story/progression oriented.
- IDs are stable machine-readable keys; display names can be localized later.
- Keep `content_status` as `proposed` until story, names, and mechanics are reviewed.
- Do not put binary assets in this folder. Record their source and license in `GAME_LIBRARY/catalog.json` first.

## Validation

Run:

```bash
python tools/validate_game_content.py
```

The validator checks unique identifiers, route and NPC landmark references, quest prerequisites, quest-step IDs, and reward references.

## Integration boundary

This pack is engine-neutral and does not prove that the region is playable. A future importer must map the data into the chosen engine's resource format and connect it to authored scenes, character rigs, UI, save data, and interaction systems. No engine is selected by this content pack.
