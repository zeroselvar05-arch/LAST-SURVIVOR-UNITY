# Recommended First Production Slice — LAST SURVIVOR

Design proposal: 2026-12-16  
Status: recommended direction for planning; not yet owner-approved canon and not gameplay implementation.

## 1. Recommended direction

**Recommended story foundation: The Shattered Atlas.**

A once-connected fantasy world has broken into distinct regions. A recurring trial brings characters from those regions together while they seek to restore the paths between them.

Why this is the strongest starting direction:
- It naturally supports a world made of separate, visually distinct regions.
- It gives the project a clear reason to expand the map over time.
- It supports character origins and regional identities without requiring a large story campaign before the core game exists.
- It fits modular environment production and offline region loading.

Keep the title LAST SURVIVOR as the working title.

## 2. Recommended first region: Verdant Reach

Begin with Verdant Reach, a forest-and-ruins region with clear natural landmarks. It is a practical first choice because the current resource shortlist already includes stylized nature assets that can support early blockout. Those assets are placeholders, not the final art style.

### Region identity

- Mood: mysterious, adventurous, bright in open areas and atmospheric near ancient ruins.
- Main palette: layered greens, warm stone, soft turquoise accents, and restrained luminous details.
- Shape language: broad tree canopies, curved roots, stepped stonework, and clear vertical landmarks.
- Audio identity: wind through leaves, distant water, soft wildlife ambience, and subtle ancient-world tones.

### Landmark set

1. **The Great Root** — a huge tree structure visible from several parts of the region; primary orientation landmark.
2. **Riverglass Crossing** — a shallow river corridor with multiple crossing options.
3. **Canopy Observatory** — a raised structure that helps players understand the region layout.
4. **The Forgotten Shrine** — a quiet story location containing fragments of the Atlas history.
5. **Mistfall Basin** — a low-lying area with distinctive fog and water ambience.

### Spatial structure

Use three broad navigation bands rather than fixing exact map dimensions:

- **Outer wilds:** open natural spaces and several entry routes.
- **Middle ruins:** connected landmarks, sheltered paths, and multiple route choices.
- **Central landmark zone:** the strongest visual focal point and the most recognizable location.

Each band should connect through more than one route so players are not forced into a single narrow path. Final distances and traversal time must be set only after a representative movement speed and Android performance profile are known.

## 3. Recommended first-session structure

This is a proposed loop, not a locked ruleset:

1. Select a character and review their ability summary.
2. Enter Verdant Reach and orient using visible landmarks.
3. Explore, collect local Atlas fragments, and choose routes through the region.
4. Respond to changing environmental conditions that gradually focus the session toward a smaller play area.
5. Reach the final landmark and complete the session objective.
6. View results and apply locally earned progression.

The exact objective, session length, number of participants, and victory rules remain open. The loop is deliberately described without committing to unverified multiplayer capacity.

## 4. Initial character-role concepts

Start with a small cast whose abilities create different movement and exploration choices. These are role concepts, not finished character designs.

| Role concept | Ability direction | Gameplay identity |
|---|---|---|
| Wind Pathfinder | Short, controlled air-assisted traversal | Reaches alternate routes and crosses gaps |
| Grove Warden | Temporary protective field for environmental challenges | Helps hold position and navigate difficult spaces |
| Echo Seeker | Briefly reveals nearby landmarks or hidden route cues | Improves navigation and discovery |
| Tide Weaver | Creates a temporary water or current path interaction | Opens a situational route through parts of the region |

Every ability needs a clear visual cue, readable duration, understandable limitation, and mobile-friendly feedback. Avoid effects that obscure the character or the environment.

## 5. First-region production order

1. Graybox the three navigation bands and five landmarks using primitive shapes.
2. Validate route readability and camera visibility before detailed art.
3. Replace blockout shapes with a small curated set of stylized environment assets.
4. Add one representative character rig and locomotion animation set.
5. Add touch controls and a simple region HUD specification.
6. Add local save behavior for settings and progression.
7. Optimize textures, meshes, visibility and lighting for the selected Android target profile.

Do not build the entire world before one region has a coherent visual and technical standard.

## 6. What this proposal intentionally does not decide

- Exact map dimensions or world scale.
- Exact session duration or participant count.
- Final character names, faces, outfits, and backstories.
- Final ability balance or detailed rules.
- Whether local hotspot play will be in the first release.
- Engine, renderer, and production workspace.
- Release date or APK size.

## 7. Recommendation

Use **The Shattered Atlas + Verdant Reach** as the working planning direction for the first region. It gives the team a coherent world identity and a manageable content target while leaving room for later regions and story expansion.

This is a recommendation, not a silent change to the project's canon. The earlier alternatives remain recorded in CORE_EXPERIENCE_AND_WORLD_DESIGN_PROPOSALS.md.
