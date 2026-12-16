# LAST SURVIVOR — Alternative Toolchain Audit

Date: 2026-12-16
Branch: development/production-foundation
Status: evidence-based audit; no engine migration or gameplay rewrite performed.

## Repositories inspected

### LAST-SURVIVOR-UNITY
- Existing Unity project baseline: Unity 2022.3.20f1.
- Current tracked gameplay source is a very small starter set (GameManager, Player, WaveManager, Weapon, Zombie).
- The development branch contains the production foundation and business brief.
- No successful Android build or playable battle-royale loop has been verified.
- Decision: retain this as the canonical Unity source for now; do not discard its history or migrate blindly.

### LastSurvivor-V16
- Repository currently contains a small ZIP archive and a manually triggered workflow.
- The workflow only checks that the ZIP exists and that the archive passes unzip integrity testing.
- It does not install Unity, compile the game, export an APK, or test gameplay.
- Decision: preserve as a reference archive until its contents can be inspected; do not treat the workflow as an Android build pipeline.

### codex-ai-game-engine
- This is a Python/FastAPI web application with a multi-agent prompt chain (Director, Designer, Programmer, QA).
- Its programmer agent is instructed to generate Godot 4 GDScript starter files under game/.
- The QA agent performs text review and explicitly must not claim to have run Godot.
- Generated workspace is under /tmp by default; the README warns that free-hosting restarts may erase generated files.
- It requires an AI provider API key; free web hosting does not make model inference free.
- It is not a game engine, Unity editor, Godot runtime, or verified Android exporter.
- Decision: useful as a possible planning/code-generation assistant only if its persistence, API costs, and build integration are solved; not the production runtime for LAST SURVIVOR.

### LAST_SURVIVOR_MASTER_v35
- Repository lookup returned 404 for the supplied owner/name. No assumptions are made about its contents.

## Available execution constraints found

- The connected GitHub tools can inspect and edit repository files, branches, commits, and workflows. This is not itself a Unity Editor or Android build machine.
- The connected Railway account previously had no projects. The currently exposed Railway tools include cloud-agent status/transcript/list operations but no task-launch operation was found in the available tool catalog. No Railway project or paid resource was created.
- No connected Unity Editor or authorized remote desktop device has been verified.
- GitHub Actions can run CI jobs, but a real Unity Android build requires a compatible Unity editor runner, licensing/activation configuration, Android modules, and any required secrets. A workflow file alone cannot supply those prerequisites.

## Recommended implementation route

1. Keep the current Unity repository and branch as the source of truth while validating the full project archive and its missing Unity structure.
2. Establish a reproducible CI capability check before attempting a production Android build. Do not claim APK generation until an artifact is produced and verified.
3. If a licensed Unity batch-mode build cannot be made available through an affordable authorized runner, compare a deliberate engine migration against the cost of repairing the Unity path. Do not silently switch engines.
4. Evaluate any browser-first 3D route against Android performance, offline asset delivery, touch controls, local Wi-Fi/Hotspot networking, packaging, and long-term maintainability before choosing it.
5. Build in verified vertical slices: offline arena first, then content systems, then LAN multiplayer, then release hardening.

## Non-negotiable verification gates

- Source project opens and compiles in the selected engine.
- Android package is produced by a reproducible build.
- Package installs and launches on a real Android device.
- Offline mode works with connectivity disabled.
- LAN mode is tested across at least two physical devices on Wi-Fi/hotspot.
- Performance, memory, thermal behaviour, crashes, and save data are checked.
- Third-party assets and intellectual property are licensed or replaced with original material.

This audit records what was inspected; it does not represent a completed game, successful Android build, or verified multiplayer implementation.
