# LAST SURVIVOR character asset pipeline

## Runtime import contract

The character visual loader checks these paths in order:

1. `res://assets/characters/<character_id>/character.glb`
2. `res://assets/characters/shared/character.glb`
3. The built-in procedural anime fallback.

Use one GLB per playable character when the art is ready. Keep the root as a Node3D, use a humanoid skeleton, apply transforms, and include an AnimationPlayer with clips whose names contain `idle`, `walk`, and optionally `run`. The runtime selects the closest matching clip from the parent CharacterBody3D horizontal speed. If a clip is missing, it falls back to the first available animation. Keep scale close to 1 unit = 1 metre and orient the character forward along -Z.

Recommended folder layout:

```
assets/characters/
  aerin/character.glb
  rowan/character.glb
  sora/character.glb
  nami/character.glb
  shared/character.glb
```

Do not commit source archives, duplicate FBX exports, or unused textures. Prefer optimized GLB with embedded/compressed textures and mobile-friendly materials. Keep a per-asset record of source URL, creator, exact license, download date, modifications, triangle count, texture sizes, skeleton/animation details, and attribution requirements.

## Candidate anime source pack — not yet imported

- Broadside2037, [50 Free 3D Anime Characters](https://broadside2037.itch.io/free-3d-anime-characters): creator profile states the packs are CC0 1.0/public domain, free for commercial use, no credit required, and supplies rigged VRM/GLB/FBX.
- [Cyberpunk anime pack](https://broadside2037.itch.io/free-vrchat-avatars-cyberpunk): 16 rigged characters, GLB archive listed at 80 MB, 67-bone humanoid skeleton, 17 blendshape expressions, CC0 1.0. The page says the GLB has been tested in Blender; Godot import still requires project-side validation. No animations are included.

The above are candidate sources only. No downloaded third-party model is included in this repository yet. Before shipping, record the exact chosen character file and validate its Godot import, skeleton mapping, facial blend shapes, draw calls, texture memory, and Android frame time. Do not assume VRM blend-shape conventions are automatically mapped by Godot.

## Animation source

[Adobe Mixamo](https://www.mixamo.com/) provides rigged characters and motion-captured animations for games. Use only assets downloaded under Adobe's current terms, preserve any required attribution/terms, and retarget motions to the chosen humanoid skeleton. Avoid redistributing third-party asset archives from unofficial mirrors.
