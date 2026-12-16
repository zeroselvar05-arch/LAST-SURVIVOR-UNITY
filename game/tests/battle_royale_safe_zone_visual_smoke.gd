extends SceneTree

const ARENA_SCENE = preload("res://scenes/battle_royale_arena.tscn")

func _initialize() -> void:
    call_deferred("_run")

func _run() -> void:
    var arena := ARENA_SCENE.instantiate()
    root.add_child(arena)
    await process_frame
    var boundary := arena.get_node_or_null("SafeZoneBoundary") as MeshInstance3D
    if not _check(boundary != null, "Arena should create a visible safe-zone boundary"):
        return
    var ring := boundary.mesh as TorusMesh
    if not _check(ring != null and ring.outer_radius <= 84.0 and ring.outer_radius > 83.0, "Safe-zone ring should start at the configured radius"):
        return
    var zone: Variant = arena.get("safe_zone")
    zone.advance(90.0)
    await process_frame
    ring = boundary.mesh as TorusMesh
    if not _check(ring.outer_radius < 84.0 and ring.outer_radius > 24.0, "Safe-zone visual should shrink with the gameplay zone"):
        return
    print("PASS: Battle Royale safe-zone visual follows the live shrinking zone")
    quit(0)

func _check(condition: bool, message: String) -> bool:
    if condition:
        return true
    push_error("FAIL: " + message)
    quit(1)
    return false
