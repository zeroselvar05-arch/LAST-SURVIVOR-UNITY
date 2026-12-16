# Visual Identity and Character Art Direction — LAST SURVIVOR

Status: production direction proposal; not final canon. Engine-neutral.  
Date: 2026-12-16

## 1. Visual north star

Create a polished, stylized 3D anime fantasy world. Characters must read as designed anime characters rather than realistic humans. Environments may carry rich detail, but silhouettes, navigation cues, and interactive objects must remain readable on a phone screen.

The target feeling is adventurous, mysterious, expressive, and welcoming—not grim realism.

## 2. Character design principles

- Strong, recognizable silhouette at small screen sizes.
- Stylized anime proportions with expressive faces and clear eye direction.
- Distinct hair shapes, outfit layers, and accessory motifs; avoid visual noise.
- Each character has one dominant visual motif connected to their origin and role.
- Outfit materials should be visually distinct but economical: cloth, leather-like fabric, matte metal accents, wood, and luminous fantasy materials.
- Avoid tiny high-frequency details that disappear on mobile displays.
- Character identity must remain readable in menus, gameplay camera distance, and compact profile cards.

### Proposed first cast

These are placeholder identities for design development, not locked story canon.

| Working name | Role concept | Visual motif | Personality direction |
|---|---|---|---|
| Aerin | Wind Pathfinder | Flowing ribbons, feather-like shapes, pale sky accents | Curious, quick-thinking, observant |
| Rowan | Grove Warden | Leaf forms, layered natural fabrics, warm green accents | Patient, dependable, protective |
| Sora | Echo Seeker | Concentric patterns, small crystal details, cool violet accents | Quiet, analytical, perceptive |
| Nami | Tide Weaver | Wave curves, flowing hems, turquoise accents | Calm, adaptable, inventive |

Do not use these names in shipped content until approved. Backstories should connect each character to a different region and to the Shattered Atlas, while leaving room for later reveals.

## 3. Color system

Use a restrained shared world palette, then assign each region and character a controlled accent.

- Deep forest green: environmental structure and natural depth.
- Fresh leaf green: readable foliage and friendly highlights.
- Warm stone: ruins, paths, and ancient architecture.
- River turquoise: water, route cues, and selected interaction highlights.
- Soft gold: important discoveries and rare story emphasis.
- Ink navy: interface text, outlines, and dark surfaces.

Do not rely on color alone to communicate state. Pair color with shape, icon, motion, or text.

## 4. Materials and lighting

- Prefer broad, clean material response over photorealistic surface noise.
- Use hand-painted or stylized gradients where they improve form readability.
- Keep character faces and key silhouettes legible under shade.
- Use baked or otherwise economical lighting where practical for Android.
- Reserve emissive details for meaningful landmarks and interactions.
- Avoid full-screen effects, excessive transparency, and dense particle layers.

## 5. Environment art language

Verdant Reach should combine:
- Broad canopy shapes and layered foliage.
- Curved roots and readable natural arches.
- Stepped stone ruins with repeated geometric motifs.
- Water surfaces with restrained highlights.
- A few strong vertical landmarks visible across the region.

Use repeated architectural motifs to imply a shared ancient civilization, while each landmark receives a unique silhouette.

## 6. Visual effects rules

- Every ability effect needs a clear start, active, and end state.
- Keep the character visible while an effect is active.
- Prefer compact effects close to the point of interaction.
- Use consistent shape language for each character motif.
- Provide non-color cues and reduced-effects options.
- Avoid effects that obscure route edges, landmarks, or interface text.

## 7. Interface art direction

The interface should feel like a modern fantasy field atlas:
- Map-inspired panels and restrained ornamental borders.
- Large touch targets with clear labels.
- High contrast for essential information.
- Simple icons with consistent line weight.
- Short labels and progressive disclosure rather than dense paragraphs.
- HUD elements kept near screen edges while protecting the central play view.
- Menus should remain usable in both portrait-oriented device navigation and landscape gameplay; final orientation policy remains to be decided.

## 8. Mobile readability and performance constraints

- Establish a minimum readable silhouette at typical phone viewing distance.
- Limit simultaneous high-cost transparent effects.
- Use level-of-detail and visibility rules for distant scenery.
- Keep foliage density and shadow complexity adjustable by device tier.
- Use texture sizes appropriate to the target profile.
- Test interface scaling across narrow and wide phone aspect ratios.
- Accessibility settings should include text scale, interface contrast, camera sensitivity, and reduced visual effects.

## 9. Asset acceptance checklist

Before an asset enters the production library, record:
1. Original creator and official source.
2. Exact license and redistribution conditions.
3. Model/texture/animation formats and technical requirements.
4. Polygon and texture budget where known.
5. Rig compatibility and animation retargeting needs.
6. Mobile performance risks.
7. Required attribution and bundled license notice.
8. Whether the asset is reference-only, approved, or integrated.

## 10. Decisions intentionally left open

- Final character names and canon biographies.
- Final region and character color values.
- Camera framing and target device profiles.
- UI orientation policy.
- Final renderer and engine.
- Exact technical budgets, to be set after target-device profiling.

## Recommendation

Use this document as the shared art-direction baseline while developing character sheets and environment blockouts. Do not commission or integrate a large asset set until one representative character and one small environment sample prove that the style is coherent and economical on Android.
