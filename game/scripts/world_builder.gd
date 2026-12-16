extends Node3D

const DISCOVERY_SCRIPT = preload("res://scripts/discovery_marker.gd")
const NPC_SCRIPT = preload("res://scripts/npc_interaction.gd")
const QUEST_SEQUENCE_SCRIPT = preload("res://scripts/quest_sequence_interactable.gd")
const CANOPY_LENS_SCRIPT = preload("res://scripts/canopy_lens_puzzle.gd")
const SHRINE_SYMBOL_SCRIPT = preload("res://scripts/shrine_symbol_puzzle.gd")
const BASIN_ROUTE_SCRIPT = preload("res://scripts/basin_route_puzzle.gd")
const GREAT_ROOT_SCRIPT = preload("res://scripts/great_root_puzzle.gd")
const PUZZLE_PAD_SCRIPT = preload("res://scripts/puzzle_pad.gd")

const FOREST_DARK := Color(0.10, 0.22, 0.17)
const FOREST_LIGHT := Color(0.20, 0.39, 0.27)
const STONE := Color(0.52, 0.49, 0.39)
const STONE_LIGHT := Color(0.69, 0.65, 0.51)
const WATER := Color(0.08, 0.48, 0.56)
const TURQUOISE := Color(0.18, 0.76, 0.78)
const GOLD := Color(0.92, 0.72, 0.32)

func _ready() -> void:
    _create_environment()
    _create_ground()
    _create_river()
    _create_trees()
    _load_landmarks()
    _create_tavi()
    _create_elin()

func _create_environment() -> void:
    var environment := Environment.new()
    var sky := Sky.new()
    var sky_material := ProceduralSkyMaterial.new()
    sky_material.sky_top_color = Color(0.12, 0.28, 0.39)
    sky_material.sky_horizon_color = Color(0.62, 0.78, 0.77)
    sky_material.ground_bottom_color = Color(0.055, 0.12, 0.105)
    sky_material.ground_horizon_color = Color(0.28, 0.42, 0.34)
    sky_material.sun_angle_max = 18.0
    sky.sky_material = sky_material
    environment.background_mode = Environment.BG_SKY
    environment.sky = sky
    environment.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
    environment.ambient_light_energy = 0.82
    environment.reflected_light_source = Environment.REFLECTION_SOURCE_SKY
    environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
    environment.tonemap_exposure = 1.05
    environment.tonemap_white = 5.0
    environment.fog_enabled = true
    environment.fog_light_color = Color(0.55, 0.72, 0.69)
    environment.fog_density = 0.006
    environment.fog_sky_affect = 0.7
    environment.glow_enabled = true
    environment.glow_intensity = 0.42
    environment.glow_strength = 0.55
    environment.glow_bloom = 0.08
    var world_environment := WorldEnvironment.new()
    world_environment.environment = environment
    add_child(world_environment)

    var sun := DirectionalLight3D.new()
    sun.rotation = Vector3(deg_to_rad(-48.0), deg_to_rad(-32.0), 0.0)
    sun.light_color = Color(1.0, 0.88, 0.72)
    sun.light_energy = 1.15
    sun.shadow_enabled = true
    sun.directional_shadow_max_distance = 85.0
    add_child(sun)

func _create_ground() -> void:
    var ground := StaticBody3D.new()
    ground.name = "ForestFloor"
    ground.position.y = -0.55
    var ground_mesh := BoxMesh.new()
    ground_mesh.size = Vector3(120.0, 1.0, 120.0)
    _add_mesh(ground, ground_mesh, _material(FOREST_DARK), Vector3.ZERO)

    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = Vector3(120.0, 1.0, 120.0)
    collision.shape = shape
    ground.add_child(collision)
    add_child(ground)

func _create_river() -> void:
    var river_mesh := BoxMesh.new()
    river_mesh.size = Vector3(10.0, 0.08, 82.0)
    _add_mesh(self, river_mesh, _material(WATER), Vector3(0.0, 0.02, -2.0))

    var bridge_mesh := BoxMesh.new()
    bridge_mesh.size = Vector3(14.0, 0.55, 6.0)
    _add_mesh(self, bridge_mesh, _material(STONE_LIGHT), Vector3(0.0, 0.30, -2.0))

    for x in [-6.0, 6.0]:
        _add_mesh(self, _cylinder_mesh(0.55, 2.0), _material(STONE), Vector3(x, 1.0, -2.0))

func _create_trees() -> void:
    var positions: Array[Vector3] = [
        Vector3(-42, 0, -42), Vector3(-28, 0, -46), Vector3(24, 0, -48),
        Vector3(43, 0, -34), Vector3(-47, 0, -12), Vector3(47, 0, 8),
        Vector3(-44, 0, 30), Vector3(-26, 0, 45), Vector3(18, 0, 46),
        Vector3(43, 0, 38), Vector3(-18, 0, -12), Vector3(18, 0, 12)
    ]
    for index in range(positions.size()):
        _add_tree(positions[index], 1.0 + float(index % 3) * 0.18)

func _add_tree(origin: Vector3, scale_value: float) -> void:
    var bark := _material(Color(0.25, 0.19, 0.13))
    bark.roughness = 1.0
    var trunk := _cylinder_mesh(0.48 * scale_value, 6.8 * scale_value)
    _add_mesh(self, trunk, bark, origin + Vector3(0, 3.4 * scale_value, 0))
    for branch_index in range(3):
        var side := -1.0 if branch_index % 2 == 0 else 1.0
        var branch := _cylinder_mesh(0.18 * scale_value, 3.1 * scale_value)
        _add_mesh(self, branch, bark, origin + Vector3(side * 1.0 * scale_value, (4.2 + branch_index * 0.65) * scale_value, 0.0), Vector3(0, 0, deg_to_rad(-side * 38.0)))
    var crown_colors := [
        Color(0.10, 0.31, 0.20),
        Color(0.14, 0.39, 0.24),
        Color(0.22, 0.47, 0.29)
    ]
    for crown_index in range(3):
        var crown := SphereMesh.new()
        crown.radius = (2.5 - crown_index * 0.18) * scale_value
        crown.height = 4.6 * scale_value
        crown.radial_segments = 12
        crown.rings = 7
        var foliage := _material(crown_colors[crown_index])
        foliage.roughness = 0.94
        var offset := Vector3(
            sin(float(crown_index) * 2.1) * 1.25 * scale_value,
            (5.6 + crown_index * 0.7) * scale_value,
            cos(float(crown_index) * 2.1) * 1.15 * scale_value
        )
        _add_mesh(self, crown, foliage, origin + offset)
    for fern_index in range(4):
        var angle := TAU * float(fern_index) / 4.0
        _add_fern(origin + Vector3(cos(angle) * 2.2, 0.0, sin(angle) * 2.2), scale_value * 0.75)

func _add_fern(origin: Vector3, scale_value: float) -> void:
    var stem_material := _material(Color(0.16, 0.32, 0.18))
    var leaf_material := _material(Color(0.27, 0.52, 0.27))
    for leaf_index in range(5):
        var angle := TAU * float(leaf_index) / 5.0
        var leaf := _sphere_mesh(0.48 * scale_value)
        leaf.radius = 0.48 * scale_value
        leaf.height = 0.16 * scale_value
        _add_mesh(self, leaf, leaf_material,
            origin + Vector3(cos(angle) * 0.62 * scale_value, 0.28 * scale_value, sin(angle) * 0.62 * scale_value),
            Vector3(deg_to_rad(18.0), angle, deg_to_rad(22.0)))
    _add_mesh(self, _cylinder_mesh(0.055 * scale_value, 0.85 * scale_value),
        stem_material, origin + Vector3(0, 0.4 * scale_value, 0))

func _load_landmarks() -> void:
    var file := FileAccess.open("res://data/verdant_reach.json", FileAccess.READ)
    if file == null:
        push_error("Could not open Verdant Reach content data.")
        return
    var data = JSON.parse_string(file.get_as_text())
    if typeof(data) != TYPE_DICTIONARY:
        push_error("Verdant Reach content data is invalid.")
        return
    var region: Dictionary = data.get("region", {})
    var landmarks: Array = region.get("landmarks", [])
    for item in landmarks:
        if typeof(item) != TYPE_DICTIONARY:
            continue
        var marker_id := str(item.get("id", ""))
        var marker_name := str(item.get("name", "Unknown Waymark"))
        var discovery_text := str(item.get("discovery", "A new location has been recorded."))
        _build_landmark(marker_id, marker_name, discovery_text, _landmark_position(marker_id))

func _landmark_position(marker_id: String) -> Vector3:
    match marker_id:
        "riverglass_crossing":
            return Vector3(0, 0, -2)
        "canopy_observatory":
            return Vector3(-28, 0, -28)
        "forgotten_shrine":
            return Vector3(28, 0, -24)
        "mistfall_basin":
            return Vector3(28, 0, 28)
        "great_root":
            return Vector3(0, 0, -48)
        _:
            return Vector3.ZERO

func _build_landmark(marker_id: String, marker_name: String, discovery_text: String, origin: Vector3) -> void:
    var landmark := Node3D.new()
    landmark.name = marker_id
    landmark.position = origin
    add_child(landmark)

    match marker_id:
        "riverglass_crossing":
            _add_mesh(landmark, _box_mesh(Vector3(9, 0.5, 7)), _material(STONE_LIGHT), Vector3(0, 0.25, 0))
            for x in [-4.0, 4.0]:
                _add_mesh(landmark, _cylinder_mesh(0.45, 3.0), _material(STONE), Vector3(x, 1.5, -1.0))
            _add_mesh(landmark, _sphere_mesh(0.9), _glow_material(TURQUOISE), Vector3(0, 2.3, 0))
        "canopy_observatory":
            _add_mesh(landmark, _cylinder_mesh(3.0, 10.0), _material(STONE), Vector3(0, 5.0, 0))
            _add_mesh(landmark, _cylinder_mesh(5.0, 1.0), _material(STONE_LIGHT), Vector3(0, 9.5, 0))
            _add_mesh(landmark, _cylinder_mesh(3.8, 2.2, 0.5), _material(GOLD), Vector3(0, 11.1, 0))
            _add_mesh(landmark, _sphere_mesh(0.8), _glow_material(GOLD), Vector3(0, 13.0, 0))
        "forgotten_shrine":
            _add_mesh(landmark, _box_mesh(Vector3(14, 0.8, 10)), _material(STONE_LIGHT), Vector3(0, 0.4, 0))
            for x in [-5.0, 5.0]:
                for z in [-3.0, 3.0]:
                    _add_mesh(landmark, _cylinder_mesh(0.55, 5.0), _material(STONE), Vector3(x, 2.9, z))
            _add_mesh(landmark, _box_mesh(Vector3(13, 0.8, 9)), _material(STONE), Vector3(0, 5.6, 0))
            _add_mesh(landmark, _sphere_mesh(0.85), _glow_material(Color(0.68, 0.52, 0.92)), Vector3(0, 3.0, 0))
        "mistfall_basin":
            _add_mesh(landmark, _cylinder_mesh(10.0, 0.18), _material(WATER), Vector3(0, 0.08, 0))
            for angle in range(0, 360, 45):
                var radians := deg_to_rad(float(angle))
                var rock_position := Vector3(cos(radians) * 10.0, 1.0, sin(radians) * 10.0)
                _add_mesh(landmark, _sphere_mesh(2.0), _material(STONE), rock_position)
            _add_mesh(landmark, _sphere_mesh(0.9), _glow_material(TURQUOISE), Vector3(0, 2.2, 0))
        "great_root":
            _add_mesh(landmark, _cylinder_mesh(1.2, 15.0), _material(STONE), Vector3(-5.0, 7.5, 0), Vector3(0, 0, deg_to_rad(-12.0)))
            _add_mesh(landmark, _cylinder_mesh(1.2, 15.0), _material(STONE), Vector3(5.0, 7.5, 0), Vector3(0, 0, deg_to_rad(12.0)))
            _add_mesh(landmark, _cylinder_mesh(1.6, 13.0), _material(FOREST_LIGHT), Vector3(0, 14.0, 0), Vector3(0, 0, deg_to_rad(90.0)))
            _add_mesh(landmark, _sphere_mesh(1.2), _glow_material(GOLD), Vector3(0, 13.0, 0))

    var beacon := _sphere_mesh(0.55)
    var beacon_instance := _add_mesh(landmark, beacon, _glow_material(GOLD), Vector3(0, 2.0, 0))

    if marker_id == "riverglass_crossing":
        var marker := Area3D.new()
        marker.name = "AtlasDiscovery"
        marker.set_script(DISCOVERY_SCRIPT)
        marker.set("marker_id", marker_id)
        marker.set("display_name", marker_name)
        marker.set("discovery_text", discovery_text)
        marker.set_meta("beacon_mesh", beacon_instance)
        marker.set("inspect_step_id", "inspect_marker")
        marker.set("activate_step_id", "activate_waymark")
        marker.position = Vector3(0, 1.4, 0)
        marker.add_to_group("discoveries")
        marker.add_to_group("interactables")
        var marker_shape := CollisionShape3D.new()
        var sphere := SphereShape3D.new()
        sphere.radius = 5.0
        marker_shape.shape = sphere
        marker.add_child(marker_shape)
        landmark.add_child(marker)
    elif marker_id == "canopy_observatory":
        _create_canopy_lens_puzzle(landmark, marker_id, marker_name, discovery_text, beacon_instance)
    elif marker_id == "forgotten_shrine":
        _create_shrine_symbol_puzzle(landmark, marker_id, marker_name, discovery_text, beacon_instance)
    elif marker_id == "mistfall_basin":
        _create_basin_route_puzzle(landmark, marker_id, marker_name, discovery_text, beacon_instance)
    elif marker_id == "great_root":
        _create_great_root_puzzle(landmark, marker_id, marker_name, discovery_text, beacon_instance)
    else:
        _create_quest_sequence(landmark, marker_id, marker_name, discovery_text, beacon_instance)

func _create_canopy_lens_puzzle(parent: Node3D, marker_id: String, marker_name: String, discovery_text: String, beacon_instance: MeshInstance3D) -> void:
    var puzzle := Area3D.new()
    puzzle.name = "CanopyLensPuzzle"
    puzzle.set_script(CANOPY_LENS_SCRIPT)
    puzzle.set("marker_id", marker_id)
    puzzle.set("display_name", marker_name)
    puzzle.set("discovery_text", discovery_text)
    puzzle.set("target_sequence", [1, 2, 0])
    puzzle.set_meta("beacon_mesh", beacon_instance)
    puzzle.position = Vector3(0, 1.4, 0)
    puzzle.add_to_group("discoveries")
    puzzle.add_to_group("interactables")

    var puzzle_shape := CollisionShape3D.new()
    var puzzle_sphere := SphereShape3D.new()
    puzzle_sphere.radius = 8.0
    puzzle_shape.shape = puzzle_sphere
    puzzle.add_child(puzzle_shape)

    var pad_specs: Array[Dictionary] = [
        {"id": 0, "name": "Sky", "position": Vector3(-5.0, -1.1, 0.0), "color": Color(0.55, 0.78, 0.94)},
        {"id": 1, "name": "Leaf", "position": Vector3(5.0, -1.1, 0.0), "color": Color(0.42, 0.72, 0.40)},
        {"id": 2, "name": "Tide", "position": Vector3(0.0, -1.1, 5.0), "color": TURQUOISE}
    ]
    for spec in pad_specs:
        var pad := Area3D.new()
        pad.name = "LensPad_" + str(spec["name"])
        pad.set_script(PUZZLE_PAD_SCRIPT)
        pad.set("pad_id", int(spec["id"]))
        pad.set("display_name", str(spec["name"]))
        pad.position = spec["position"]

        _add_mesh(pad, _box_mesh(Vector3(2.0, 0.38, 2.0)), _material(spec["color"]), Vector3(0, -0.12, 0))
        _add_mesh(pad, _sphere_mesh(0.42), _glow_material(spec["color"]), Vector3(0, 0.55, 0))

        var pad_shape := CollisionShape3D.new()
        var pad_sphere := SphereShape3D.new()
        pad_sphere.radius = 1.8
        pad_shape.shape = pad_sphere
        pad.add_child(pad_shape)
        puzzle.add_child(pad)

    parent.add_child(puzzle)


func _create_shrine_symbol_puzzle(parent: Node3D, marker_id: String, marker_name: String, discovery_text: String, beacon_instance: MeshInstance3D) -> void:
    var puzzle := Area3D.new()
    puzzle.name = "ShrineSymbolPuzzle"
    puzzle.set_script(SHRINE_SYMBOL_SCRIPT)
    puzzle.set("marker_id", marker_id)
    puzzle.set("display_name", marker_name)
    puzzle.set("discovery_text", discovery_text)
    puzzle.set("target_sequence", [0, 2, 1])
    puzzle.set_meta("beacon_mesh", beacon_instance)
    puzzle.position = Vector3(0, 1.4, 0)
    puzzle.add_to_group("discoveries")
    puzzle.add_to_group("interactables")

    var puzzle_shape := CollisionShape3D.new()
    var puzzle_sphere := SphereShape3D.new()
    puzzle_sphere.radius = 9.0
    puzzle_shape.shape = puzzle_sphere
    puzzle.add_child(puzzle_shape)

    var pad_specs: Array[Dictionary] = [
        {"id": 0, "name": "Moon", "position": Vector3(-4.5, -1.0, 0.0), "color": Color(0.67, 0.66, 0.88)},
        {"id": 1, "name": "Leaf", "position": Vector3(4.5, -1.0, 0.0), "color": Color(0.42, 0.72, 0.40)},
        {"id": 2, "name": "River", "position": Vector3(0.0, -1.0, 4.5), "color": TURQUOISE}
    ]
    for spec in pad_specs:
        var pad := Area3D.new()
        pad.name = "ShrineSeal_" + str(spec["name"])
        pad.set_script(PUZZLE_PAD_SCRIPT)
        pad.set("pad_id", int(spec["id"]))
        pad.set("display_name", str(spec["name"]))
        pad.position = spec["position"]
        _add_mesh(pad, _box_mesh(Vector3(2.0, 0.38, 2.0)), _material(spec["color"]), Vector3(0, -0.12, 0))
        _add_mesh(pad, _sphere_mesh(0.42), _glow_material(spec["color"]), Vector3(0, 0.55, 0))
        var pad_shape := CollisionShape3D.new()
        var pad_sphere := SphereShape3D.new()
        pad_sphere.radius = 1.8
        pad_shape.shape = pad_sphere
        pad.add_child(pad_shape)
        puzzle.add_child(pad)

    parent.add_child(puzzle)

func _create_basin_route_puzzle(parent: Node3D, marker_id: String, marker_name: String, discovery_text: String, beacon_instance: MeshInstance3D) -> void:
    var puzzle := Area3D.new()
    puzzle.name = "MistfallRoutePuzzle"
    puzzle.set_script(BASIN_ROUTE_SCRIPT)
    puzzle.set("marker_id", marker_id)
    puzzle.set("display_name", marker_name)
    puzzle.set("discovery_text", discovery_text)
    puzzle.set("target_sequence", [2, 0, 1])
    puzzle.set_meta("beacon_mesh", beacon_instance)
    puzzle.position = Vector3(0, 1.4, 0)
    puzzle.add_to_group("discoveries")
    puzzle.add_to_group("interactables")

    var puzzle_shape := CollisionShape3D.new()
    var puzzle_sphere := SphereShape3D.new()
    puzzle_sphere.radius = 12.0
    puzzle_shape.shape = puzzle_sphere
    puzzle.add_child(puzzle_shape)

    var pad_specs: Array[Dictionary] = [
        {"id": 0, "name": "Moonlight", "position": Vector3(-5.0, -0.8, 0.0), "color": Color(0.68, 0.72, 0.94)},
        {"id": 1, "name": "Leaflight", "position": Vector3(5.0, -0.8, 0.0), "color": Color(0.45, 0.78, 0.48)},
        {"id": 2, "name": "Tidelight", "position": Vector3(0.0, -0.8, 5.0), "color": TURQUOISE},
        {"id": 3, "name": "Restore Beacon", "position": Vector3(0.0, -0.8, -5.0), "color": GOLD}
    ]
    for spec in pad_specs:
        var pad := Area3D.new()
        pad.name = "BasinPad_" + str(spec["name"]).replace(" ", "")
        pad.set_script(PUZZLE_PAD_SCRIPT)
        pad.set("pad_id", int(spec["id"]))
        pad.set("display_name", str(spec["name"]))
        pad.position = spec["position"]
        _add_mesh(pad, _cylinder_mesh(1.05, 0.32), _material(spec["color"]), Vector3(0, -0.12, 0))
        _add_mesh(pad, _sphere_mesh(0.48), _glow_material(spec["color"]), Vector3(0, 0.55, 0))
        var pad_shape := CollisionShape3D.new()
        var pad_sphere := SphereShape3D.new()
        pad_sphere.radius = 1.8
        pad_shape.shape = pad_sphere
        pad.add_child(pad_shape)
        puzzle.add_child(pad)

    parent.add_child(puzzle)


func _create_great_root_puzzle(parent: Node3D, marker_id: String, marker_name: String, discovery_text: String, beacon_instance: MeshInstance3D) -> void:
    var puzzle := Area3D.new()
    puzzle.name = "GreatRootFinalePuzzle"
    puzzle.set_script(GREAT_ROOT_SCRIPT)
    puzzle.set("marker_id", marker_id)
    puzzle.set("display_name", marker_name)
    puzzle.set("discovery_text", discovery_text)
    puzzle.set_meta("beacon_mesh", beacon_instance)
    puzzle.position = Vector3(0, 1.4, 0)
    puzzle.add_to_group("discoveries")
    puzzle.add_to_group("interactables")

    var puzzle_shape := CollisionShape3D.new()
    var puzzle_sphere := SphereShape3D.new()
    puzzle_sphere.radius = 10.0
    puzzle_shape.shape = puzzle_sphere
    puzzle.add_child(puzzle_shape)

    var pad_specs: Array[Dictionary] = [
        {"id": 0, "name": "Origin", "position": Vector3(-5.0, -0.8, 0.0), "color": Color(0.68, 0.52, 0.92)},
        {"id": 1, "name": "Canopy", "position": Vector3(5.0, -0.8, 0.0), "color": Color(0.55, 0.78, 0.94)},
        {"id": 2, "name": "Mist", "position": Vector3(0.0, -0.8, 5.0), "color": TURQUOISE},
        {"id": 3, "name": "Confirm Signal", "position": Vector3(0.0, -0.8, -5.0), "color": GOLD}
    ]
    for spec in pad_specs:
        var pad := Area3D.new()
        pad.name = "RootRecord_" + str(spec["name"]).replace(" ", "")
        pad.set_script(PUZZLE_PAD_SCRIPT)
        pad.set("pad_id", int(spec["id"]))
        pad.set("display_name", str(spec["name"]))
        pad.position = spec["position"]
        _add_mesh(pad, _cylinder_mesh(1.1, 0.38), _material(spec["color"]), Vector3(0, -0.12, 0))
        _add_mesh(pad, _sphere_mesh(0.5), _glow_material(spec["color"]), Vector3(0, 0.58, 0))
        var pad_shape := CollisionShape3D.new()
        var pad_sphere := SphereShape3D.new()
        pad_sphere.radius = 1.8
        pad_shape.shape = pad_sphere
        pad.add_child(pad_shape)
        puzzle.add_child(pad)
    parent.add_child(puzzle)


func _create_quest_sequence(parent: Node3D, marker_id: String, marker_name: String, discovery_text: String, beacon_instance: MeshInstance3D) -> void:
    var sequence := Area3D.new()
    sequence.name = "QuestSequence"
    sequence.set_script(QUEST_SEQUENCE_SCRIPT)
    sequence.set("marker_id", marker_id)
    sequence.set("display_name", marker_name)
    sequence.set("discovery_text", discovery_text)
    sequence.set_meta("beacon_mesh", beacon_instance)
    sequence.set("auto_complete_first_step", true)

    var steps: Array[String] = []
    var messages: Array[String] = []
    var required_quests: Array[String] = ["first_waymark"]
    var required_steps: Array[String] = []

    match marker_id:
        "canopy_observatory":
            steps = ["reach_observatory", "align_lens", "record_route"]
            messages = [
                "You reach the Canopy Observatory. The route lens is waiting to be aligned.",
                "The lens turns and the distant beacons begin to line up.",
                "The old route is clear. The observatory record is now in your Atlas."
            ]
        "forgotten_shrine":
            steps = ["find_shrine", "decode_symbols"]
            messages = [
                "You find the Forgotten Shrine. Its symbols repeat a pattern from the old Atlas.",
                "The symbols match. The shrine's origin record is now understood."
            ]
            required_steps = ["speak_keeper"]
        "mistfall_basin":
            steps = ["enter_basin", "follow_lights", "restore_beacon"]
            messages = [
                "You enter Mistfall Basin. Small lights mark a safe path through the mist.",
                "You follow the lights to the old side path.",
                "The basin beacon glows again and the route reconnects."
            ]
        "great_root":
            steps = ["reach_great_root", "place_fragments", "complete_signal"]
            messages = [
                "You reach the Great Root. The restored Atlas fragments are ready to be placed.",
                "The fragments settle into their matching spaces.",
                "The Great Root's signal returns. Verdant Reach is restored."
            ]
            required_quests = ["eyes_above_canopy", "symbols_in_stone", "through_the_mist"]

    sequence.set("step_ids", steps)
    sequence.set("step_messages", messages)
    sequence.set("required_quest_ids", required_quests)
    sequence.set("required_step_ids", required_steps)
    sequence.position = Vector3(0, 1.4, 0)
    sequence.add_to_group("discoveries")
    sequence.add_to_group("interactables")

    var sequence_shape := CollisionShape3D.new()
    var sequence_sphere := SphereShape3D.new()
    sequence_sphere.radius = 5.0
    sequence_shape.shape = sequence_sphere
    sequence.add_child(sequence_shape)
    parent.add_child(sequence)

func _material(color: Color) -> StandardMaterial3D:
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.roughness = 0.9
    return material

func _glow_material(color: Color) -> StandardMaterial3D:
    var material := _material(color)
    material.emission_enabled = true
    material.emission = color
    material.emission_energy_multiplier = 0.7
    return material

func _box_mesh(size: Vector3) -> BoxMesh:
    var mesh := BoxMesh.new()
    mesh.size = size
    return mesh

func _cylinder_mesh(radius: float, height: float, top_radius: float = -1.0) -> CylinderMesh:
    var mesh := CylinderMesh.new()
    mesh.bottom_radius = radius
    mesh.top_radius = radius if top_radius < 0.0 else top_radius
    mesh.height = height
    return mesh

func _sphere_mesh(radius: float) -> SphereMesh:
    var mesh := SphereMesh.new()
    mesh.radius = radius
    mesh.height = radius * 2.0
    return mesh

func _add_mesh(parent: Node3D, mesh: Mesh, material: Material, local_position: Vector3, local_rotation: Vector3 = Vector3.ZERO) -> MeshInstance3D:
    var instance := MeshInstance3D.new()
    instance.mesh = mesh
    instance.material_override = material
    instance.position = local_position
    instance.rotation = local_rotation
    parent.add_child(instance)
    return instance

func _create_tavi() -> void:
    var tavi := Node3D.new()
    tavi.name = "Tavi"
    tavi.position = Vector3(4.0, 0.0, 5.0)
    add_child(tavi)

    _add_mesh(tavi, _cylinder_mesh(0.48, 1.5), _material(Color(0.24, 0.48, 0.48)), Vector3(0, 0.85, 0))
    _add_mesh(tavi, _sphere_mesh(0.42), _material(Color(0.82, 0.67, 0.52)), Vector3(0, 1.9, 0))
    _add_mesh(tavi, _sphere_mesh(0.48), _material(Color(0.22, 0.28, 0.24)), Vector3(0, 2.25, 0))

    var interaction := Area3D.new()
    interaction.name = "TaviInteraction"
    interaction.set_script(NPC_SCRIPT)
    interaction.set("npc_id", "tavi")
    interaction.set("display_name", "Tavi")
    interaction.set("quest_step_id", "meet_tavi")
    interaction.set("dialogue", "Tavi: The old waymark is still listening. Inspect the stone beside the river, then activate it to record your first discovery.")
    interaction.position = Vector3(0, 1.2, 0)
    interaction.add_to_group("interactables")

    var interaction_shape := CollisionShape3D.new()
    var interaction_sphere := SphereShape3D.new()
    interaction_sphere.radius = 4.5
    interaction_shape.shape = interaction_sphere
    interaction.add_child(interaction_shape)
    tavi.add_child(interaction)

func _create_elin() -> void:
    var elin := Node3D.new()
    elin.name = "KeeperElin"
    elin.position = Vector3(38.0, 0.0, -24.0)
    add_child(elin)

    _add_mesh(elin, _cylinder_mesh(0.5, 1.6), _material(Color(0.42, 0.38, 0.58)), Vector3(0, 0.9, 0))
    _add_mesh(elin, _sphere_mesh(0.42), _material(Color(0.82, 0.68, 0.56)), Vector3(0, 1.95, 0))
    _add_mesh(elin, _sphere_mesh(0.5), _material(Color(0.24, 0.24, 0.36)), Vector3(0, 2.28, 0))

    var interaction := Area3D.new()
    interaction.name = "ElinInteraction"
    interaction.set_script(NPC_SCRIPT)
    interaction.set("npc_id", "keeper_elin")
    interaction.set("display_name", "Keeper Elin")
    interaction.set("quest_step_id", "speak_keeper")
    interaction.set("dialogue", "Keeper Elin: These marks describe the first paths of the Shattered Atlas. Match the repeated symbols and the shrine will reveal its record.")
    interaction.position = Vector3(0, 1.2, 0)
    interaction.add_to_group("interactables")

    var interaction_shape := CollisionShape3D.new()
    var interaction_sphere := SphereShape3D.new()
    interaction_sphere.radius = 4.5
    interaction_shape.shape = interaction_sphere
    interaction.add_child(interaction_shape)
    elin.add_child(interaction)
