# LAST SURVIVOR — Engine Decision Framework

Status: **No engine selected.** This document defines how candidates will be compared; it does not approve or install an engine.

## Non-negotiable project constraints

- Android is the first delivery target; an installable APK is a required release output.
- The project must remain engine-neutral until the owner approves a documented comparison.
- The current working environment is an Android phone and browser-based services; do not assume access to a desktop computer or paid build service.
- The intended game is a stylized 3D anime experience, not a 2D-only game.
- Offline solo play is a core requirement.
- Local multiplayer over a Wi-Fi hotspot is a desired capability, but it must be proven with a small technical validation before being promised.
- Reuse suitable, legally cleared resources where possible, while preserving a coherent original art direction.
- A complete game is the target. A prototype or vertical slice is a validation stage, not the final deliverable.

## Candidate evaluation gates

Every candidate must be evaluated against the same evidence checklist:

1. **Android delivery:** documented Android export path, APK/AAB output, signing process, supported Android versions, and whether the workflow can realistically be operated from the available phone/browser setup.
2. **3D capability:** real-time 3D rendering, animation rigs, skeletal animation, materials, lighting, camera control, and support for stylized rendering.
3. **Mobile performance:** profiling tools, texture and mesh optimization, memory controls, level-of-detail support, and practical testing on representative Android hardware.
4. **Offline operation:** ability to package required content locally and run the core solo experience without an internet connection.
5. **Local networking:** documented LAN discovery and networking support, with a test plan for devices connected to the same hotspot. Do not assume hotspot multiplayer works until tested on real devices.
6. **Asset pipeline:** import support for common exchange formats such as glTF and/or FBX, animation retargeting, and a repeatable asset validation process.
7. **Development workflow:** editor availability, browser/remote workflow options, source control support, automated builds, and recovery from interrupted sessions.
8. **Cost and ownership:** license terms, royalties or revenue thresholds, paid features, account requirements, and whether the project can be maintained without a bank card.
9. **Community and maintenance:** official documentation, release cadence, Android-specific issue history, and availability of reusable learning resources.
10. **Exit risk:** how difficult it would be to move project data and assets elsewhere if the candidate becomes unsuitable.

## Scoring method

Score each criterion from 0 to 5:

- 0 — unsupported or incompatible
- 1 — major blocker
- 2 — weak; significant workaround required
- 3 — workable with known limitations
- 4 — strong documented support
- 5 — verified in a practical test

A score must include a source link or a recorded test result. Unknown is not a passing score: mark it **unverified** rather than guessing.

Suggested weights (total 100):

| Criterion | Weight |
|---|---:|
| Android export and phone/browser workflow | 20 |
| 3D rendering and animation capability | 15 |
| Android performance and profiling | 15 |
| Offline solo play | 10 |
| Local hotspot networking | 10 |
| Asset pipeline | 10 |
| Cost, license, and ownership | 10 |
| Maintenance and exit risk | 10 |

Weighted score = sum of (criterion score ÷ 5 × criterion weight). A candidate cannot be selected solely because it has the highest score; it must also pass the mandatory Android delivery, 3D, offline, and cost gates.

## Validation stages before selection

1. Gather official documentation for each candidate and record exact version and license.
2. Verify that the project can be created, edited, saved, and recovered through the actual available browser/phone workflow.
3. Produce a minimal Android export test using only neutral placeholder content.
4. Test a representative 3D scene and animated character on an Android device.
5. Test offline launch and local-network connectivity separately.
6. Record APK size, install success, memory use, frame stability, and any device-specific failures.
7. Compare results and present the evidence before selecting an engine.

## Decision record template

For each candidate, record:

- Candidate and exact version:
- Official license:
- Android export documentation:
- Phone/browser workflow evidence:
- 3D and animation evidence:
- Offline test result:
- Hotspot/LAN test result:
- Android performance test result:
- Estimated recurring cost:
- Known blockers:
- Weighted score:
- Decision: candidate | rejected | selected
- Decision date and evidence links:

**Current decision: OPEN.** No engine has been selected, installed, or treated as the project's permanent foundation by this framework.
