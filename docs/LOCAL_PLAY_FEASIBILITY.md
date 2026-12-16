# Local Play Feasibility — LAST SURVIVOR

Research date: 2026-12-16  
Status: **technically plausible at the engine API level; not validated on Android hotspot devices**.

## 1. User-facing goal

Allow nearby players to join a shared session using a common Wi-Fi network or one phone's hotspot, without requiring an external game server or internet access.

This remains an optional feature. The offline solo game must be complete and independent.

## 2. What the official Godot documentation confirms

- Godot's high-level multiplayer API supports ENet, WebRTC, and WebSocket peer implementations.
- The official guide explains that clients on the same LAN can connect to a host using its internal network address.
- The guide states that Android exports must include the Android INTERNET permission for network communication.
- Official documentation: https://docs.godotengine.org/en/stable/tutorials/networking/high_level_multiplayer.html

This confirms that Godot exposes general LAN-capable networking APIs. It does **not** prove that every Android hotspot configuration will permit device-to-device traffic or that automatic host discovery is available without additional work.

## 3. Unknowns that must remain explicit

| Question | Current evidence |
|---|---|
| Can a phone host a session? | Engine API supports server/client roles; Android hotspot behavior unverified |
| Can another phone join over the hotspot? | LAN connectivity is documented; actual hotspot-to-client test still required |
| Does discovery work automatically? | Not established; a discovery mechanism or manual join fallback would be needed |
| Does it work with no internet service? | LAN architecture can be independent of internet, but real device behavior is unverified |
| What happens if the host leaves? | Product behavior not decided |
| How many devices can be supported? | Unknown; do not promise a player count |
| Is synchronization stable on low-end phones? | Unknown; requires profiling and repeated tests |

## 4. Proposed architecture boundary

If local play passes a practical test, keep it behind a separate session layer:

- **Solo mode:** runs locally and does not initialize networking.
- **Local session host:** owns session setup and authoritative session state.
- **Joining device:** receives the session description and synchronizes only the data needed for the current session.
- **Discovery/join flow:** remains replaceable; automatic discovery is not a requirement until proven.
- **Disconnect handling:** clearly reports host departure, peer departure, connection failure, and session closure.
- **Save boundary:** solo progression remains stored locally; temporary local-session state must not corrupt the solo save.

This is a design boundary, not an implementation specification or guarantee.

## 5. Validation plan — deferred until a suitable build exists

To avoid interrupting production with repeated phone tests, perform this as one contained milestone when a neutral build is ready:

1. Use two Android devices connected to the same hotspot.
2. Verify that both devices can reach the local session host.
3. Verify joining, leaving, and clean session shutdown.
4. Repeat with internet access disabled while the hotspot remains active.
5. Test host departure and temporary connection loss.
6. Repeat on a lower-spec device and record stability.
7. Record Android version, device model, network mode, and result for reproducibility.

A single successful connection is not enough to declare the feature production-ready.

## 6. Decision

**Keep local hotspot play as a planned optional capability, not a promised launch feature.** Godot's documented LAN networking API makes it worth testing if Godot is selected, but Android hotspot compatibility and discovery remain open. Offline solo play remains the guaranteed design target.

## Evidence

- Godot high-level multiplayer documentation: https://docs.godotengine.org/en/stable/tutorials/networking/high_level_multiplayer.html
- Godot save-game documentation: https://docs.godotengine.org/en/stable/tutorials/io/saving_games.html
- Godot persistent data paths: https://docs.godotengine.org/en/stable/tutorials/io/data_paths.html
