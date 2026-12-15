# Android Touch Input Integration

The mobile input layer is implemented as reusable UI adapters. It does not require the new Input System package; it uses Unity UI pointer interfaces and the existing CharacterController movement foundation.

## Components

- `MobileVirtualJoystick`: attach to a UI joystick background. Assign its RectTransform, optional handle, and the player's `ThirdPersonPlayerController`. It sends normalized movement input and resets on release/disable.
- `MobileLookDragArea`: attach to a transparent UI image covering the camera-look region. Assign `ThirdPersonCameraRig`. It forwards pointer drag deltas to the camera.
- `MobileInteractionButton`: attach to a UI object and connect its `Press()` method to a Button OnClick event. Assign the player's `PlayerInteraction`.

## Required scene setup

1. Add an EventSystem to the scene.
2. Add a Canvas configured for the intended mobile aspect ratios and scaling.
3. Create a left-side joystick background with a child handle and add `MobileVirtualJoystick`.
4. Create a transparent right-side drag image with Raycast Target enabled and add `MobileLookDragArea`.
5. Add an interaction Button and connect its OnClick event to `MobileInteractionButton.Press()`.
6. Assign the player and camera references in the Inspector.
7. Confirm that UI regions do not overlap in a way that prevents pointer events from reaching the intended control.

## Verification status

The three scripts were committed and fetched back from GitHub to verify their contents. They have not yet been compiled or exercised in Unity Editor, and no Android build has been produced. APK export remains the final milestone.
