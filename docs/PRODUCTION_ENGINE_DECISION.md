# Production Engine Decision — LAST SURVIVOR

Date: 2026-12-16  
Status: **Provisional selection — Godot 4.8**

## Decision

Use **Godot 4.8 stable**, GDScript, and the **Compatibility renderer** for the code-first Android production project.

This is a provisional production decision, not a claim that all target-device gates have passed. It is strong enough to begin implementation because the repository now has a reproducible remote APK build path.

## Evidence

- A Godot 4.8 3D project imports and starts in a headless GitHub Actions smoke test.
- The Android SDK/JDK setup succeeded with JDK 17 and the SDK component versions documented for Godot 4.8.
- Matching Godot 4.8 export templates installed successfully.
- A debug APK exported successfully, passed ZIP integrity validation, and was uploaded as a workflow artifact.
- Verified run: https://github.com/zeroselvar05-arch/LAST-SURVIVOR-UNITY/actions/runs/49746689097
- Feasibility APK size: 27,452,130 bytes.
- Feasibility APK SHA-256: `5943958f7e926257b28fb901ff7ea5b88025491202c69530c2d6862515b454af`.

## Why this route

- GDScript avoids the Android editor's C#/Mono limitation.
- The Compatibility renderer is a conservative mobile baseline.
- GitHub Actions removes the need to install Android SDK/JDK on the owner's phone for every build.
- Source and version history stay in the existing public repository.
- The project can be authored code-first, with Android-editor usability treated as an optional workflow gate rather than a hard dependency.

## Latest production slice build — 2026-12-16

- Run: https://github.com/zeroselvar05-arch/LAST-SURVIVOR-UNITY/actions/runs/49749207563
- Production scene import and launch: passed.
- Quest, reward, character-roster, and offline save regression test: passed.
- Android debug APK export and artifact upload: passed.
- APK size: 27,498,775 bytes.
- SHA-256: `4844552f08bc1cc48744feb40e743ed0166f5e94acf23df97ef4d56113bb482d`.

The build remains a debug vertical-slice build, not a release candidate and not yet device-validated.

## Latest menu/settings build — 2026-12-16\n\n- Run: https://github.com/zeroselvar05-arch/LAST-SURVIVOR-UNITY/actions/runs/49750147819\n- Title, gameplay, character-selection, and settings scenes: passed headless smoke tests.\n- Quest, reward, character, settings, and offline-save regression test: passed.\n- Android debug APK export and artifact upload: passed.\n- APK size: 27,516,509 bytes.\n- SHA-256: `f226396d330d758a91bf5d7aa093f05602e81bcd77157836a4e74d9604e0d4d1`.\n\nThis is still a debug vertical-slice build, not a release candidate and not device-validated.\n\n## Remaining gates

1. Build a representative Verdant Reach slice with real character and environment assets.
2. Validate touch movement, camera drag, interaction, offline save, and resume behavior.
3. Install the representative build on the target Android device at the consolidated validation milestone.
4. Measure frame stability, memory, heat, storage, and loading behavior.
5. Test local hotspot networking only after the offline solo loop is stable.
6. Use release signing only after the production package identity and release process are finalized. The current CI keystore is temporary debug signing and is not a release credential.

## Reversal rule

Reconsider the engine only if a measured target-device limitation, export regression, or essential feature gap cannot be solved within this workflow. Do not switch engines merely because another tool has a more attractive editor.
