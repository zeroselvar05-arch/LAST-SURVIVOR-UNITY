# Initial resource shortlist — LAST SURVIVOR

Research date: 2026-12-16. This is a first-pass shortlist, not an engine decision and not a claim that these resources have been integrated or tested in-game.

## Priority A — useful reusable foundations

### 1. Quaternius — Universal Base Characters
- Source: https://quaternius.com/packs/universalbasecharacters.html
- Pack page states: 6 game-ready base models, humanoid rig, retargeting support, FBX and glTF, CC0.
- Potential use: prototype character rig and animation pipeline.
- Important limitation: these are stylized base characters, not finished anime heroes. Art direction, proportions, faces, hair, outfits, materials and animation quality will need review and likely custom work.
- Download scope: the page says a portion is free; confirm the exact included files before acquisition.
- Catalog ID: `quaternius-universal-base-characters`

### 2. Quaternius — Modular Character Outfits: Fantasy
- Source: https://quaternius.com/packs/modularcharacteroutfitsfantasy.html
- Pack page states: 12 outfits made from 62 modular parts, three texture variations per outfit, humanoid rig, compatible with Universal Base Characters, CC0.
- Potential use: fast outfit prototyping and modular customization.
- Important limitation: fantasy starter clothing is not the final LAST SURVIVOR costume design.
- Download scope: confirm the free subset on the pack page.
- Catalog ID: `quaternius-modular-character-outfits-fantasy`

### 3. Quaternius — Stylized Nature MegaKit
- Source: https://quaternius.com/packs/stylizednaturemegakit
- Pack page states: 116 stylized nature models including trees, plants, flowers, rocks and grass; FBX, OBJ and glTF; CC0.
- Potential use: rapid environment blockout and stylized biome prototyping.
- Important limitation: visual consistency with the final anime world and mobile performance must be assessed. Do not treat a large asset pack as a finished world.
- Download scope: the page says a portion is free; confirm exact files.
- Catalog ID: `quaternius-stylized-nature-megakit`

### 4. Poly Haven — CC0 Library
- Source: https://polyhaven.com/
- Official license: https://polyhaven.com/en/license
- Official license page states all library assets are CC0 and may be used commercially and redistributed.
- Potential use: selected PBR materials, HDRIs, and environment models where their look fits.
- Important limitation: this is not a unified anime art pack. Choose only matching assets and suitable mobile resolutions.
- Catalog ID: `polyhaven-cc0-library`

## Acquisition and integration rules

1. Keep the library as a link-and-metadata catalog. Do not mirror third-party asset binaries into this repository unless the license explicitly permits that distribution and the project intentionally needs it.
2. Download only from the creator's official page.
3. Save the exact license text or a dated license record alongside any acquired asset.
4. Keep source attribution and notices where required.
5. Inspect topology, texture sizes, rig structure, file formats, dependencies, and Android memory cost before integration.
6. Test a small representative sample in a disposable branch before adopting a pack broadly.
7. Do not select a game engine based on the asset packs. The engine decision remains open.

## Art-direction warning

The current shortlist offers useful stylized building blocks, not finished anime-quality hero characters or a complete coherent world. LAST SURVIVOR still needs its own character designs, signature silhouettes, palette, lore, region identities, UI language, animation direction, and visual polish.

## Evidence

- Universal Base Characters: official pack page identifies CC0, six models, humanoid rig, and FBX/glTF formats.
- Modular Character Outfits: official pack page identifies CC0, modular parts, humanoid rig and compatibility with the base characters.
- Stylized Nature MegaKit: official pack page identifies CC0 and the nature model count.
- Poly Haven: official license page states the library is CC0, including commercial use and redistribution.
- Quaternius license overview: https://quaternius.com/license — individual pack pages still govern; newer packs may use QAL, so always check the exact pack page.
