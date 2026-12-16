# Android Controls and Offline Save Specification

Design record: 2026-12-16  
Status: requirements baseline; exact layout and implementation remain open until the engine and target device profile are selected.

## 1. Goals

- Make the core solo experience fully playable on an Android touchscreen.
- Keep the interface readable on small and large screens.
- Support keyboard and gamepad during development where practical, without making them mandatory for the final mobile release.
- Keep player profile and progression local so the game can launch and remain playable without internet access.
- Make saves resilient to interrupted app sessions and future content updates.

## 2. Input action map

All input devices should map to the same abstract actions. Game logic should not depend directly on a specific screen button or device.

| Abstract action | Intended use | Mobile interaction concept |
|---|---|---|
| Move | Character locomotion | Left virtual stick |
| Look | Camera orientation | Right-side drag region |
| Jump | Traverse gaps and vertical routes | Dedicated touch button |
| Interact | Use doors, objects, and world prompts | Contextual button |
| Character ability | Activate the selected character's fictional ability | Dedicated, clearly labeled button |
| Pause | Open pause/settings | Persistent pause control |
| Confirm / Back | Navigate menus | Standard accessible UI controls |

The final number, position, size, and visual design of touch controls remain open. Do not place critical controls under device gesture areas or notches.

## 3. Touch and accessibility requirements

- Provide adjustable control sensitivity.
- Allow the user to reposition or resize touch controls where supported by the final UI framework.
- Keep important controls separated enough to reduce accidental simultaneous touches.
- Support left-handed layout or a mirrored control arrangement.
- Provide clear pressed, unavailable, cooldown, and disabled states without relying only on color.
- Keep text readable with scalable UI sizing.
- Respect Android safe areas and screen aspect ratios.
- Avoid requiring multi-finger gestures for essential actions.
- Allow camera sensitivity and inversion preferences to be saved locally.
- Provide an option to reduce intense screen shake and excessive visual effects.

## 4. Offline-first launch requirements

The base solo game must:
- Open to the local main menu without requiring an account.
- Load the selected character and installed region from local project data.
- Run the core solo session without a network connection.
- Save local progress without a server.
- Explain optional online-feature unavailability without blocking solo play.
- Avoid downloading required gameplay content at launch.

No cloud account, remote matchmaking, or always-online dependency is part of the current baseline.

## 5. Local save data — conceptual model

The exact format depends on the selected engine. The logical record should contain only game data needed to restore the experience.

| Data group | Example fields | Notes |
|---|---|---|
| Save metadata | schema_version, save_revision, last_saved_at | Enables migrations and diagnostics |
| Local profile | local_profile_id, display preferences | Avoid collecting real-world identity data |
| Settings | audio levels, UI scale, camera sensitivity, control layout | Restore user preferences |
| Progression | completed milestones, unlocked content IDs | Store stable IDs, not display names |
| Character state | selected_character_id, character progression | Validate IDs against installed content |
| World state | discovered region IDs, local challenge progress | Keep separate from transient session state |

This is a design model, not a final serialized schema. Never store passwords, payment information, or unnecessary personal data in the game save.

## 6. Save reliability rules

- Use a versioned save format.
- Validate data before loading it into the live game state.
- Write to a temporary file first, then replace the prior save only after a successful write.
- Keep one recoverable previous save where practical.
- If a save is invalid, preserve the original file for diagnosis and offer a safe recovery path.
- Migrate older save versions deliberately and test each migration.
- Do not silently reset progression when content IDs change.
- Separate durable progression from temporary in-session state.
- Record a save-complete state only after the write operation succeeds.

## 7. Session recovery

On returning from an interrupted app session:
1. Load and validate the most recent usable local save.
2. Restore menu-level settings and progression.
3. Do not automatically resume an incomplete session unless the selected mode explicitly supports safe resume.
4. If the session cannot be resumed, return to the hub and preserve already committed progression.
5. Present a concise recovery message if a previous save had to be used.

## 8. Local multiplayer boundary

Local play over a shared hotspot is still a desired, unverified feature. It must not be required for offline solo play or local saving.

If later approved after technical validation, its session data should be separate from the solo save system. The game must define host departure, player disconnect, session termination, and how local progress is recorded. No networking implementation is approved by this specification.

## 9. Performance and device profile

Do not set arbitrary universal performance numbers before choosing a minimum Android device profile. Once the target profile is known, record:
- Android version and graphics API requirements.
- Memory and storage budget.
- Expected frame pacing under representative scenes.
- Loading time and thermal behavior.
- Touch responsiveness and UI scaling.
- Package size and offline storage footprint.

Measure the same representative scene and settings for every engine candidate.

## 10. Acceptance checklist

- [ ] Solo game launches with airplane mode enabled.
- [ ] Main menu and required game content load locally.
- [ ] All essential actions are reachable by touch.
- [ ] Left-handed and accessibility options are available where designed.
- [ ] Settings persist across restarts.
- [ ] Progression survives normal shutdown and interrupted sessions.
- [ ] Invalid saves have a safe recovery path.
- [ ] Updating content does not silently erase progression.
- [ ] Optional network features never block offline solo play.

**Current status:** requirements documented. No save system, touch UI, engine, or APK has been implemented or claimed.
