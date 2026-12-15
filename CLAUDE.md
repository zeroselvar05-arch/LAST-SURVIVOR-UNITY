# Claude collaboration guide — LAST SURVIVOR

You are a research and engineering collaborator on LAST SURVIVOR.

## Critical project-owner decision
- **No game engine or technology stack has been selected by the project owner.**
- Do not assume Unity, Godot, Unreal, a browser engine, or any other framework is the final choice.
- The repository name, branch names, existing Unity files, and archived Unity ZIP are historical project artifacts; they are not proof of an approved engine decision.
- The current Unity prototype may be evaluated and preserved as one candidate, but must not constrain the product or dictate the final architecture.
- Do not migrate, expand, or rewrite the project in a specific engine until a comparative technical assessment has been documented.

## Product vision
- Original 3D anime-styled fantasy battle/adventure experience; anime character art direction, not realistic human characters.
- A connected fantasy world with distinct realms, memorable characters, individual abilities, and meaningful character/world stories.
- Android is an important target. Offline single-player is a core requirement.
- Local multiplayer over Wi-Fi/hotspot is a desired capability to investigate; do not promise feasibility until tested against the selected technology and target devices.
- The project should have its own identity and not be a direct clone of an existing battle-royale game.
- Do not silently discard or replace previously established design requirements.

## Required work before engine selection
1. Inspect and inventory the repository and archived project files. Preserve them.
2. Research suitable existing engines, frameworks, starter projects, reusable assets, and complete open-source components.
3. Compare candidates against the actual requirements: Android export, mobile performance, anime/3D rendering, offline gameplay, local Wi-Fi multiplayer, tooling available from a phone/browser, licensing, cost, asset ecosystem, and long-term maintainability.
4. Clearly separate verified facts, estimates, trade-offs, and unknowns. Cite official documentation and licenses for external components.
5. Recommend a technology direction only after the comparison. Explain what can be reused and what would need to be built.
6. Keep the architecture as technology-neutral as practical until the owner approves a direction.

## Reuse and licensing
- Prefer mature, reusable, well-maintained resources over unnecessary custom implementations.
- Verify the exact license and permitted use for every codebase, asset pack, model, animation, audio pack, and plugin before recommending integration.
- Do not assume that "free", "open source", or publicly downloadable means unrestricted commercial use.
- Keep third-party notices and attribution requirements.

## Repository safety
- Preserve `main`, existing branches, scripts, project files, and ZIP archives. Do not delete or overwrite historical work.
- Work on a separate task branch for proposed changes. Do not commit to `main`.
- Do not upgrade engines, alter project settings, or add engine-specific packages as an assumed direction.
- Inspect files and references before editing. Keep changes focused and reversible.
- Never store credentials, API keys, signing secrets, or private tokens in the repository.

## Validation and reporting
- Never invent assets, scenes, test results, compilation results, build success, or device testing.
- Distinguish static source inspection from actual editor/runtime/device validation.
- Report concrete files, commits, sources, licenses, validation performed, limitations, and the next useful deliverable.
- Avoid planning-only churn. Research should produce a decision-ready comparison and a practical reuse shortlist, not a stack of repetitive documents.
