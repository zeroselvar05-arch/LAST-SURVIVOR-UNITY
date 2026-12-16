extends SceneTree

func _initialize() -> void:
    call_deferred("_run_tests")

func _run_tests() -> void:
    var zone_script: Script = load("res://scripts/battle_royale_safe_zone.gd")
    if not _check(zone_script != null, "Safe-zone script must load"):
        return
    var zone: Variant = zone_script.new()
    if not _check(not zone.configure(Vector3.ZERO, 0.0, 5.0), "Zone must reject a zero starting radius"):
        return
    if not _check(zone.configure(Vector3.ZERO, 100.0, 12.0), "Zone should accept valid configuration"):
        return
    if not _check(zone.is_position_safe(Vector3(60.0, 900.0, 0.0)), "Safe-zone checks should ignore vertical height"):
        return
    if not _check(not zone.is_position_safe(Vector3(101.0, 0.0, 0.0)), "Position outside radius should be unsafe"):
        return
    if not _check(is_equal_approx(zone.get_damage_for_position(Vector3(101.0, 0.0, 0.0), 0.5), 6.0), "Outside damage should scale with elapsed time"):
        return
    if not _check(is_equal_approx(zone.get_damage_for_position(Vector3.ZERO, 1.0), 0.0), "Safe positions should take no zone damage"):
        return
    if not _check(not zone.begin_shrink(110.0, 10.0), "Zone must reject expansion as a shrink phase"):
        return
    if not _check(not zone.begin_shrink(40.0, 0.0), "Zone must reject a zero-duration shrink"):
        return
    if not _check(zone.begin_shrink(40.0, 10.0), "Zone should begin a valid shrink phase"):
        return
    if not _check(not zone.begin_shrink(20.0, 5.0), "Overlapping shrink phases must be rejected"):
        return
    zone.advance(5.0)
    if not _check(is_equal_approx(zone.current_radius, 70.0), "Halfway shrink should interpolate to the midpoint"):
        return
    zone.advance(5.0)
    if not _check(is_equal_approx(zone.current_radius, 40.0), "Completed shrink should reach the exact target radius"):
        return
    if not _check(not zone.is_shrinking and zone.phase_index == 1, "Completed shrink should close its phase"):
        return
    print("PASS: Battle Royale safe-zone configuration, bounds, damage, shrink timing, and phase tests")
    quit(0)

func _check(condition: bool, message: String) -> bool:
    if condition:
        return true
    push_error("FAIL: " + message)
    quit(1)
    return false
