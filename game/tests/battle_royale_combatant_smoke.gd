extends SceneTree

func _initialize() -> void:
    call_deferred("_run_tests")

func _run_tests() -> void:
    var health_script: Script = load("res://scripts/battle_royale_combatant.gd")
    if not _check(health_script != null, "Combatant health script must load"):
        return
    var combatant: Variant = health_script.new()
    combatant.combatant_id = "target"
    combatant.maximum_health = 100.0
    combatant.maximum_shield = 40.0
    root.add_child(combatant)
    await process_frame
    if not _check(is_equal_approx(combatant.current_health, 100.0), "Combatant should start at full health"):
        return
    if not _check(is_equal_approx(combatant.apply_damage(25.0, "player"), 25.0), "Damage should be applied to shield first"):
        return
    if not _check(is_equal_approx(combatant.current_shield, 15.0), "Shield should absorb incoming damage"):
        return
    if not _check(is_equal_approx(combatant.apply_damage(30.0, "player"), 30.0), "Remaining damage should pass to health"):
        return
    if not _check(is_equal_approx(combatant.current_health, 85.0) and is_equal_approx(combatant.current_shield, 0.0), "Health should receive overflow damage"):
        return
    if not _check(is_equal_approx(combatant.restore_health(50.0), 15.0), "Healing should clamp to maximum health"):
        return
    if not _check(is_equal_approx(combatant.restore_shield(20.0), 20.0), "Shield restoration should work independently"):
        return
    if not _check(is_equal_approx(combatant.apply_damage(200.0, "player"), 120.0), "Lethal damage should clamp to remaining pools"):
        return
    if not _check(combatant.is_eliminated, "Zero health should eliminate combatant"):
        return
    if not _check(is_equal_approx(combatant.apply_damage(10.0, "player"), 0.0), "Eliminated combatants must not take further damage"):
        return
    if not _check(is_equal_approx(combatant.apply_damage(-500.0, "player"), 0.0), "Negative damage must be ignored"):
        return
    if not _check(is_equal_approx(combatant.restore_health(-50.0), 0.0), "Negative healing must be ignored"):
        return
    if not _check(is_equal_approx(combatant.restore_shield(-50.0), 0.0), "Negative shield restoration must be ignored"):
        return
    combatant.reset_combatant()
    if not _check(not combatant.is_eliminated and is_equal_approx(combatant.current_health, 100.0) and is_equal_approx(combatant.current_shield, 40.0), "Reset should restore health and shield"):
        return
    print("PASS: combatant damage clamping, shield overflow, healing bounds, elimination, invalid values and reset")
    quit(0)

func _check(condition: bool, message: String) -> bool:
    if condition:
        return true
    push_error("FAIL: " + message)
    quit(1)
    return false
