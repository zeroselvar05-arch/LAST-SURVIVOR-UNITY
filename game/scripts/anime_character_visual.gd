extends Node3D
class_name LastSurvivorAnimeCharacterVisual

@export var character_id: String = "aerin"

var _body: MeshInstance3D
var _head: MeshInstance3D
var _left_arm: Node3D
var _right_arm: Node3D
var _left_leg: Node3D
var _right_leg: Node3D
var _hair_color := Color(0.12, 0.19, 0.28)
var _outfit_color := Color(0.16, 0.38, 0.48)
var _accent_color := Color(0.42, 0.83, 0.9)
var _clock := 0.0
var _base_position := Vector3.ZERO
var _external_character: Node3D
var _external_animation_player: AnimationPlayer
var _active_external_animation := ""

func _ready() -> void:
    if not _try_load_external_character():
        _build_model()
    set_character_profile({"id": character_id})

func get_character_asset_path(profile_id: String) -> String:
    var normalized_id := profile_id.strip_edges().to_lower()
    if normalized_id.is_empty() or normalized_id.contains("/") or normalized_id.contains("\\") or normalized_id == "." or normalized_id == "..":
        return ""
    var specific_path := "res://assets/characters/%s/character.glb" % normalized_id
    if ResourceLoader.exists(specific_path):
        return specific_path
    var shared_path := "res://assets/characters/shared/character.glb"
    if ResourceLoader.exists(shared_path):
        return shared_path
    return ""

func _try_load_external_character() -> bool:
    var asset_path := get_character_asset_path(character_id)
    if asset_path.is_empty():
        return false
    var packed_character := load(asset_path) as PackedScene
    if packed_character == null:
        push_warning("Character asset could not be loaded: " + asset_path)
        return false
    var instance := packed_character.instantiate()
    if not instance is Node3D:
        push_warning("Character asset root must be Node3D: " + asset_path)
        instance.queue_free()
        return false
    _external_character = instance as Node3D
    _external_character.name = "ImportedCharacter"
    add_child(_external_character)
    _external_animation_player = _find_animation_player(_external_character)
    return true

func _find_animation_player(node: Node) -> AnimationPlayer:
    if node is AnimationPlayer:
        return node as AnimationPlayer
    for child in node.get_children():
        var found := _find_animation_player(child)
        if found != null:
            return found
    return null

func _play_external_animation(state_name: String) -> void:
    if _external_animation_player == null:
        return
    var desired := ""
    var animation_names := _external_animation_player.get_animation_list()
    for animation_name in animation_names:
        var normalized := animation_name.to_lower()
        if state_name == "idle" and (normalized.contains("idle") or normalized.contains("stand")):
            desired = animation_name
            break
        if state_name == "walk" and (normalized.contains("walk") or normalized.contains("run")):
            desired = animation_name
            break
        if state_name == "run" and (normalized.contains("run") or normalized.contains("sprint")):
            desired = animation_name
            break
    if desired.is_empty() and not animation_names.is_empty():
        desired = str(animation_names[0])
    if desired == _active_external_animation:
        return
    _active_external_animation = desired
    if not desired.is_empty():
        _external_animation_player.play(desired)

func set_character_profile(profile: Dictionary) -> void:
    character_id = str(profile.get("id", character_id))
    match character_id:
        "rowan":
            _hair_color = Color(0.28, 0.2, 0.14)
            _outfit_color = Color(0.16, 0.34, 0.2)
            _accent_color = Color(0.7, 0.82, 0.42)
        "sora":
            _hair_color = Color(0.16, 0.12, 0.28)
            _outfit_color = Color(0.28, 0.19, 0.43)
            _accent_color = Color(0.76, 0.61, 0.96)
        "nami":
            _hair_color = Color(0.08, 0.25, 0.34)
            _outfit_color = Color(0.1, 0.34, 0.42)
            _accent_color = Color(0.36, 0.87, 0.9)
        _:
            _hair_color = Color(0.13, 0.2, 0.31)
            _outfit_color = Color(0.17, 0.34, 0.48)
            _accent_color = Color(0.56, 0.84, 0.96)
    if _external_character != null:
        _external_character.set_meta("character_id", character_id)
        _play_external_animation("idle")
    if _body != null:
        _apply_material(_body, _outfit_color)
        _apply_material(_head, Color(0.91, 0.72, 0.61))
        for node in get_children():
            if node is MeshInstance3D and str(node.name).begins_with("Hair"):
                _apply_material(node, _hair_color)
            elif node is MeshInstance3D and str(node.name).begins_with("Accent"):
                _apply_material(node, _accent_color)

func _build_model() -> void:
    if _body != null:
        return
    _body = _add_capsule("Body", Vector3(0.0, 1.02, 0.0), Vector3(0.54, 0.78, 0.34), _outfit_color)
    _head = _add_sphere("Head", Vector3(0.0, 1.92, 0.0), Vector3(0.34, 0.39, 0.32), Color(0.91, 0.72, 0.61))
    _add_sphere("HairCap", Vector3(0.0, 2.17, 0.025), Vector3(0.36, 0.24, 0.34), _hair_color)
    _add_capsule("HairFringe", Vector3(0.0, 2.04, -0.245), Vector3(0.42, 0.15, 0.16), _hair_color)
    for index in range(3):
        var spike := _add_tapered_hair_spike("HairSpike_%d" % index, Vector3(-0.19 + index * 0.19, 2.32 + (0.05 if index == 1 else 0.0), -0.015), Vector3(0.15, 0.35, 0.14), _hair_color)
        spike.rotation.z = deg_to_rad(float(index - 1) * 17.0)
    _build_anime_eye("Left", -0.13)
    _build_anime_eye("Right", 0.13)
    _add_sphere("Nose", Vector3(0.0, 1.88, -0.306), Vector3(0.025, 0.025, 0.018), Color(0.78, 0.52, 0.45))
    _add_box("Mouth", Vector3(0.0, 1.82, -0.292), Vector3(0.085, 0.018, 0.025), Color(0.42, 0.16, 0.18))
    _add_sphere("HairSide_L", Vector3(-0.31, 1.99, 0.015), Vector3(0.11, 0.29, 0.15), _hair_color)
    _add_sphere("HairSide_R", Vector3(0.31, 1.99, 0.015), Vector3(0.11, 0.29, 0.15), _hair_color)
    _add_capsule("AccentCollar", Vector3(0.0, 1.48, -0.015), Vector3(0.58, 0.13, 0.36), _accent_color)
    _add_box("AccentBelt", Vector3(0.0, 0.73, 0.0), Vector3(0.57, 0.1, 0.38), _accent_color)
    _add_sphere("Chest_Emblem", Vector3(0.0, 1.24, -0.185), Vector3(0.105, 0.13, 0.035), _accent_color)
    _add_sphere("Shoulder_Guard_L", Vector3(-0.4, 1.43, 0.0), Vector3(0.22, 0.16, 0.23), _accent_color)
    _add_sphere("Shoulder_Guard_R", Vector3(0.4, 1.43, 0.0), Vector3(0.22, 0.16, 0.23), _accent_color)
    _add_box("Glove_L", Vector3(-0.39, 0.72, -0.015), Vector3(0.19, 0.17, 0.2), Color(0.1, 0.14, 0.2))
    _add_box("Glove_R", Vector3(0.39, 0.72, -0.015), Vector3(0.19, 0.17, 0.2), Color(0.1, 0.14, 0.2))
    _left_arm = _build_limb("LeftArm", Vector3(-0.39, 1.22, 0.0), Vector3(0.16, 0.56, 0.17), _outfit_color)
    _right_arm = _build_limb("RightArm", Vector3(0.39, 1.22, 0.0), Vector3(0.16, 0.56, 0.17), _outfit_color)
    _left_leg = _build_limb("LeftLeg", Vector3(-0.16, 0.43, 0.0), Vector3(0.18, 0.55, 0.2), Color(0.12, 0.17, 0.24))
    _right_leg = _build_limb("RightLeg", Vector3(0.16, 0.43, 0.0), Vector3(0.18, 0.55, 0.2), Color(0.12, 0.17, 0.24))
    _add_box("LeftBoot", Vector3(-0.16, 0.12, -0.08), Vector3(0.22, 0.2, 0.38), Color(0.08, 0.11, 0.16))
    _add_box("RightBoot", Vector3(0.16, 0.12, -0.08), Vector3(0.22, 0.2, 0.38), Color(0.08, 0.11, 0.16))
    _base_position = position

func _build_anime_eye(side_name: String, x_position: float) -> void:
    _add_sphere("Eye_White_" + side_name, Vector3(x_position, 1.96, -0.285), Vector3(0.078, 0.105, 0.035), Color(0.97, 0.98, 1.0))
    _add_sphere("Eye_Iris_" + side_name, Vector3(x_position, 1.955, -0.318), Vector3(0.047, 0.072, 0.025), _accent_color)
    _add_sphere("Eye_Pupil_" + side_name, Vector3(x_position, 1.952, -0.339), Vector3(0.023, 0.046, 0.018), Color(0.035, 0.055, 0.09))
    _add_sphere("Eye_Glint_" + side_name, Vector3(x_position - 0.012, 1.978, -0.355), Vector3(0.012, 0.018, 0.009), Color(1.0, 1.0, 1.0))

func _build_limb(node_name: String, limb_position: Vector3, limb_scale: Vector3, color: Color) -> Node3D:
    var pivot := Node3D.new()
    pivot.name = node_name
    pivot.position = limb_position
    add_child(pivot)
    _add_capsule_to(pivot, "Segment", Vector3(0.0, -0.23, 0.0), limb_scale, color)
    return pivot

func _add_capsule(node_name: String, at: Vector3, dimensions: Vector3, color: Color) -> MeshInstance3D:
    return _add_capsule_to(self, node_name, at, dimensions, color)

func _add_capsule_to(parent: Node3D, node_name: String, at: Vector3, dimensions: Vector3, color: Color) -> MeshInstance3D:
    var instance := MeshInstance3D.new()
    instance.name = node_name
    var mesh := CapsuleMesh.new()
    mesh.radius = 0.5
    mesh.height = 1.0
    instance.mesh = mesh
    instance.position = at
    instance.scale = dimensions
    instance.material_override = _material(color)
    parent.add_child(instance)
    return instance

func _add_sphere(node_name: String, at: Vector3, dimensions: Vector3, color: Color) -> MeshInstance3D:
    var instance := MeshInstance3D.new()
    instance.name = node_name
    instance.mesh = SphereMesh.new()
    instance.position = at
    instance.scale = dimensions
    instance.material_override = _material(color)
    add_child(instance)
    return instance

func _add_tapered_hair_spike(node_name: String, at: Vector3, dimensions: Vector3, color: Color) -> MeshInstance3D:
    # CylinderMesh supports independent top/bottom radii in Godot 4.8.
    var instance := MeshInstance3D.new()
    instance.name = node_name
    var mesh := CylinderMesh.new()
    mesh.top_radius = 0.015
    mesh.bottom_radius = 0.5
    mesh.height = 1.0
    instance.mesh = mesh
    instance.position = at
    instance.scale = dimensions
    instance.material_override = _material(color)
    add_child(instance)
    return instance

func _add_box(node_name: String, at: Vector3, dimensions: Vector3, color: Color) -> MeshInstance3D:
    var instance := MeshInstance3D.new()
    instance.name = node_name
    var mesh := BoxMesh.new()
    mesh.size = dimensions
    instance.mesh = mesh
    instance.position = at
    instance.material_override = _material(color)
    add_child(instance)
    return instance

func _material(color: Color) -> StandardMaterial3D:
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.roughness = 0.72
    material.diffuse_mode = BaseMaterial3D.DIFFUSE_TOON
    material.specular_mode = BaseMaterial3D.SPECULAR_TOON
    material.rim_enabled = true
    material.rim = 0.22
    material.rim_tint = 0.72
    return material

func _apply_material(instance: MeshInstance3D, color: Color) -> void:
    var material := _material(color)
    instance.material_override = material

func _process(delta: float) -> void:
    _clock += delta
    var movement := 0.0
    var actor := get_parent()
    if actor is CharacterBody3D:
        movement = Vector2(actor.velocity.x, actor.velocity.z).length()
    if _external_character != null:
        if movement > 4.0:
            _play_external_animation("run")
        elif movement > 0.15:
            _play_external_animation("walk")
        else:
            _play_external_animation("idle")
        return
    var gait := clampf(movement / 4.5, 0.0, 1.0)
    position.y = _base_position.y + sin(_clock * (2.4 + gait * 7.0)) * (0.018 + gait * 0.035)
    if _left_arm != null:
        _left_arm.rotation.x = sin(_clock * (2.4 + gait * 7.0)) * gait * 0.62
        _right_arm.rotation.x = -_left_arm.rotation.x
        _left_leg.rotation.x = -_left_arm.rotation.x * 0.72
        _right_leg.rotation.x = _left_arm.rotation.x * 0.72
