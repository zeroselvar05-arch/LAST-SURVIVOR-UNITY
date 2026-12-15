# LAST SURVIVOR — Product and Technology Brief

**Status:** Product direction in progress; technology selection intentionally open.  
**Authority:** This brief records the owner's product requirements. It does not approve a specific engine.

## 1. Product identity
An original 3D anime-styled fantasy battle/adventure game with its own world, characters, visual identity, and gameplay identity. Character art direction is anime, not realistic human likenesses. It should not be a direct clone of Free Fire or another existing title.

## 2. Experience requirements
- A large connected fantasy world built from distinct realms/regions with recognizable visual identities.
- Characters with individual abilities, backstories, motivations, and details.
- Offline single-player capability is a core requirement.
- Local multiplayer over a Wi-Fi hotspot is a desired feature to investigate, not a guaranteed feature.
- Android is a priority target.
- The game should feel cohesive and polished; avoid presenting disconnected scripts or primitive placeholders as a finished game.
- Story and world lore should meaningfully support the characters, places, and progression.

## 3. Technology decision — OPEN
No engine, framework, programming language, rendering pipeline, or networking stack has been approved by the owner.

The existing repository contains a Unity prototype and Unity-specific files. These are candidate legacy materials to inspect and preserve, not a binding technology decision. The repository name also does not constitute approval.

## 4. Required technology research
Compare realistic candidates using these criteria:
1. Android export and practical APK/AAB build route.
2. Performance on a range of Android devices and memory constraints.
3. 3D anime rendering, animation, lighting, effects, and character pipeline.
4. Offline gameplay and local save data.
5. Local Wi-Fi/hotspot multiplayer support, limitations, and implementation complexity.
6. Browser/phone-based development feasibility and availability of hosted build tools.
7. Cost, licensing, source availability, commercial-use rights, and vendor lock-in.
8. Asset ecosystem, starter projects, plugins, sample games, and reusable systems.
9. Long-term maintainability and suitability for the intended scale.

Include official sources, exact license links, known limitations, and confidence levels. Do not rank candidates based on marketing claims alone.

## 5. Reuse-first policy
Search for mature engines, starter projects, sample scenes, character controllers, camera systems, mobile controls, animation systems, environment kits, UI kits, save systems, and local networking examples. Reuse only after checking maintenance status, compatibility, attribution, and license terms. Prefer integration over rebuilding common systems.

## 6. Delivery sequence
- First: recover and inventory existing project/archive contents.
- Second: produce a source-backed engine/technology comparison and reuse shortlist.
- Third: recommend a stack and explain trade-offs; keep the decision open until the owner chooses.
- Fourth: create a cohesive playable vertical slice after the technology direction is settled.
- Fifth: expand world, characters, story, and systems.
- Sixth: investigate local multiplayer after the offline foundation is stable.
- Final: package and validate the Android release. Do not claim a build or device test until actually performed.

## 7. Non-negotiable integrity rules
- Preserve existing branches and archives.
- Never silently change product requirements.
- Never claim compilation, runtime validation, APK export, or device testing without evidence.
- Clearly label facts, assumptions, recommendations, and unresolved questions.
- Do not create engine-specific implementation work while the technology choice remains open.
