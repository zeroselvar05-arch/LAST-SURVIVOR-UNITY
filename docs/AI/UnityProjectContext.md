# Unity Project Context — LAST SURVIVOR

Last analyzed: 2026-12-16
Repository: `zeroselvar05-arch/LAST-SURVIVOR-UNITY`
Branch: `production/unity-foundation`
Baseline: `main` snapshot, commit `9e649f8eb46308712c5792871ab5a5be9ec60fbd`

## Project summary
A very early Unity code skeleton for an Android-first anime fantasy adventure. The repository is not yet a playable Unity game: the tracked tree has no scenes, prefabs, art assets, build pipeline, or tests.

## Confirmed environment
- Unity Editor: **2022.3.20f1** (LTS), revision `b2e8e1560a76`.
- Package manifest: only `com.unity.collab-proxy@2.0.5`.
- Render pipeline: **unknown**; no render-pipeline package is declared.
- Input: **legacy Input Manager API is used** (`Input.GetAxis`, `Input.GetMouseButton`) in existing scripts. Project-wide active input settings have not been verified.
- Networking: **not present in inspected source/configuration**.
- Test Framework: **not declared**.
- Unity MCP/editor bridge: **not detected** in the tracked project or available tools in this chat; Editor connectivity is unavailable.

## Tracked structure
- `Assets/Scripts/GameManager.cs`: score and game-over flags.
- `Assets/Scripts/Player.cs`: basic transform movement using legacy axes.
- `Assets/Scripts/WaveManager.cs`: placeholder wave counter/logging.
- `Assets/Scripts/Weapon.cs`: placeholder timer and debug-only shooting.
- `Assets/Scripts/Zombie.cs`: follows an object tagged Player; conflicts with the current non-zombie product direction and must not be extended without an explicit design decision.
- `Packages/manifest.json`
- `ProjectSettings/ProjectVersion.txt`
- `docs/REPOSITORY_AUDIT.md`
- `LAST_SURVIVOR_UNITY_ANDROID_v0.1.0-1.zip`: archived ZIP, preserved and not inspected internally during this pass.

## Architecture and startup flow
- Confirmed: five small MonoBehaviour scripts, no namespaces or assembly definitions.
- Likely: an early tutorial-style prototype rather than an established game architecture.
- Unknown: scenes, prefabs, serialized references, startup scene, build settings, render pipeline, quality settings, Android player settings, and ZIP contents.
- No scene was opened or modified. No Unity Editor is connected in this chat.

## Constraints and preservation
- Keep `main` and the ZIP archive unchanged.
- Work on `production/unity-foundation` for new Unity implementation.
- Do not carry forward zombie/wave gameplay by default; it does not match the current four-realm anime adventure direction.
- Do not claim Unity compilation, Play Mode, Android export, or device validation from GitHub source inspection alone.
- Avoid a Unity major-version migration until the project can be opened in a real Unity Editor and a controlled build baseline is established. Unity 2022.3.20f1 is the verified baseline, not Unity 6.

## Next engineering gates
1. Inspect the archived ZIP and determine whether it contains additional scenes/assets worth recovering.
2. Establish a clean Unity project baseline and document the intended render pipeline.
3. Add a real boot scene, player prefab, third-person camera, and mobile input using a consistent architecture.
4. Add reusable world-building assets with verified licences.
5. Configure CI only after a valid Unity license/build method is available; never expose license files or secrets.
6. Verify compilation and Android build in Unity before claiming a playable APK.

## Evidence inspected
- `ProjectSettings/ProjectVersion.txt`
- `Packages/manifest.json`
- `docs/REPOSITORY_AUDIT.md`
- `Assets/Scripts/GameManager.cs`
- `Assets/Scripts/Player.cs`
- `Assets/Scripts/WaveManager.cs`
- `Assets/Scripts/Weapon.cs`
- `Assets/Scripts/Zombie.cs`
- Git tree for `main` (no scenes, prefabs, tests, workflows, or art files listed)
