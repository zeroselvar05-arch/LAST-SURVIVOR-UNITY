extends Node3D

const BOT_SCRIPT = preload("res://scripts/battle_royale_bot_controller.gd")
const COMBATANT_SCRIPT = preload("res://scripts/battle_royale_combatant.gd")
const MATCH_FLOW_SCRIPT = preload("res://scripts/battle_royale_match_flow.gd")
const SAFE_ZONE_SCRIPT = preload("res://scripts/battle_royale_safe_zone.gd")
const LOOT_SCRIPT = preload("res://scripts/battle_royale_loot_pickup.gd")

var match_flow: Variant
var safe_zone: Variant
var combatants: Array[Node] = []
var safe_zone_visual: MeshInstance3D

func _ready() -> void:
    _build_environment()
    _build_arena()
    _spawn_bots()
    _spawn_loot()
    _start_match_session()

func _physics_process(delta: float) -> void:
    if safe_zone == null or match_flow == null or match_flow.phase == 4:
        return
    safe_zone.advance(delta)
    if match_flow.phase == 2 and match_flow.get_alive_count() <= 4:
        match_flow.enter_final_circle(4)
    for combatant in combatants:
        if not is_instance_valid(combatant) or bool(combatant.get("is_eliminated")):
            continue
        var actor := combatant.get_parent() as Node3D
        if actor != null:
            var zone_damage: float = safe_zone.get_damage_for_position(actor.global_position, delta)
            if zone_damage > 0.0:
                combatant.apply_damage(zone_damage, "safe_zone")

func _start_match_session() -> void:
    match_flow = MATCH_FLOW_SCRIPT.new()
    safe_zone = SAFE_ZONE_SCRIPT.new()
    safe_zone.configure(Vector3.ZERO, 84.0, 6.0)
    safe_zone.begin_shrink(24.0, 180.0)
    safe_zone.radius_changed.connect(_on_safe_zone_radius_changed)
    _create_safe_zone_visual(84.0)

    var player := get_node_or_null("Player")
    if player != null:
        _register_actor(player, "player")
    for bot in get_tree().get_nodes_in_group("battle_bots"):
        _register_actor(bot, str(bot.name))

    match_flow.begin_deployment()
    match_flow.begin_match()
    match_flow.alive_count_changed.connect(_on_alive_count_changed)
    match_flow.match_completed.connect(_on_match_completed)

func _create_safe_zone_visual(initial_radius: float) -> void:
    safe_zone_visual = MeshInstance3D.new()
    safe_zone_visual.name = "SafeZoneBoundary"
    safe_zone_visual.add_to_group("battle_safe_zone_visual")
    var ring := TorusMesh.new()
    ring.inner_radius = initial_radius - 0.55
    ring.outer_radius = initial_radius
    ring.rings = 96
    ring.ring_segments = 8
    safe_zone_visual.mesh = ring
    safe_zone_visual.position.y = 0.18
    var material := StandardMaterial3D.new()
    material.albedo_color = Color(0.16, 0.72, 0.91, 0.72)
    material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
    material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
    material.emission_enabled = true
    material.emission = Color(0.08, 0.42, 0.72)
    material.emission_energy_multiplier = 1.3
    safe_zone_visual.material_override = material
    add_child(safe_zone_visual)

func _on_safe_zone_radius_changed(current_radius: float) -> void:
    if safe_zone_visual == null or not is_instance_valid(safe_zone_visual):
        return
    var ring := safe_zone_visual.mesh as TorusMesh
    if ring == null:
        return
    ring.inner_radius = maxf(0.1, current_radius - 0.55)
    ring.outer_radius = current_radius
    safe_zone_visual.mesh = ring

func _register_actor(actor: Node, actor_id: String) -> void:
    var component := actor.get_node_or_null("Combatant")
    if component == null:
        return
    component.set("combatant_id", actor_id)
    if match_flow.register_combatant(actor_id):
        combatants.append(component)
        component.eliminated.connect(_on_combatant_eliminated)

func _on_combatant_eliminated(victim_id: String, attacker_id: String) -> void:
    match_flow.record_elimination(victim_id, attacker_id)
    _spawn_elimination_supply(victim_id)

func _spawn_elimination_supply(victim_id: String) -> void:
    var actor: Node3D = null
    for candidate in get_tree().get_nodes_in_group("battle_bots"):
        if candidate is Node3D and str(candidate.name) == victim_id:
            actor = candidate
            break
    if actor == null or not is_instance_valid(actor):
        return
    var pickup := Area3D.new()
    pickup.name = "EliminationSupply_%s" % victim_id
    pickup.set_script(LOOT_SCRIPT)
    var drop_type := BattleRoyaleLootPickup.LootType.AMMO if abs(victim_id.hash()) % 2 == 0 else BattleRoyaleLootPickup.LootType.SHIELD
    pickup.set("loot_type", drop_type)
    pickup.set("amount", 36.0 if drop_type == BattleRoyaleLootPickup.LootType.AMMO else 25.0)
    pickup.set("display_name", "ELIMINATION SUPPLY")
    pickup.global_position = actor.global_position + Vector3.UP * 0.65
    add_child(pickup)

func _on_alive_count_changed(alive_count: int) -> void:
    print("LAST SURVIVOR | Combatants alive: ", alive_count)

func _on_match_completed(winner_id: String) -> void:
    print("LAST SURVIVOR | Match complete. Winner: ", winner_id)

func _build_environment() -> void:
    var environment := Environment.new()
    environment.background_mode = Environment.BG_COLOR
    environment.background_color = Color(0.035, 0.065, 0.09)
    environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    environment.ambient_light_color = Color(0.63, 0.73, 0.82)
    environment.ambient_light_energy = 0.8
    environment.fog_enabled = true
    environment.fog_light_color = Color(0.48, 0.62, 0.54)
    environment.fog_density = 0.0018
    environment.fog_sky_affect = 0.25
    var world := WorldEnvironment.new()
    world.environment = environment
    add_child(world)
    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48.0, -28.0, 0.0)
    sun.light_energy = 1.3
    sun.shadow_enabled = true
    add_child(sun)

func _build_arena() -> void:
    var world_builder := Node3D.new()
    world_builder.name = "VerdantReachBattlefield"
    world_builder.set_script(preload("res://scripts/battle_royale_world_builder.gd"))
    add_child(world_builder)

func _add_box(node_name: String, position: Vector3, dimensions: Vector3, color: Color) -> void:
    var body := StaticBody3D.new()
    body.name = node_name
    body.position = position
    if node_name.begins_with("Cover_"):
        body.add_to_group("battle_cover")
    var mesh_instance := MeshInstance3D.new()
    var mesh := BoxMesh.new()
    mesh.size = dimensions
    mesh_instance.mesh = mesh
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.roughness = 0.92
    mesh_instance.material_override = material
    body.add_child(mesh_instance)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = dimensions
    collision.shape = shape
    body.add_child(collision)
    add_child(body)

func _spawn_bots() -> void:
    for index in range(5):
        var bot := CharacterBody3D.new()
        bot.name = "ArenaBot_%02d" % index
        bot.position = Vector3(-32.0 + float(index) * 16.0, 1.0, -38.0 if index % 2 == 0 else 38.0)
        bot.set_script(BOT_SCRIPT)
        bot.combatant_id = bot.name
        var capsule := CapsuleMesh.new()
        capsule.radius = 0.42
        capsule.height = 1.8
        var visual := MeshInstance3D.new()
        visual.name = "Visual"
        visual.mesh = capsule
        var material := StandardMaterial3D.new()
        material.albedo_color = [Color(0.75, 0.28, 0.25), Color(0.35, 0.55, 0.78), Color(0.73, 0.58, 0.25), Color(0.48, 0.35, 0.68), Color(0.25, 0.65, 0.48)][index]
        visual.material_override = material
        visual.visible = false
        bot.add_child(visual)
        var anime_visual := Node3D.new()
        anime_visual.name = "AnimeVisual"
        anime_visual.set_script(preload("res://scripts/anime_character_visual.gd"))
        bot.add_child(anime_visual)
        var bot_character_id: String = ["aerin", "rowan", "sora", "nami", "aerin"][index]
        anime_visual.set("character_id", bot_character_id)
        anime_visual.set_character_profile({"id": bot_character_id})
        var shape := CapsuleShape3D.new()
        shape.radius = 0.42
        shape.height = 1.8
        var collision := CollisionShape3D.new()
        collision.shape = shape
        bot.add_child(collision)
        var health := Node.new()
        health.name = "Combatant"
        health.set_script(COMBATANT_SCRIPT)
        health.set("combatant_id", bot.name)
        bot.add_child(health)
        var weapon := Node.new()
        weapon.name = "Weapon"
        weapon.set_script(preload("res://scripts/battle_royale_hitscan_weapon.gd"))
        bot.add_child(weapon)
        var inventory := Node.new()
        inventory.name = "Inventory"
        inventory.set_script(preload("res://scripts/battle_royale_weapon_inventory.gd"))
        bot.add_child(inventory)
        add_child(bot)

func _spawn_loot() -> void:
    var loot_points := [
        Vector3(-48.0, 1.0, -28.0), Vector3(-24.0, 1.0, 42.0),
        Vector3(22.0, 1.0, -44.0), Vector3(48.0, 1.0, 24.0),
        Vector3(-8.0, 1.0, -58.0), Vector3(8.0, 1.0, 58.0),
        Vector3(-58.0, 1.0, 8.0), Vector3(58.0, 1.0, -8.0),
        Vector3(-34.0, 1.0, 0.0), Vector3(34.0, 1.0, 0.0),
        Vector3(0.0, 1.0, -34.0), Vector3(0.0, 1.0, 34.0)
    ]
    var loot_types := [0, 2, 1, 2, 3, 2, 1, 2, 0, 3, 1, 2]
    for index in range(loot_points.size()):
        var pickup := Area3D.new()
        pickup.name = "Loot_%02d" % index
        pickup.set_script(LOOT_SCRIPT)
        pickup.set("loot_type", loot_types[index])
        pickup.set("amount", 35.0 if loot_types[index] != 2 else 48.0)
        var weapon_ids := {4: "smg", 9: "marksman"}
        var pickup_names := ["MED KIT", "SHIELD CELL", "AMMO", "WEAPON"]
        pickup.set("display_name", weapon_ids.get(index, pickup_names[loot_types[index]]))
        pickup.position = loot_points[index]
        add_child(pickup)
