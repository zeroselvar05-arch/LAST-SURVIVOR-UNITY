extends SceneTree

func _initialize() -> void:
    call_deferred("_run_tests")

func _run_tests() -> void:
    var actor := CharacterBody3D.new()
    actor.name = "Player"
    actor.add_to_group("player")
    root.add_child(actor)
    var weapon_script: Script = load("res://scripts/battle_royale_hitscan_weapon.gd")
    var inventory_script: Script = load("res://scripts/battle_royale_weapon_inventory.gd")
    var loot_script: Script = load("res://scripts/battle_royale_loot_pickup.gd")
    if not _check(weapon_script != null and inventory_script != null and loot_script != null, "Inventory dependencies must load"):
        return
    var weapon: Node = weapon_script.new()
    weapon.name = "Weapon"
    actor.add_child(weapon)
    var inventory: Node = inventory_script.new()
    inventory.name = "Inventory"
    actor.add_child(inventory)
    await process_frame
    if not _check(inventory.get_active_weapon_id() == "assault_rifle", "Assault rifle should be the default weapon"):
        return
    if not _check(inventory.pickup_weapon("smg"), "Second weapon should fit in inventory"):
        return
    if not _check(inventory.get_active_weapon_id() == "smg", "New weapon should become active"):
        return
    if not _check(float(weapon.get("damage")) == 15.0, "SMG profile should apply its damage"):
        return
    weapon.set("ammo_in_magazine", 17)
    weapon.set("reserve_ammo", 93)
    if not _check(inventory.switch_weapon(), "Weapon switching should succeed"):
        return
    if not _check(inventory.get_active_weapon_id() == "assault_rifle", "Switching should return to the rifle"):
        return
    if not _check(int(weapon.get("ammo_in_magazine")) == 24, "Rifle magazine state should be preserved"):
        return
    if not _check(inventory.switch_weapon(), "Switching back to SMG should succeed"):
        return
    if not _check(int(weapon.get("ammo_in_magazine")) == 17 and int(weapon.get("reserve_ammo")) == 93, "SMG ammo state should be preserved"):
        return
    if not _check(not inventory.pickup_weapon("marksman"), "Full inventory should reject a third weapon"):
        return
    if not _check(not inventory.pickup_weapon("smg"), "Duplicate weapon should be rejected"):
        return
    if not _check(inventory.add_ammo(100) > 0, "Ammo pickups should work through inventory"):
        return
    var pickup: Node = loot_script.new()
    pickup.set("loot_type", 3)
    pickup.set("display_name", "shotgun")
    if not _check(not pickup.apply_to(actor), "Full inventory should reject a weapon pickup"):
        return
    print("PASS: weapon inventory, weapon profiles, switching, per-weapon ammo persistence, and pickup limits")
    quit(0)

func _check(condition: bool, message: String) -> bool:
    if condition:
        return true
    push_error("FAIL: " + message)
    quit(1)
    return false
