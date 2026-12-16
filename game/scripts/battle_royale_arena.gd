extends Node3D

const BOT_SCRIPT = preload("res://scripts/battle_royale_bot_controller.gd")
const COMBATANT_SCRIPT = preload("res://scripts/battle_royale_combatant.gd")

func _ready() -> void:
    _build_environment()
    _build_arena()
    _spawn_bots()

func _build_environment() -> void:
    var environment := Environment.new()
    environment.background_mode = Environment.BG_COLOR
    environment.background_color = Color(0.035, 0.065, 0.09)
    environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    environment.ambient_light_color = Color(0.63, 0.73, 0.82)
    environment.ambient_light_energy = 0.8
    var world := WorldEnvironment.new()
    world.environment = environment
    add_child(world)
    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48.0, -28.0, 0.0)
    sun.light_energy = 1.3
    sun.shadow_enabled = true
    add_child(sun)

func _build_arena() -> void:
    _add_box("ArenaFloor", Vector3(0.0, -0.6, 0.0), Vector3(180.0, 1.0, 180.0), Color(0.12, 0.20, 0.19))
    for index in range(28):
        var angle := TAU * float(index) / 28.0
        var radius := 82.0
        var position := Vector3(cos(angle) * radius, 3.0, sin(angle) * radius)
        _add_box("OuterRuin_%02d" % index, position, Vector3(3.5, 6.0 + float(index % 3) * 2.0, 3.5), Color(0.31, 0.34, 0.32))
    for index in range(18):
        var angle := TAU * float(index) / 18.0
        var radius := 28.0 + float(index % 4) * 5.0
        var position := Vector3(cos(angle) * radius, 1.1, sin(angle) * radius)
        _add_box("Cover_%02d" % index, position, Vector3(5.0, 2.2, 4.0), Color(0.25, 0.31, 0.29))
    _add_box("CentralLandmark", Vector3(0.0, 5.0, -8.0), Vector3(14.0, 10.0, 8.0), Color(0.37, 0.42, 0.36))

func _add_box(node_name: String, position: Vector3, dimensions: Vector3, color: Color) -> void:
    var body := StaticBody3D.new()
    body.name = node_name
    body.position = position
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
        var capsule := CapsuleMesh.new()
        capsule.radius = 0.42
        capsule.height = 1.8
        var visual := MeshInstance3D.new()
        visual.name = "Visual"
        visual.mesh = capsule
        var material := StandardMaterial3D.new()
        material.albedo_color = [Color(0.75, 0.28, 0.25), Color(0.35, 0.55, 0.78), Color(0.73, 0.58, 0.25), Color(0.48, 0.35, 0.68), Color(0.25, 0.65, 0.48)][index]
        visual.material_override = material
        bot.add_child(visual)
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
        add_child(bot)
