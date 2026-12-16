extends Node3D
class_name BattleRoyaleWorldBuilder

const TREE_COUNT := 48
const ROCK_COUNT := 34
var rng := RandomNumberGenerator.new()
var materials: Dictionary = {}

func _ready() -> void:
    rng.seed = 4172026
    _build_ground()
    _build_river()
    _build_landmarks()
    _scatter_forest()
    _scatter_rocks()
    _build_details()

func _mat(key: String, color: Color, roughness: float = 0.9) -> StandardMaterial3D:
    if materials.has(key):
        return materials[key]
    var result := StandardMaterial3D.new()
    result.albedo_color = color
    result.roughness = roughness
    materials[key] = result
    return result

func _build_ground() -> void:
    var ground := StaticBody3D.new()
    ground.name = "VerdantReach_Ground"
    ground.add_to_group("battle_ground")
    var visual := MeshInstance3D.new()
    var plane := PlaneMesh.new()
    plane.size = Vector2(180.0, 180.0)
    visual.mesh = plane
    visual.material_override = _mat("ground", Color(0.19, 0.29, 0.20))
    ground.add_child(visual)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = Vector3(180.0, 1.0, 180.0)
    collision.shape = shape
    collision.position.y = -0.5
    ground.add_child(collision)
    ground.position.y = -0.04
    add_child(ground)
    _ground_patch("Fernwood_Glade", Vector3(-48, 0.015, -42), Vector2(48, 36), Color(0.23, 0.34, 0.22))
    _ground_patch("Mosslight_Wetlands", Vector3(50, 0.02, 38), Vector2(46, 42), Color(0.17, 0.29, 0.25))
    _ground_patch("Old_Kingdom_Ruins", Vector3(-44, 0.025, 38), Vector2(42, 34), Color(0.30, 0.31, 0.24))
    _ground_patch("Canopy_Reach", Vector3(42, 0.02, -44), Vector2(40, 38), Color(0.21, 0.33, 0.22))

func _ground_patch(node_name: String, position: Vector3, dimensions: Vector2, color: Color) -> void:
    var patch := MeshInstance3D.new()
    patch.name = node_name
    var mesh := PlaneMesh.new()
    mesh.size = dimensions
    patch.mesh = mesh
    patch.position = position
    patch.material_override = _mat(node_name, color)
    add_child(patch)

func _build_river() -> void:
    var river := MeshInstance3D.new()
    river.name = "Riverglass_River"
    river.add_to_group("battle_water")
    var mesh := PlaneMesh.new()
    mesh.size = Vector2(164.0, 9.0)
    river.mesh = mesh
    river.position = Vector3(0, 0.12, 18)
    var water := StandardMaterial3D.new()
    water.albedo_color = Color(0.12, 0.55, 0.61, 0.82)
    water.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
    water.roughness = 0.22
    water.metallic = 0.12
    water.emission_enabled = true
    water.emission = Color(0.025, 0.12, 0.15)
    water.emission_energy_multiplier = 0.35
    river.material_override = water
    add_child(river)
    for index in range(2):
        var x := -43.0 if index == 0 else 43.0
        _box("Riverglass_Bridge_%02d" % index, Vector3(x, 0.42, 18), Vector3(9, 0.65, 14), Color(0.42, 0.31, 0.19), true)
        for side in [-1.0, 1.0]:
            _box("Bridge_Rail_%02d_%s" % [index, str(side)], Vector3(x + side * 4.1, 1.05, 18), Vector3(0.35, 1.1, 13), Color(0.31, 0.25, 0.18), true)
    for index in range(22):
        var x := -78.0 + float(index) * 7.4
        _rock("Riverbank_Stone_%02d" % index, Vector3(x, 0, 12.2), Vector3(1.4, 0.65, 1.1), Color(0.37, 0.44, 0.40), false)
        _rock("Riverbank_Stone_B_%02d" % index, Vector3(x + 2.1, 0, 23.7), Vector3(1.1, 0.55, 0.9), Color(0.39, 0.46, 0.42), false)

func _build_landmarks() -> void:
    var root := Node3D.new()
    root.name = "Landmark_GreatRoot"
    root.add_to_group("battle_landmarks")
    root.set_meta("landmark_id", "great_root")
    root.position = Vector3(0, 0, -17)
    add_child(root)
    var bark := _mat("ancient_bark", Color(0.28, 0.20, 0.13))
    var leaf := _mat("ancient_leaf", Color(0.22, 0.43, 0.25))
    _cylinder(root, "Root_Pillar_Left", Vector3(-5.2, 4, 0), 1.8, 9, bark, Vector3(0, 0, -0.22), true)
    _cylinder(root, "Root_Pillar_Right", Vector3(5.2, 4, 0), 1.8, 9, bark, Vector3(0, 0, 0.22), true)
    _cylinder(root, "Root_Arch", Vector3(0, 8.1, 0), 1.45, 12, bark, Vector3(0, 0, PI * 0.5), true)
    for index in range(9):
        var angle := TAU * float(index) / 9.0
        var crown := MeshInstance3D.new()
        crown.name = "Root_Canopy_%02d" % index
        var sphere := SphereMesh.new()
        sphere.radius = rng.randf_range(2.6, 4.2)
        sphere.height = sphere.radius * 1.7
        crown.mesh = sphere
        crown.position = Vector3(cos(angle) * 8, 9 + rng.randf_range(-1, 2.2), sin(angle) * 5)
        crown.material_override = leaf
        root.add_child(crown)
    _box("GreatRoot_Atlas_Plinth", Vector3(0, 0.7, -25), Vector3(5.5, 1.4, 3.5), Color(0.53, 0.56, 0.43), true)

    var observatory := Vector3(47, 0, -48)
    _box("Landmark_Canopy_Observatory_Base", observatory + Vector3(0, 0.6, 0), Vector3(13, 1.2, 11), Color(0.48, 0.49, 0.39), true)
    for index in range(4):
        var px := -5.0 if index % 2 == 0 else 5.0
        var pz := -4.0 if index < 2 else 4.0
        _cylinder(self, "Observatory_Pillar_%02d" % index, observatory + Vector3(px, 4, pz), 0.65, 7, _mat("observatory_stone", Color(0.58, 0.58, 0.46)), Vector3.ZERO, true)
    _box("Observatory_Lens_Platform", observatory + Vector3(0, 7.8, 0), Vector3(8, 0.8, 7), Color(0.55, 0.58, 0.47), true)
    var lens := MeshInstance3D.new()
    lens.name = "Observatory_Atlas_Lens"
    var lens_mesh := SphereMesh.new()
    lens_mesh.radius = 1.15
    lens_mesh.height = 2.3
    lens.mesh = lens_mesh
    lens.position = observatory + Vector3(0, 9.3, 0)
    var lens_mat := _mat("atlas_lens", Color(0.26, 0.82, 0.88))
    lens_mat.emission_enabled = true
    lens_mat.emission = Color(0.12, 0.42, 0.52)
    lens_mat.emission_energy_multiplier = 1.2
    lens.material_override = lens_mat
    add_child(lens)

    var shrine := Vector3(-49, 0, 43)
    _box("Landmark_Forgotten_Shrine_Floor", shrine + Vector3(0, 0.3, 0), Vector3(15, 0.6, 12), Color(0.43, 0.43, 0.35), true)
    for index in range(5):
        var angle := TAU * float(index) / 5.0
        _box("Shrine_Pillar_%02d" % index, shrine + Vector3(cos(angle) * 5, 2.2, sin(angle) * 4), Vector3(1.2, 4.4, 1.2), Color(0.47, 0.47, 0.39), true)
    _box("Shrine_Atlas_Stone", shrine + Vector3(0, 1.5, -3.7), Vector3(3.8, 3, 0.7), Color(0.36, 0.48, 0.42), true)

    var basin := MeshInstance3D.new()
    basin.name = "Landmark_Mistfall_Basin"
    basin.add_to_group("battle_water")
    basin.add_to_group("battle_landmarks")
    basin.set_meta("landmark_id", "mistfall_basin")
    var basin_mesh := CylinderMesh.new()
    basin_mesh.top_radius = 10
    basin_mesh.bottom_radius = 10
    basin_mesh.height = 0.12
    basin.mesh = basin_mesh
    basin.position = Vector3(51, 0.08, 48)
    basin.material_override = _mat("mistfall_water", Color(0.18, 0.49, 0.52, 0.84), 0.28)
    add_child(basin)
    for index in range(8):
        var angle := TAU * float(index) / 8.0
        _rock("Mistfall_Rim_%02d" % index, Vector3(51 + cos(angle) * 10.5, 0.1, 48 + sin(angle) * 10.5), Vector3(1.5, 0.8, 1.4), Color(0.36, 0.45, 0.40), false)

    var camp := Vector3(-48, 0, -44)
    _box("Landmark_Wayfinder_Camp_Platform", camp + Vector3(0, 0.22, 0), Vector3(12, 0.44, 9), Color(0.39, 0.31, 0.22), true)
    _cylinder(self, "Wayfinder_Camp_Tent_Post", camp + Vector3(0, 2, 0), 0.16, 4, _mat("camp_wood", Color(0.35, 0.23, 0.14)), Vector3.ZERO, false)
    var tent := MeshInstance3D.new()
    tent.name = "Wayfinder_Camp_Tent"
    var tent_mesh := PrismMesh.new()
    tent_mesh.size = Vector3(6, 3.4, 5)
    tent.mesh = tent_mesh
    tent.position = camp + Vector3(0, 1.9, 0)
    tent.material_override = _mat("camp_cloth", Color(0.57, 0.46, 0.29))
    add_child(tent)

func _clear_area(p: Vector3) -> bool:
    var points := [Vector3(0, 0, 12), Vector3(0, 0, -17), Vector3(-43, 0, 18), Vector3(43, 0, 18), Vector3(-48, 0, -44), Vector3(47, 0, -48), Vector3(-49, 0, 43), Vector3(51, 0, 48), Vector3(-32, 0, -38), Vector3(0, 0, -38), Vector3(32, 0, -38), Vector3(-16, 0, 38), Vector3(16, 0, 38)]
    for point in points:
        if p.distance_to(point) < 9:
            return true
    if absf(p.x) < 8 and p.z > 2 and p.z < 34:
        return true
    if absf(p.x + 43) < 8 and absf(p.z - 18) < 12:
        return true
    if absf(p.x - 43) < 8 and absf(p.z - 18) < 12:
        return true
    return false

func _scatter_forest() -> void:
    var canopy := [_mat("canopy_deep", Color(0.12, 0.31, 0.18)), _mat("canopy_mid", Color(0.18, 0.39, 0.21)), _mat("canopy_light", Color(0.28, 0.46, 0.24))]
    for index in range(TREE_COUNT):
        var p := Vector3(rng.randf_range(-82, 82), 0, rng.randf_range(-82, 82))
        if _clear_area(p):
            continue
        _tree(index, p, rng.randf_range(0.78, 1.32), canopy[rng.randi_range(0, 2)])

func _tree(index: int, p: Vector3, scale_factor: float, canopy_material: StandardMaterial3D) -> void:
    var tree := StaticBody3D.new()
    tree.name = "Forest_Tree_%02d" % index
    tree.add_to_group("battle_cover")
    tree.position = p
    var trunk_mesh := MeshInstance3D.new()
    var trunk := CylinderMesh.new()
    trunk.top_radius = 0.35 * scale_factor
    trunk.bottom_radius = 0.58 * scale_factor
    trunk.height = 4.8 * scale_factor
    trunk_mesh.mesh = trunk
    trunk_mesh.position.y = 2.4 * scale_factor
    trunk_mesh.material_override = _mat("tree_bark", Color(0.28, 0.19, 0.12))
    tree.add_child(trunk_mesh)
    var collision := CollisionShape3D.new()
    var trunk_shape := CylinderShape3D.new()
    trunk_shape.radius = 0.55 * scale_factor
    trunk_shape.height = 4.8 * scale_factor
    collision.shape = trunk_shape
    collision.position.y = 2.4 * scale_factor
    tree.add_child(collision)
    for crown_index in range(3):
        var crown := MeshInstance3D.new()
        var crown_mesh := SphereMesh.new()
        crown_mesh.radius = rng.randf_range(1.65, 2.35) * scale_factor
        crown_mesh.height = crown_mesh.radius * 1.7
        crown.mesh = crown_mesh
        crown.position = Vector3(rng.randf_range(-0.9, 0.9), rng.randf_range(4.1, 5.8) * scale_factor, rng.randf_range(-0.8, 0.8))
        crown.material_override = canopy_material
        tree.add_child(crown)
    add_child(tree)

func _scatter_rocks() -> void:
    for index in range(ROCK_COUNT):
        var p := Vector3(rng.randf_range(-80, 80), 0, rng.randf_range(-80, 80))
        if _clear_area(p) or absf(p.z - 18) < 8:
            continue
        _rock("Moss_Rock_%02d" % index, p, Vector3(rng.randf_range(1.1, 2.8), rng.randf_range(0.8, 2), rng.randf_range(1, 2.4)), Color(0.32, 0.39, 0.34), true)

func _rock(node_name: String, p: Vector3, dimensions: Vector3, color: Color, cover: bool) -> void:
    var body := StaticBody3D.new()
    body.name = node_name
    body.position = p
    if node_name.begins_with("Landmark_"):
        body.add_to_group("battle_landmarks")
        body.set_meta("landmark_id", node_name) 
    if cover:
        body.add_to_group("battle_cover")
    var visual := MeshInstance3D.new()
    var mesh := SphereMesh.new()
    mesh.radius = 1
    mesh.height = 1.8
    visual.mesh = mesh
    visual.scale = dimensions
    visual.position.y = dimensions.y * 0.42
    visual.material_override = _mat("rock_" + str(color), color)
    body.add_child(visual)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = dimensions * 1.55
    collision.shape = shape
    collision.position.y = dimensions.y * 0.42
    body.add_child(collision)
    add_child(body)

func _build_details() -> void:
    var fern := _mat("fern_cluster", Color(0.22, 0.42, 0.22))
    var flower := _mat("wildflower", Color(0.72, 0.62, 0.36))
    for index in range(46):
        var p := Vector3(rng.randf_range(-78, 78), 0, rng.randf_range(-78, 78))
        if _clear_area(p):
            continue
        var shrub := MeshInstance3D.new()
        shrub.name = "Forest_Understory_%02d" % index
        var mesh := SphereMesh.new()
        mesh.radius = rng.randf_range(0.45, 0.9)
        mesh.height = mesh.radius * 1.1
        shrub.mesh = mesh
        shrub.scale = Vector3(1.4, 0.65, 1.2)
        shrub.position = p + Vector3.UP * 0.35
        shrub.material_override = flower if index % 7 == 0 else fern
        add_child(shrub)
    for index in range(14):
        var x := -76.0 + float(index) * 11.5
        _box("Ancient_Path_Slab_%02d" % index, Vector3(x, 0.12, -2), Vector3(5.2, 0.24, 1.8), Color(0.40, 0.43, 0.35), false)
    for index in range(12):
        var p := Vector3(rng.randf_range(-72, 72), 0, rng.randf_range(-72, 72))
        if _clear_area(p):
            continue
        var marker := MeshInstance3D.new()
        marker.name = "Atlas_Waymark_%02d" % index
        var prism := PrismMesh.new()
        prism.size = Vector3(0.75, 1.7, 0.45)
        marker.mesh = prism
        marker.position = p + Vector3.UP * 0.85
        marker.rotation.y = rng.randf_range(0, TAU)
        marker.material_override = _mat("waymark_stone", Color(0.48, 0.54, 0.43))
        add_child(marker)

func _box(node_name: String, p: Vector3, dimensions: Vector3, color: Color, cover: bool) -> void:
    var body := StaticBody3D.new()
    body.name = node_name
    body.position = p
    if node_name.begins_with("Landmark_"):
        body.add_to_group("battle_landmarks")
        body.set_meta("landmark_id", node_name)
    if cover:
        body.add_to_group("battle_cover")
    var visual := MeshInstance3D.new()
    var mesh := BoxMesh.new()
    mesh.size = dimensions
    visual.mesh = mesh
    visual.material_override = _mat("box_" + str(color), color)
    body.add_child(visual)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = dimensions
    collision.shape = shape
    body.add_child(collision)
    add_child(body)

func _cylinder(parent: Node3D, node_name: String, p: Vector3, radius: float, height: float, material: StandardMaterial3D, rot: Vector3, collision_enabled: bool) -> void:
    var holder: Node3D = StaticBody3D.new() if collision_enabled else Node3D.new()
    holder.name = node_name
    holder.position = p
    holder.rotation = rot
    if collision_enabled:
        holder.add_to_group("battle_cover")
    var visual := MeshInstance3D.new()
    var mesh := CylinderMesh.new()
    mesh.top_radius = radius
    mesh.bottom_radius = radius * 1.08
    mesh.height = height
    visual.mesh = mesh
    visual.material_override = material
    holder.add_child(visual)
    if collision_enabled:
        var collision := CollisionShape3D.new()
        var shape := CylinderShape3D.new()
        shape.radius = radius * 1.08
        shape.height = height
        collision.shape = shape
        holder.add_child(collision)
    parent.add_child(holder)
