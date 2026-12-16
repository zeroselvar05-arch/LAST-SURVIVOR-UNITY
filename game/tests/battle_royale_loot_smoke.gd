extends SceneTree

func _initialize() -> void:
    call_deferred("_run_tests")

func _run_tests() -> void:
    var actor := CharacterBody3D.new()
    actor.name = "Player"
    actor.add_to_group("player")
    root.add_child(actor)

    var combatant_script: Script = load("res://scripts/battle_royale_combatant.gd")
    var weapon_script: Script = load("res://scripts/battle_royale_hitscan_weapon.gd")
    var loot_script: Script = load("res://scripts/battle_royale_loot_pickup.gd")
    if not _check(combatant_script != null and weapon_script != null and loot_script != null, "Loot dependencies must load"):
        return

    var combatant: Node = combatant_script.new()
    combatant.name = "Combatant"
    actor.add_child(combatant)
    var weapon: Node = weapon_script.new()
    weapon.name = "Weapon"
    actor.add_child(weapon)
    await process_frame

    combatant.apply_damage(60.0, "test")
    var medkit: Node = loot_script.new()
    medkit.set("loot_type", 0)
    medkit.set("amount", 30.0)
    if not _check(medkit.apply_to(actor), "Med kit should restore missing health"):
        return
    if not _check(is_equal_approx(combatant.current_health, 100.0), "Med kit should clamp at maximum health"):
        return
    if not _check(not medkit.apply_to(actor), "Collected med kit must not be applied twice"):
        return

    combatant.apply_damage(20.0, "test")
    var shield_cell: Node = loot_script.new()
    shield_cell.set("loot_type", 1)
    shield_cell.set("amount", 60.0)
    if not _check(shield_cell.apply_to(actor), "Shield cell should restore missing shield"):
        return
    if not _check(is_equal_approx(combatant.current_shield, 50.0), "Shield cell should clamp at maximum shield"):
        return

    weapon.set("reserve_ammo", 230)
    var ammo_crate: Node = loot_script.new()
    ammo_crate.set("loot_type", 2)
    ammo_crate.set("amount", 48.0)
    if not _check(ammo_crate.apply_to(actor), "Ammo crate should add reserve ammo"):
        return
    if not _check(int(weapon.get("reserve_ammo")) == 240, "Ammo pickup must respect reserve capacity"):
        return

    var topup_medkit: Node = loot_script.new()
    topup_medkit.set("loot_type", 0)
    topup_medkit.set("amount", 25.0)
    if not _check(topup_medkit.apply_to(actor), "Med kit should restore health lost after shield test"):
        return

    var full_medkit: Node = loot_script.new()
    full_medkit.set("loot_type", 0)
    full_medkit.set("amount", 25.0)
    if not _check(not full_medkit.apply_to(actor), "Full health must not consume an unnecessary med kit"):
        return

    print("PASS: Battle Royale loot collection, healing, shield restoration, ammo capacity, and duplicate protection")
    quit(0)

func _check(condition: bool, message: String) -> bool:
    if condition:
        return true
    push_error("FAIL: " + message)
    quit(1)
    return false
