# Progression, Atlas, and Local Save Specification — LAST SURVIVOR

Status: proposed engine-neutral specification; not implementation.  
Date: 2026-12-16

## 1. Design goals

- A complete solo progression path that works offline.
- Rewards that encourage exploration, discovery, and mastery of movement and region navigation.
- Simple, understandable progression without requiring repeated grinding.
- Safe, recoverable local saves.
- Optional local multiplayer must not be required to unlock core solo content.

## 2. Progression layers

### A. Atlas discovery
- Discover landmarks in each region.
- Find story fragments that reveal the history of the Shattered Atlas.
- Record discoveries in the Atlas collection.
- Discovery progress is permanent once safely saved.

### B. Character familiarity
- Track use of each selected character during solo exploration.
- Unlock profile notes, visual presentation options, and non-essential character details through play.
- Avoid upgrades that make early content inaccessible to a newly selected character.

### C. Region completion
- Track first visit, landmark discoveries, optional exploration milestones, and region completion.
- Use clear completion states rather than hidden numeric requirements.
- Future regions can add their own Atlas entries without changing the save model.

### D. Cosmetic collection
- Optional visual variations may be unlocked through exploration milestones.
- Cosmetic content must not provide gameplay advantages.
- Do not promise a shop, paid content, or online account system in this offline-first baseline.

## 3. Reward rules

- Explain why a reward was earned.
- Show the reward before returning to the hub.
- Do not remove permanent discoveries when a session ends.
- Distinguish session-only results from persistent unlocks.
- Avoid time-limited rewards in the offline baseline.

## 4. Save data domains

The eventual save model should separate these logical groups:

- **Profile:** schema version, profile identifier, creation and last-played timestamps.
- **Preferences:** language, audio levels, graphics tier, camera sensitivity, control layout, accessibility options.
- **Character state:** selected character and unlocked profile/cosmetic entries.
- **Atlas state:** discovered landmarks and story fragments.
- **Region state:** first-visit flags, completion flags, optional discoveries.
- **Progression ledger:** earned unlock identifiers and reason/source.
- **Recovery metadata:** last successful save marker and backup generation.

Do not store transient visual effects, camera interpolation, or other reconstructible runtime state as permanent progress.

## 5. Save behavior

- Save settings immediately after a confirmed change.
- Save permanent discoveries at safe interaction points.
- Save region completion before showing the final results screen.
- Use atomic or staged writes where supported by the chosen engine/platform.
- Keep at least one previous known-good save generation.
- Validate schema version before loading.
- If migration fails, preserve the old save and offer recovery rather than overwriting it.
- Never report success until the write has completed and been verified by the persistence layer.

## 6. Data integrity and privacy

- Keep solo progress on the device in the offline baseline.
- Do not require personal information for a local profile.
- Avoid collecting analytics or transmitting save data by default.
- If optional multiplayer later needs session data, keep it separate from permanent solo progress.
- Do not treat another player's temporary session state as authority to overwrite a local profile.

## 7. Backup and recovery behavior

1. Read the newest valid save.
2. Validate schema and required fields.
3. If invalid, inspect the previous known-good generation.
4. Load the newest valid generation and notify the player that recovery occurred.
5. Preserve the invalid file for diagnostics where platform storage permits.
6. Never reset progression automatically as a first response.

## 8. Future local multiplayer boundary

- Local multiplayer is optional and not required for core progression.
- A session may record local match/session results separately.
- Permanent unlocks should be awarded only under clear, deterministic rules.
- Disconnects must not corrupt solo save data.
- Hotspot discovery, reconnection, and Android lifecycle behavior remain unverified until tested on actual devices.

## 9. Acceptance criteria for a future implementation

- A new profile can be created offline.
- Settings persist after app restart.
- Atlas discoveries persist after app restart.
- Region completion persists after app restart.
- A deliberately invalid newest save does not destroy the previous valid save.
- Interrupted save operations recover to a valid generation.
- Save schema can be migrated without losing supported fields.
- Local multiplayer failures do not modify permanent solo progress.

## 10. Open decisions

- Exact progression pacing and unlock list.
- Number of save profiles and whether profile export/import is supported.
- Platform-specific storage location and backup behavior.
- Whether cloud backup is ever introduced (not part of initial offline scope).
- Exact migration policy after the engine and file format are selected.

## Recommendation

Treat Atlas discovery and region completion as the core progression loop. Keep character familiarity and cosmetics secondary. Implement persistence only after the engine and Android export path are chosen, then verify the acceptance criteria before content volume grows.
