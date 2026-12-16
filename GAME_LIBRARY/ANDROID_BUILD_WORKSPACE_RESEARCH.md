# Android-First Development Workspace Research

Research date: 2026-12-16  
Status: evidence snapshot; **Godot 4.8 provisionally selected and remote APK pipeline verified**.

This record compares practical ways to author a 3D Android game when the project owner primarily has an Android phone and browser access, with no assumed desktop computer, bank card, or paid build service. Product features and plan limits can change; re-check official pages before committing the project.

## Executive findings

- **Godot 4.8** is provisionally selected for the code-first production path. The Android editor remains early access and is not optimized for phone form factors; a hardware keyboard and mouse are recommended. The remote GitHub Actions pipeline has now successfully exported a debug APK from a minimal 3D project.
- **PlayCanvas** has the strongest browser-first 3D editing story: the editor runs in a browser, supports 3D assets and mobile-device preview, and publishes web apps. Its normal product flow is web publishing; an Android APK pipeline is not established by the evidence collected here. Treat it as a web-first candidate, not an APK-ready solution.
- **GDevelop** has browser and Android editors, 3D support, offline/online game features, and Android packaging. Its own guidance describes 3D as particularly suited to stylized and low-poly projects. The free plan has limits on mobile-app features and cloud Android packaging; therefore it does not satisfy an unlimited-free requirement.
- None of these sources proves that a large, high-quality 3D anime survival game can be built end-to-end from this specific phone without practical workflow tests. Do not promise this until validated.

## Candidate comparison

| Candidate | Phone/browser authoring | 3D fit | Android package evidence | Cost / limitations | Current status |
|---|---|---|---|---|---|
| Godot Android Editor | Native Android editor; creates and edits projects on Android | Full 2D/3D engine | Official docs describe Android export from the Android editor | Early access; phone UX not optimized; no C#/Mono; Forward+ not recommended on Android editor; keyboard/mouse recommended | Strong candidate for a controlled feasibility test |
| PlayCanvas Editor + Engine | Full browser-based editor; editor accessible from Android browsers; online projects | Full web 3D engine, WebGL2/WebGPU | Official material emphasizes publishing to the web; APK packaging route not confirmed in this research | Browser/online workflow; JavaScript; web runtime and packaging need separate evaluation | Browser-workflow candidate; APK gap unresolved |
| GDevelop | Web editor and Android app; mobile editor has free-tier limits | 2D and 3D; official FAQ says especially suited to stylized/low-poly 3D | Official docs support APK and AAB cloud packaging | Free plan limits some mobile-app features and one-click cloud packaging; pricing page currently lists one Android publish per day on Free | Useful comparator, but scale/visual ceiling and limits need testing |

## Evidence and links

### Godot

- Android editor guide: https://docs.godotengine.org/en/stable/tutorials/editor/using_the_android_editor.html
  - States the Android editor can create, develop, and export 2D and 3D projects on Android.
  - States it is in early access.
  - Lists Android 5+ and OpenGL 3 support as minimum device requirements.
  - Notes phone UX is not optimized, C#/Mono is unsupported, Forward+ is not recommended due to performance issues, and a hardware keyboard/mouse is recommended.
- Android download page: https://godotengine.org/download/android/
  - Current page identifies the Android editor as experimental and recommends a hardware keyboard and mouse.
- Android export guide: https://docs.godotengine.org/en/latest/tutorials/export/exporting_for_android.html
  - States that when exporting from the Android editor, separate OpenJDK and Android SDK installation is not required for the documented export flow.
  - Gradle-based exports may have additional steps.

### PlayCanvas

- Editor manual: https://developer.playcanvas.com/user-manual/editor/
  - Describes a browser-based visual editor, online project storage, live updates, and web publishing.
- Editor product page: https://playcanvas.com/products/editor
  - Describes mobile/tablet access, on-device testing, glTF/FBX/OBJ import, profiler, and web publishing.
- Engine repository: https://github.com/playcanvas/engine
  - Describes the open-source web 3D engine under the MIT license.
- Open question: a reliable, official, repeatable APK export pipeline suitable for this project was not established. A web build wrapped as an Android app is a separate architecture and would need independent offline, performance, input, and packaging validation.

### GDevelop

- Official FAQ and product information: https://gdevelop.app/
  - States the editor is open source under MIT and available in browsers and Android apps.
  - States it supports 3D, especially stylized and low-poly projects.
  - States the free mobile apps have some scene/event limits and free cloud Android packaging is limited.
- Pricing: https://gdevelop.io/pricing
  - Current comparison lists one Android publish per day on the Free plan and unlimited publishing on paid tiers.
- Android publishing guide: https://wiki.gdevelop.io/gdevelop5/publishing/android_and_ios/
  - Describes APK and AAB packaging through the cloud build service or manual route.

## Recommended validation order (not an engine decision)

1. Test whether Godot Android Editor can comfortably create, reopen, save, and export a small neutral 3D scene on the available phone.
2. Test a browser session in PlayCanvas on the phone: scene editing, script editing, asset import, project persistence, and touch usability. Do not assume APK output.
3. Test GDevelop's Android editor and browser editor with a small 3D scene; record exact free-tier restrictions encountered before building project foundations there.
4. Compare the three on repeatability, phone usability, offline runtime, package output, project ownership, and long-term maintainability.
5. Only then select a production route. Keep game design documents and source assets engine-neutral until this decision is supported by evidence.

## Verified implementation result — 2026-12-16

A working Godot 4.8 feasibility project now exists in `prototypes/godot-android-feasibility/`. GitHub Actions successfully downloaded the pinned editor, installed the matching export templates, configured JDK 17 and the Android SDK, imported the project, and exported a debug APK. The artifact was uploaded as `LAST-SURVIVOR-Godot-Feasibility-APK` in run https://github.com/zeroselvar05-arch/LAST-SURVIVOR-UNITY/actions/runs/49746689097. The APK size was 27,452,130 bytes and the SHA-256 was `5943958f7e926257b28fb901ff7ea5b88025491202c69530c2d6862515b454af`.

This is a **feasibility APK only**. It is not the full game, has not been installed or performance-tested on the target phone, and uses temporary debug signing.

## Decision

**Godot 4.8 is provisionally selected** for a code-first Android production project, using the Compatibility renderer and GitHub Actions for remote builds. The Android editor's usability on the target phone and the game's final device performance remain open validation gates. PlayCanvas remains a browser-first alternative but its APK path was not proven; GDevelop's free-tier constraints remain a disadvantage for this project.


## Additional finding: GitHub Actions as a remote APK build worker

A browser-accessible editor and a remote build worker solve different problems. GitHub Actions can provide the second part without requiring the owner to install an Android SDK or own a computer.

- Official billing guidance says standard GitHub-hosted runners are free and unlimited for public repositories. This applies to standard runner labels such as `ubuntu-latest`; larger runners are not included in that rule.
- The current standard Ubuntu runner documentation lists a 4-CPU, 16-GB RAM virtual machine with 14 GB SSD for `ubuntu-latest`.
- Godot's official command-line documentation explicitly supports headless export for CI, including an Android export command using a named Android export preset.
- Godot's Android export documentation explains that an Android export preset and matching export templates/configuration are required. Release signing credentials must be handled as protected secrets and must never be committed to the repository.
- GitHub Codespaces is not a truly unlimited free computer: personal accounts receive monthly included compute and storage quotas, and access to billable usage can be restricted when the quota is exhausted unless billing is configured.

Official sources:
- GitHub Actions billing: https://docs.github.com/en/actions/concepts/billing-and-usage
- Standard runner specifications: https://docs.github.com/en/actions/how-tos/write-workflows/choose-where-workflows-run/choose-the-runner-for-a-job
- Godot command-line export for CI: https://docs.godotengine.org/en/latest/tutorials/editor/command_line_tutorial.html
- Godot Android export requirements: https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html
- Codespaces included usage: https://docs.github.com/en/codespaces/troubleshooting/troubleshooting-included-usage

### What this means for LAST SURVIVOR

The most promising low-cost architecture is a **hybrid workflow**, not a claim that one website is a complete game-development computer:

1. Use an Android-native editor for visual scene and asset work if the phone workflow passes the usability gate.
2. Keep the project source and version history in the existing GitHub repository.
3. Use GitHub Actions on the public repository as a repeatable remote build worker once a real engine project, export preset, and pinned tool versions exist.
4. Publish the APK as a short-retention workflow artifact for download and final installation checks.
5. Keep the build workflow manual or triggered by deliberate project changes; avoid unnecessary scheduled APK builds.

This does not remove the need for an editor capable of creating and maintaining the game project. GitHub Actions is a build service, not a visual game editor. Nor does it prove that a full game build will fit within runner disk, memory, or execution constraints; that must be measured with the first representative project.

### Current repository evidence

- The existing Game Library automation workflow ran successfully on the current pull-request head `c37bb42f11d05050680243085bac2086ef914ec1` (run `49736865622`, conclusion `success`).
- That workflow only validates the resource catalog and uploads its JSON index. It does **not** build a game or APK.
- Pull request #1 remains open and unmerged. The working branch is `feature/overlord-game-library-automation`, targeting `production/unity-foundation`.

### Revised assessment

| Need | Best-supported route at this stage |
|---|---|
| Visual 3D authoring without a PC | Godot Android Editor remains the leading candidate, subject to a neutral project test |
| Browser-only visual authoring | PlayCanvas is a candidate for web output, but a native APK route remains unproven |
| Remote repeatable Android build | A project-owned GitHub Actions workflow is promising for this public repository |
| Free, persistent cloud computer for everyday editing | Not established; Codespaces free usage is quota-limited |
| Complete production pipeline | Not yet proven; engine/editor usability, project sync, export preset, CI build, and final APK installation all remain gates |

**Decision remains OPEN.** The next implementation-enabling task is to create a minimal, isolated Godot Android project only after confirming the target editor/version and then add a project-owned CI export workflow. Do not add an APK workflow to the current repository until the actual project structure and export preset exist; a placeholder workflow would give false confidence.
