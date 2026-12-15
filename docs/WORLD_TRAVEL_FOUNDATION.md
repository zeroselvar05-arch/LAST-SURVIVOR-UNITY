# World Travel Foundation

This document records the first data-driven world-travel layer for LAST SURVIVOR.

## Canonical world identities

- Nexus — the central hub and starting point.
- Shadow Realm
- Magic Realm
- Slayer Realm
- Dragon Realm

The identities are represented by `RealmId`. Each destination should have its own `RealmDefinition` ScriptableObject asset.

## Runtime responsibilities

- `RealmDefinition` stores the realm identity, display name, short description, and destination scene name.
- `RealmPortal` implements the existing `IInteractable` contract and requests travel to its assigned destination.
- `RealmTravelCoordinator` validates the destination scene, tracks the current realm, and loads the destination scene.
- `PlayerInteraction` remains the shared interaction entry point; desktop E-key input is only a development fallback. Mobile UI can call `TryInteract()`.

## Unity Editor integration still required

1. Create one `RealmDefinition` asset for each of the four destination realms.
2. Create and name the Nexus and realm scenes.
3. Add the scenes to Build Settings / the project's scene list.
4. Place one `RealmTravelCoordinator` in the Nexus scene. It persists between scene loads.
5. Add `RealmPortal` to each authored portal object and assign its destination asset.
6. Add a collider to each portal object and ensure its layer is included in the player's interaction mask.
7. Add a visible prompt UI that reads `PlayerInteraction.CurrentPrompt`.

## Current limitations

- This is a code foundation, not a completed level or playable vertical slice.
- No scene, character model, environment mesh, material set, or animation controller is created by these scripts.
- Scene assets and portal placement must be authored and then verified in Unity Editor.
- Compilation, Play Mode, scene transitions, and Android builds have not yet been verified in Unity Editor.
- Android APK export remains intentionally deferred until the end of development.

## Compatibility baseline

Keep the repository's existing Unity 2022.3 LTS project baseline for now. Do not upgrade the Editor or add packages until the actual project configuration and a Unity compilation baseline are available.
