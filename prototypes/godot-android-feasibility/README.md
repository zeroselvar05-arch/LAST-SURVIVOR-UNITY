# LAST SURVIVOR — Godot Android Feasibility Prototype

**Status: isolated technical experiment. Godot is not yet approved as the production engine.**

This project exists to test whether the current Godot 4.8 toolchain can:
1. Import and parse a real 3D project.
2. Run a small third-person exploration scene using the Compatibility renderer.
3. Become a reliable Android APK build target through a repeatable remote workflow.

## Current scene

- A primitive test environment and ground collision.
- A simple placeholder player capsule.
- Third-person camera pivot.
- Keyboard movement, gravity, and jump for desktop smoke tests.
- On-screen touch joystick, right-side camera-drag area, and jump button for Android-oriented input prototyping.
- No combat, production art, networking, or final save system.

## Why it is isolated

The main project remains engine-neutral until editor usability, project persistence, Android export, and device performance are supported by evidence. Do not treat this prototype as the shipped game or copy its placeholder art into production.

## Local validation

Use Godot 4.8 stable and open this folder as a project. The CI workflow runs a headless import and scene-start smoke test. Android APK export is a separate gate and is not claimed by the current workflow. The touch controls are code-level scaffolding and still require a real Android input test before being considered verified.

Official references:
- https://godotengine.org/download/android/
- https://docs.godotengine.org/en/4.8/tutorials/editor/using_the_android_editor.html
- https://docs.godotengine.org/en/4.8/tutorials/export/exporting_for_android.html
