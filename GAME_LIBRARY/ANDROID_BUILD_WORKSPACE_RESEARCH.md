# Android-First Development Workspace Research

Research date: 2026-12-16  
Status: evidence snapshot; **no engine or workspace selected**.

This record compares practical ways to author a 3D Android game when the project owner primarily has an Android phone and browser access, with no assumed desktop computer, bank card, or paid build service. Product features and plan limits can change; re-check official pages before committing the project.

## Executive findings

- **Godot Android Editor** is the most direct engine-native route found for authoring and exporting a 3D Android project on the phone itself. It is explicitly early access and its UX is not optimized for phone form factors; a hardware keyboard and mouse are recommended. It is a candidate, not a decision.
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

## Decision

**OPEN — no engine or workspace is approved.** This document records research, not a final selection, installation, working build, or APK delivery.
