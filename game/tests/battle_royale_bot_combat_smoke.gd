extends SceneTree

func _initialize() -> void:
    call_deferred("_run")

func _run() -> void:
    var bot := CharacterBody3D.new()
    bot.name = "AI_Fire_Test"
    bot.set_script(load("res://scripts/battle_royale_bot_controller.gd"))
    var bot_collision := CollisionShape3D.new()
    var bot_shape := CapsuleShape3D.new()
    bot_shape.radius = 0.42
    bot_shape.height = 1.8
    bot_collision.shape = bot_shape
    bot.add_child(bot_collision)
    var bot_combatant := Node.new()
    bot_combatant.name = "Combatant"
    bot_combatant.set_script(load("res://scripts/battle_royale_combatant.gd"))
    bot.add_child(bot_combatant)
    var bot_weapon := Node.new()
    bot_weapon.name = "Weapon"
    bot_weapon.set_script(load("res://scripts/battle_royale_hitscan_weapon.gd"))
    bot.add_child(bot_weapon)
    var bot_inventory := Node.new()
    bot_inventory.name = "Inventory"
    bot_inventory.set_script(load("res://scripts/battle_royale_weapon_inventory.gd"))
    bot.add_child(bot_inventory)
    bot.position = Vector3(0, 1, 0)

    var target := CharacterBody3D.new()
    target.name = "AI_Target_Test"
    var target_collision := CollisionShape3D.new()
    var target_shape := CapsuleShape3D.new()
    target_shape.radius = 0.5
    target_shape.height = 1.8
    target_collision.shape = target_shape
    target.add_child(target_collision)
    var target_combatant := Node.new()
    target_combatant.name = "Combatant"
    target_combatant.set_script(load("res://scripts/battle_royale_combatant.gd"))
    target.add_child(target_combatant)
    target.position = Vector3(0, 1, -8)

    root.add_child(bot)
    root.add_child(target)
    await physics_frame
    await process_frame
    bot.set("target", target)
    bot_weapon.set("spread_degrees", 0.0)
    bot_weapon.set("recoil_degrees", 0.0)
    await physics_frame
    bot._engage_target(0.016)
    await physics_frame

    if not _check(float(bot_weapon.get("ammo_in_magazine")) == 23.0, "AI firing should consume a magazine round"):
        return
    if not _check(float(target_combatant.get("current_shield")) + float(target_combatant.get("current_health")) < 150.0, "AI hitscan fire should damage the target through the weapon system"):
        return
    print("PASS: AI combatants fire hitscan weapons, consume ammunition, and apply target damage")
    quit(0)

func _check(condition: bool, message: String) -> bool:
    if condition:
        return true
    push_error("FAIL: " + message)
    quit(1)
    return false
