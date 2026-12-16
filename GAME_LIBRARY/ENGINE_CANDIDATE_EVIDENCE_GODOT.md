# Engine candidate evidence — Godot

Research date: 2026-12-16

Status: **candidate only; not selected**. This record captures official documentation relevant to the project's Android-first and phone/browser constraints. It is not a final engine comparison.

## Current release snapshot

- Official Android download page: https://godotengine.org/download/android/
- The official download page currently lists Godot Engine 4.8 for Android (Play Store and APK builds), dated 10 December 2026.
- The same page labels the Android editor experimental and says its UI has not yet been adapted for touch screens; a hardware keyboard and mouse are strongly recommended.
- The download page lists OpenGL 3.3 / OpenGL ES 3.0-compatible hardware as the minimum and Vulkan 1.0-compatible hardware as recommended.
- C# support is not available in the Android editor.

This is a release snapshot, not a promise that every plugin or project created on desktop will work in the Android editor.

## Verified official documentation

### Android editor

- Official guide: https://docs.godotengine.org/en/stable/tutorials/editor/using_the_android_editor.html
- Godot provides an Android editor intended to create, develop, and export both 2D and 3D projects directly on Android.
- The Android editor is described as early access.
- The guide lists Android 5+ and OpenGL 3 support as the device baseline.
- Known limitations include no C#/Mono support, no external script editor, and poor performance with the Forward+ renderer in the Android editor.
- This makes it a relevant candidate for a phone-based workflow, but does not prove that a large 3D project is comfortable or reliable on the owner's particular phone.

### Android export

- Official guide: https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html
- The current documentation says that when exporting from the Android editor, OpenJDK and the Android SDK do not need to be installed separately for the documented Android-editor export paths.
- Desktop export setup has additional SDK/JDK requirements; do not transfer desktop instructions to the Android-editor workflow.
- A successful APK export still needs to be tested on the actual target device and signed appropriately for release.

### Browser editor

- Official guide: https://docs.godotengine.org/en/stable/tutorials/editor/using_the_web_editor.html
- The web editor is explicitly described as preliminary and not recommended for production work.
- It currently lacks project exporting, debugging/profiling support, GDExtension support, and C#/Mono support.
- Mobile browsers are supported but are not expected to provide an ideal experience due to performance and input limitations.
- Therefore, the browser editor is useful for limited experiments or learning, not as the primary production workspace for LAST SURVIVOR.

### System requirements

- Official guide: https://docs.godotengine.org/en/stable/about/system_requirements.html
- The documentation distinguishes native and web editor memory requirements and gives separate minimum/recommended Android device requirements.
- We must compare those requirements with the exact phone model, RAM, chipset, and available storage before relying on the Android editor.

## Preliminary assessment

| Project requirement | Evidence-based status |
|---|---|
| Develop directly on Android | Supported by an early-access Android editor |
| Create 3D projects | Supported by the Android editor documentation |
| Export APK from Android | Documented; must be verified in a practical test |
| Use browser editor as production workspace | Not suitable according to current documentation |
| Work comfortably on the owner's phone | Unverified until device specs and a real project test are known |
| Deliver a large, polished 3D game | Not established by editor availability; requires performance and build tests |
| Offline solo play | Technically a project architecture requirement, not proven by editor availability |
| Local hotspot play | Unverified; requires a separate networking test |

## Preliminary assessment

Godot's Android editor is the strongest current candidate for a phone-first native workflow, but the touch UI and early-access status are real risks. It should not be treated as selected until the project can be edited, saved, reopened, and exported reliably. The browser editor's missing export and debugging capabilities make it unsuitable as the main production route.

## Decision

Godot remains a **candidate worth testing**, not the chosen engine.

A neutral validation project should be used before the production project is tied to this editor:

1. Create and save a small 3D scene in the Android editor.
2. Reopen it after closing the editor to verify project persistence.
3. Export an APK using the documented Android-editor workflow.
4. Install and launch the APK on the target phone at the final device-validation stage.
5. Record editor stability, export time, APK size, memory use, thermal behavior, and frame stability.
6. Compare the result with at least one other candidate using the same criteria.

To avoid interrupting the main game work, keep this as a contained technical gate. Do not repeatedly ask the owner to test unfinished gameplay on their phone.

No engine decision is made by this document.
