# Resource shortlist — LAST SURVIVOR

Research date: 2026-12-16. This is a curated research list, not a claim that assets or projects have been integrated or tested in-game. Engine selection remains open.

## A. Art and environment foundations

### 1. Quaternius — Universal Base Characters
- Source: https://quaternius.com/packs/universalbasecharacters.html
- Pack page states: six game-ready base models, humanoid rig, retargeting support, FBX and glTF, CC0.
- Potential use: prototype character rig and animation pipeline.
- Limitation: stylized base characters, not finished anime heroes. Faces, proportions, hair, outfits, materials and animation quality need review and likely custom work.
- Download scope: confirm the exact free files on the pack page.
- Catalog ID: `quaternius-universal-base-characters`

### 2. Quaternius — Modular Character Outfits: Fantasy
- Source: https://quaternius.com/packs/modularcharacteroutfitsfantasy.html
- Pack page states: 12 outfits made from 62 modular parts, three texture variations per outfit, humanoid rig, compatible with Universal Base Characters, CC0.
- Potential use: outfit prototyping and modular customization.
- Limitation: not final LAST SURVIVOR costume designs; confirm the free subset.
- Catalog ID: `quaternius-modular-character-outfits-fantasy`

### 3. Quaternius — Stylized Nature MegaKit
- Source: https://quaternius.com/packs/stylizednaturemegakit
- Pack page states: 116 stylized nature models, FBX/OBJ/glTF, CC0.
- Potential use: environment blockout and stylized biome prototyping.
- Limitation: visual consistency and Android performance need assessment; this is not a finished world.
- Catalog ID: `quaternius-stylized-nature-megakit`

### 4. Poly Haven — CC0 Library
- Source: https://polyhaven.com/
- Official license: https://polyhaven.com/en/license
- Official license page states all library assets are CC0.
- Potential use: carefully selected materials, HDRIs and environment models.
- Limitation: not a unified anime art pack; select only assets that fit the visual direction and mobile budgets.
- Catalog ID: `polyhaven-cc0-library`

## B. Reusable starter-project candidates

### 5. Kenney — Starter Kit 3D Platformer
- Repository: https://github.com/EthannYakabuski/3dplatformerStarterKit
- Verified repository contents: README lists a 3D character controller, camera controls, double jump, collectibles, moving platforms, gamepad support and audio.
- License evidence: repository includes a LICENSE.md with MIT code terms; README identifies included sprites, models and sound effects as CC0.
- Version caution: README describes Godot 4.3, while project.godot metadata identifies Godot 4.5 and Forward Plus. Resolve this discrepancy before import.
- Potential use: reference or selectively reuse generic movement, camera, scene structure, pickups and audio patterns.
- Limitations: it is a platformer starter, not a survival game; no mobile touch controls or Android APK export proof was found. It has not been imported or performance-tested on Android.
- Catalog ID: `kenney-3d-platformer-starter-kit`
- Status: **candidate only**.

### 6. Hayward Morihara — Simplest Third-Person Controller Example
- Repository: https://github.com/HaywardMorihara/simplest-third-person-controller-example
- Verified repository contents: README describes a minimal 3D third-person camera/controller learning example.
- License evidence: repository LICENSE file contains CC0 1.0.
- Potential use: study a small camera and movement implementation.
- Limitations: README says the simplest branch is not ready to serve as a game base and the separate template branch is still in development. Exact engine compatibility, touch controls and Android export remain unverified.
- Catalog ID: `hayward-simplest-third-person-controller`
- Status: **candidate/reference only**.

## C. Acquisition and integration rules

1. Keep the library as a link-and-metadata catalog until a resource passes review.
2. Download only from the original creator or repository.
3. Preserve exact license text, attribution and notices.
4. Verify all bundled asset licenses separately from code licenses.
5. Inspect topology, texture sizes, rig structure, file formats, dependencies and Android memory cost.
6. Import candidates into a disposable test project before any production adoption.
7. Do not copy binaries into this repository unless redistribution rights are clear and the project needs them.
8. Do not choose an engine merely because a starter project exists for it.

## D. Current assessment

The strongest immediate reuse opportunity is **not a complete game template**. It is a collection of small, replaceable foundations: character movement/camera reference, environment assets, character rigs, audio, menus and save-data patterns. None of the reviewed starter projects is ready to become LAST SURVIVOR unchanged.

The next validation should check whether the Kenney starter imports cleanly in a current Godot version, whether a mobile renderer can run its scene, and whether touch controls can be added without relying on a desktop editor. No engine is selected by this shortlist.

## Evidence links

- Quaternius Universal Base Characters: https://quaternius.com/packs/universalbasecharacters.html
- Quaternius Modular Character Outfits: https://quaternius.com/packs/modularcharacteroutfitsfantasy.html
- Quaternius Stylized Nature MegaKit: https://quaternius.com/packs/stylizednaturemegakit
- Poly Haven license: https://polyhaven.com/en/license
- Kenney starter README and license: https://github.com/EthannYakabuski/3dplatformerStarterKit
- Hayward controller README and license: https://github.com/HaywardMorihara/simplest-third-person-controller-example
