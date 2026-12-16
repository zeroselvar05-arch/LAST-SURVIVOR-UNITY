# Verdant Reach — Landmark Route and Level Flow

Status: design proposal for the first production slice; not final canon.  
Date: 2026-12-16

## 1. Design goal

Make the first region easy to understand without making it feel small. Players should be able to orient themselves through a few memorable landmarks, choose between multiple routes, and discover optional details without getting lost.

Exact world dimensions, player count, session length, and final rules remain undecided.

## 2. Region overview

Verdant Reach is organized into three connected navigation bands:

1. **Outer Wilds** — open entry spaces, natural paths, and first orientation.
2. **Middle Ruins** — connected stone routes, sheltered spaces, and optional discoveries.
3. **Central Landmark Zone** — the Great Root and the strongest visual anchor.

The layout should be loop-based rather than a single corridor. At least two reasonable route choices should connect major bands where terrain allows.

## 3. Landmark roles

### A. Riverglass Crossing
- First strong horizontal landmark.
- Offers more than one safe crossing route.
- Uses water sound and turquoise highlights to help orientation.
- Teaches the player to read terrain and choose a path.

### B. Canopy Observatory
- A vertical landmark visible above the canopy.
- Provides a broad view of surrounding routes.
- Acts as a navigation confirmation point.
- Should be reachable through more than one approach.

### C. The Forgotten Shrine
- A quieter optional story location.
- Introduces the Shattered Atlas through environmental storytelling.
- Rewards observation rather than requiring a long text explanation.
- Uses repeated symbols that can appear later in other regions.

### D. Mistfall Basin
- A low-lying area with fog and water ambience.
- Demonstrates how environmental conditions can change visibility without hiding essential navigation cues.
- Includes clear exits and visible route markers.

### E. The Great Root
- Main visual anchor and central landmark.
- Visible from several parts of the region.
- Hosts the proposed final interaction or session objective.
- Must remain visually distinctive even at reduced graphics settings.

## 4. Proposed route graph

This is a connectivity proposal, not a scale map:

- Outer entry points connect to Riverglass Crossing and at least one alternative forest path.
- Riverglass Crossing connects to the middle ruins.
- Middle ruins connect to the Canopy Observatory and Forgotten Shrine.
- Mistfall Basin connects back to the middle ruins through a separate route.
- Multiple middle routes lead toward the Great Root.

Avoid dead ends that look like main paths. Use lighting, framing, ground materials, and landmark visibility to communicate route priority.

## 5. First-visit flow

1. **Arrival:** show a brief, skippable orientation cue and make the Great Root visible.
2. **First choice:** let the player choose between a river approach and a forest path.
3. **Discovery:** introduce one optional point of interest without interrupting movement.
4. **Vertical reveal:** reveal the Canopy Observatory as a navigation reference.
5. **Story beat:** let the Forgotten Shrine communicate a small piece of Atlas history through its environment.
6. **Environmental shift:** introduce gentle atmospheric change while keeping routes readable.
7. **Convergence:** guide players toward the Great Root through more than one route.
8. **Completion:** show a concise results screen and locally save eligible progress.

The sequence may be adapted for replay so that the first-visit guidance does not become intrusive.

## 6. Navigation language

- Primary route: broad, readable ground treatment and clear sightline.
- Secondary route: narrower but still visibly intentional path.
- Optional discovery: distinctive framing, sound, or environmental motif.
- Landmark: unique silhouette visible above nearby foliage or ruins.
- Temporary environmental condition: changes atmosphere, not the basic readability of safe traversal.

Do not rely only on floating markers. The environment itself should teach navigation.

## 7. Blockout requirements

Before detailed environment art:
- Build the three navigation bands with simple geometry.
- Place all five landmarks as silhouette proxies.
- Verify that major landmarks can be seen from intended orientation points.
- Check that each major route has readable entrances and exits.
- Confirm that the camera does not hide route choices.
- Check touch-control movement through narrow and broad spaces.
- Keep collision and traversal surfaces simple and predictable.

## 8. Mobile performance and accessibility

- Use foliage clusters and occlusion to control scene complexity.
- Avoid placing dense vegetation across every route.
- Preserve landmark silhouettes at lower quality settings.
- Keep fog effects adjustable and never use them to conceal essential navigation.
- Ensure route cues remain distinguishable without color perception.
- Provide camera and interface settings that support different screen sizes.

## 9. Validation plan — deferred device testing

Automated and desktop-side checks may cover file integrity, scene references, resource imports, and route connectivity where supported. Actual Android performance and touch feel must be checked on a representative device before release. The project can defer frequent phone testing, but cannot responsibly skip final device validation.

A later consolidated Android validation pass should check:
- Stable launch and return-to-menu behavior.
- Touch input in every navigation band.
- Landmark readability at normal gameplay camera distance.
- Frame pacing and memory use across quality settings.
- Save persistence after closing and reopening.
- Recovery behavior after an interrupted save.

## 10. Open decisions

- Exact dimensions and traversal distances.
- Number and placement of entry points.
- Whether the first release includes local multiplayer.
- Final session objective and rules.
- Final visual assets and lighting setup.
- Target Android performance tiers.

## Recommendation

Treat the route graph and landmark roles as the first-region design baseline. Keep dimensions and timing open until movement speed, camera behavior, and Android performance are measured in a representative build.
