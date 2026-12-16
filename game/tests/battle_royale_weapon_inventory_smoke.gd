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
    weapon.set("reload_duration", 0.5)
    if not _check(weapon.begin_reload(), "Active SMG should begin reloading before switch test"):
        return
    if not _check(inventory.switch_weapon(), "Weapon switching should succeed"):
        return
    if not _check(inventory.get_active_weapon_id() == "assault_rifle", "Switching should return to the rifle"):
        return
    if not _check(not bool(weapon.get("_is_reloading")), "Switching weapons must cancel the outgoing weapon reload"):
        return
    await create_timer(0.6).timeout
    if not _check(int(weapon.get("ammo_in_magazine")) == 24, "An outgoing reload timer must not mutate the newly equipped rifle"):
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
    var shotgun_actor := CharacterBody3D.new()
    shotgun_actor.name = "ShotgunProfileTest"
    root.add_child(shotgun_actor)
    var shotgun_weapon: Node = weapon_script.new()
    shotgun_weapon.name = "Weapon"
    shotgun_actor.add_child(shotgun_weapon)
    var shotgun_inventory: Node = inventory_script.new()
    shotgun_inventory.name = "Inventory"
    shotgun_actor.add_child(shotgun_inventory)
    await process_frame
    if not _check(shotgun_inventory.pickup_weapon("shotgun"), "Shotgun profile should be equipable"):
        return
    if not _check(int(shotgun_weapon.get("pellet_count")) == 8, "Shotgun should fire eight pellets per shell"):
        return
    if not _check(str(shotgun_weapon.get("trigger_mode")) == "pump_action", "Shotgun should use pump-action trigger behavior"):
        return
    if not _check(float(shotgun_weapon.get("spread_degrees")) > 5.0, "Shotgun should have a wide pellet spread"):
        return
    var pickup: Node = loot_script.new()
    pickup.set("loot_type", 3)
    pickup.set("display_name", "shotgun")
    if not _check(not pickup.apply_to(actor), "Full inventory should reject a weapon pickup"):
        return
    var bot := CharacterBody3D.new()
    bot.name = "LootTestBot"
    bot.add_to_group("battle_bots")
    root.add_child(bot)
    var combatant_script: Script = load("res://scripts/battle_royale_combatant.gd")
    var bot_combatant: Node = combatant_script.new()
    bot_combatant.name = "Combatant"
    bot.add_child(bot_combatant)
    var bot_weapon: Node = weapon_script.new()
    bot_weapon.name = "Weapon"
    bot.add_child(bot_weapon)
    var bot_inventory: Node = inventory_script.new()
    bot_inventory.name = "Inventory"
    bot.add_child(bot_inventory)
    await process_frame
    bot_combatant.apply_damage(20.0, "test")
    var shield_pickup: Node = loot_script.new()
    shield_pickup.set("loot_type", 1)
    shield_pickup.set("amount", 15.0)
    root.add_child(shield_pickup)
    await process_frame
    if not _check(shield_pickup.apply_to(bot), "AI combatants should collect shield supplies"):
        return
    if not _check(float(bot_combatant.get("current_shield")) == 45.0, "AI shield supply should restore shield"):
        return
    var bot_weapon_pickup: Node = loot_script.new()
    bot_weapon_pickup.set("loot_type", 3)
    bot_weapon_pickup.set("display_name", "smg")
    root.add_child(bot_weapon_pickup)
    await process_frame
    if not _check(bot_weapon_pickup.apply_to(bot), "AI combatants should collect weapon pickups"):
        return
    if not _check(bot_inventory.get_active_weapon_id() == "smg", "AI weapon pickup should equip the new weapon"):
        return
    var bot_ammo_pickup: Node = loot_script.new()
    bot_ammo_pickup.set("loot_type", 2)
    bot_ammo_pickup.set("amount", 20.0)
    root.add_child(bot_ammo_pickup)
    await process_frame
    bot_weapon.set("reserve_ammo", 150)
    var reserve_before := int(bot_weapon.get("reserve_ammo"))
    if not _check(bot_ammo_pickup.apply_to(bot), "AI combatants should collect ammunition"):
        return
    if not _check(int(bot_weapon.get("reserve_ammo")) == reserve_before + 20, "AI ammo supply should update active weapon reserve"):
        return
    print("PASS: player and AI loot collection, weapon profiles, switching, ammo persistence, and pickup limits")
    quit(0)

func _check(condition: bool, message: String) -> bool:
    if condition:
        return true
    push_error("FAIL: " + message)
    quit(1)
    return false
