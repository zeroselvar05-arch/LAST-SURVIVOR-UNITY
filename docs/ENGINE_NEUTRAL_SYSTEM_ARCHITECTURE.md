# Engine-Neutral System Architecture — LAST SURVIVOR

Design record: 2026-12-16  
Status: architecture proposal; no engine or implementation selected.

## 1. Architecture goals

- Keep the core game design independent of a specific engine.
- Make offline solo play the default path.
- Keep optional local sessions isolated from the solo save and boot path.
- Prefer small, replaceable systems over one tightly coupled scene or script.
- Reuse legally cleared resources while preserving a distinct anime art direction.
- Keep the project maintainable from a constrained phone/browser workflow.

## 2. Proposed module map

| Module | Responsibility | Depends on |
|---|---|---|
| App Bootstrap | Startup, local profile loading, first-run flow | Save service, settings |
| Content Registry | Stable IDs for characters, regions, modes, UI text | Local content files |
| Main Hub | Navigation between character, mode, settings and profile screens | UI, content registry |
| Character Profile | Character identity, background, progression and ability description | Content registry, progression |
| Input Service | Maps touch, keyboard and gamepad to abstract actions | Platform input layer |
| Character Controller | Locomotion and traversal state | Input service, animation |
| Camera Service | Follow/orbit behavior and camera settings | Input service, player target |
| Interaction Service | Contextual interactions with world objects | Input service, world state |
| Ability Presentation | Displays character-specific fictional ability cues and state | Character data, animation, VFX |
| Region Loader | Loads local region content and manages transitions | Content registry, save service |
| Session Rules | Mode objectives, session state and result calculation | Player/world state |
| Progression | Applies earned progress and unlock rules | Session results, save service |
| Save Service | Versioned local profile, settings and progression | File/storage API |
| Audio Service | Music, ambience and interface feedback | Local audio assets |
| UI Layer | Menus, HUD, pause, accessibility and results | Input service, module events |
| Optional Local Session | Host/join and peer state for nearby play | Networking layer, session rules |

The module map is conceptual. A selected engine may combine or split modules differently.

## 3. Data ownership boundaries

- Character definitions own stable character IDs, descriptions, visual references, and ability presentation metadata.
- Region definitions own stable region IDs, landmarks, local content references, and loading metadata.
- Session state owns temporary values for one active session only.
- Progression owns durable unlocks and milestones.
- Settings own user-selected controls, audio, camera and accessibility preferences.
- Save service is the only module permitted to serialize durable local data.
- UI reads state and sends player intent; it should not silently become the owner of game rules.

## 4. Scene and content organization proposal

Keep content modular and data-driven:

- One reusable player scene/prefab with replaceable visual rig.
- Separate camera behavior from locomotion.
- Character-specific presentation data stored outside shared movement logic.
- Each region built from modular environment sections and identifiable landmarks.
- Menus and HUD components reused across modes.
- Shared audio and visual feedback managed through centralized services.
- Stable IDs used for saves and progression; display names may change without breaking saved data.

Exact folder names depend on the selected engine and repository layout.

## 5. Session lifecycle

1. Bootstrap reads local settings and the last valid profile.
2. Main hub displays locally available content.
3. Mode selection creates a new session context.
4. Region loader prepares the selected local region.
5. Session rules initialize the objective and temporary state.
6. Input, player, camera, interaction and UI modules operate through shared abstract actions/events.
7. Session completion produces a result record.
8. Progression validates and applies the result.
9. Save service commits durable progress.
10. UI returns to the hub and confirms the save state.

If the app closes unexpectedly, only already committed progression is guaranteed to persist.

## 6. Offline and optional networking separation

The offline solo path must not depend on the optional networking module. A local session may use a separate session context and network adapter, but it must not replace the local save service or require a remote account.

The networking adapter remains a replaceable boundary until hotspot feasibility is validated. See LOCAL_PLAY_FEASIBILITY.md.

## 7. Mobile performance principles

- Prefer reusable meshes/materials and controlled texture sizes.
- Use level-of-detail and visibility culling where supported.
- Avoid excessive transparent layers and overlapping effects.
- Keep animation complexity appropriate for the target device profile.
- Load regions in controlled chunks if the selected engine and device profile benefit from it.
- Avoid large always-resident data sets when they are not needed.
- Profile representative scenes before locking visual quality settings.
- Provide scalable quality settings only where they produce measurable benefit.

No fixed map size, character count, memory budget, or frame-rate target is declared until the minimum Android profile is known.

## 8. Engineering quality gates

- Every module has a defined input/output contract.
- Persistent IDs remain stable across content updates.
- Local saves have versioning and recovery.
- Optional features cannot block offline startup.
- Third-party dependencies have recorded licenses and versions.
- CI checks catalog structure and project metadata.
- Build outputs and release artifacts are reproducible.
- No engine-specific code is introduced before the engine decision gate.

## 9. Decisions still open

- Engine and editor workflow.
- Final story direction and canon.
- First production region and world layout.
- Character roster and exact ability concepts.
- Session objectives and win conditions.
- Minimum Android device profile and quality presets.
- Whether local hotspot play passes validation.
- Final module boundaries after the engine is selected.

**Current status:** architecture proposal only. No gameplay implementation or production engine has been approved.
