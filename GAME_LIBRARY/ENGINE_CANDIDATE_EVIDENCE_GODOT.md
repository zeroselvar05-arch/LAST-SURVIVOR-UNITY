# Engine candidate evidence — Godot

Research date: 2026-12-16

Status: **candidate only; not selected**. This record captures official documentation relevant to the project's Android-first and phone/browser constraints. It is not a final engine comparison.

## Verified official documentation

### Android editor

- Official guide: https://docs.godotengine.org/en/stable/tutorials/editor/using_the_android_editor.html
- Godot provides an Android editor intended to create, develop, and export both 2D and 3D projects directly on Android.
- The Android editor is described as early access.
- The guide lists Android 5+ and OpenGL 3 support as the device baseline.
- This makes it a relevant candidate for a phone-based workflow, but does not prove that a large 3D project is comfortable or reliable on the owner's particular phone.

### Android export

- Official guide: https://docs.godotengine.org/en/latest/tutorials/export/exporting_for_android.html
- The current documentation says that when exporting from the Android editor, OpenJDK and the Android SDK do not need to be installed separately for the documented export paths.
- Desktop export setup has additional SDK/JDK requirements; do not transfer desktop instructions to the Android-editor workflow.
- A successful APK export still needs to be tested on the actual target device and signed appropriately for release.

### Browser editor

- Official guide: https://docs.godotengine.org/en/stable/tutorials/editor/using_the_web_editor.html
- The web editor is explicitly described as preliminary and not recommended for production work.
- It currently lacks project exporting, debugging/profiling support, GDExtension support, and C#/Mono support.
- Mobile browsers are supported but are not expected to provide an ideal experience due to performance and input limitations.
- Therefore, the browser editor is useful for limited experiments or learning, not as the primary production workspace for LAST SURVIVOR.

### System requirements

- Official guide: https://docs.godotengine.org/en/latest/about/system_requirements.html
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

## Decision

Godot remains a **candidate worth testing**, not the chosen engine. The Android editor is the most directly relevant documented path for a phone-only workflow, while the web editor's missing export and debugging capabilities make it unsuitable as the main production route.

Before selection, run a neutral test project through this sequence:

1. Create and save a small 3D scene in the Android editor.
2. Reopen it after closing the editor to verify project persistence.
3. Export an APK using the documented Android-editor workflow.
4. Install and launch the APK on the target phone.
5. Record editor stability, export time, APK size, memory use, thermal behavior, and frame stability.
6. Repeat only after a second candidate has an equally fair test plan.

No engine decision is made by this document.
