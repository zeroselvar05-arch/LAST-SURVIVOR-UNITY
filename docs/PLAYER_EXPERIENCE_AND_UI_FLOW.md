# Player Experience and Interface Flow — LAST SURVIVOR

Status: proposed product specification; not final canon or implementation.  
Date: 2026-12-16

## 1. Experience principles

- Make the next useful action obvious on a phone.
- Keep the world and character identity central; interface elements should not dominate gameplay.
- Support offline solo play as a complete experience, not as a degraded online mode.
- Keep optional local multiplayer separate from the offline progression path.
- Use short, skippable explanations and avoid forcing repeated tutorials.
- All controls must be reachable and readable on common phone aspect ratios.

## 2. Main navigation model

The proposed top-level flow is:

1. **Title / Start** — continue, start a new local journey, settings, credits.
2. **Home Hub** — selected character, region access, collection/progression summary.
3. **Character Select** — character portrait, identity, movement/exploration role, ability summary.
4. **Region Briefing** — region illustration/map, key landmarks, local discoveries, accessibility options.
5. **Gameplay HUD** — movement, camera, interaction, map/compass, objective cue, pause.
6. **Pause** — resume, controls, accessibility, audio/video settings, return to hub.
7. **Results** — session summary, discoveries, earned progression, continue.
8. **Collection / Atlas** — unlocked character profiles, discovered landmarks, story fragments.
9. **Settings** — controls, camera, audio, graphics, language, accessibility, data management.
10. **Local Play Lobby (optional)** — separate entry point, visible only when local networking is supported and enabled.

## 3. Screen requirements

### Title / Start
- Continue appears only when a valid local save exists.
- New Journey creates a separate profile or clearly confirms replacement.
- Settings and credits are accessible before starting.
- Initial load should not require account creation or internet access.

### Home Hub
- Shows the current character and current region.
- Gives direct access to exploration and the Atlas.
- Presents progression in plain language, not dense statistics.
- Keeps local play optional and visually separate.

### Character Select
- Shows clear portraits and short role descriptions.
- Explains each exploration ability with a simple visual preview.
- Does not hide essential information behind long text.
- Selection persists locally.

### Region Briefing
- Shows the region's five key landmarks.
- Provides a concise objective and optional discovery hints.
- Allows the player to adjust camera/control settings before entry.

### Gameplay HUD
- Left-side movement zone and right-side camera/action zone are the working layout proposal.
- Use large touch targets with adjustable sensitivity and opacity.
- Show only the current objective and the most useful navigation cue.
- Keep a pause control reachable without covering important scenery.
- Support remappable or alternate control layouts where feasible.

### Pause
- Resume is the primary action.
- Settings can be changed without losing local progress.
- Leaving a session must explain whether unsaved session-only progress will be discarded.

### Results
- Summarizes completed objective, discovered Atlas fragments, and locally earned progress.
- Separates permanent progress from session-only statistics.
- Provides clear next steps without forcing another session.

### Atlas / Collection
- Stores discovered landmarks and story fragments.
- Shows locked entries as undiscovered without revealing major story details.
- Character biographies expand as the player discovers relevant story content.

## 4. Input and accessibility

- Minimum touch target size must be validated on representative phone screens.
- Controls must not require simultaneous precision gestures for routine movement.
- Support sensitivity adjustment, left/right-handed layout options, and interface scaling.
- Provide text contrast options and reduced visual effects.
- Communicate important states through icon/shape/text as well as color.
- Pause and menu navigation must work with touch alone.

## 5. Offline-first behavior

- Title, home hub, character selection, region loading, solo sessions, Atlas, settings, and local save must work without internet after installation.
- No core progression should depend on an account server.
- If optional local play is unavailable, solo play remains fully accessible.
- Online-only features are not part of this baseline.

## 6. Failure and recovery states

- If a save cannot be read, preserve the original data and offer a safe recovery path; never silently overwrite it.
- If a region fails to load, return to the hub with a clear message.
- If the app is interrupted during a session, restore the last safe checkpoint where supported.
- If local networking drops, do not corrupt offline progression.
- Provide clear storage-space and save-status messages.

## 7. Open decisions

- Final screen artwork and typography.
- Portrait versus landscape policy outside gameplay.
- Whether the home hub is a 3D scene or lightweight 2D interface.
- Exact control layout and touch target measurements.
- Local lobby discovery and reconnection behavior.
- Localization languages and voice-over scope.

## Recommendation

Use this flow as the first UX baseline. Build low-fidelity screen layouts before detailed UI art, then validate touch reachability and readability on a range of phone aspect ratios.
