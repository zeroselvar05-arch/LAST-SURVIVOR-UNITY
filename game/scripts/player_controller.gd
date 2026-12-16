extends CharacterBody3D
class_name LastSurvivorPlayerController

@export var move_speed: float = 5.2
@export var sprint_speed: float = 7.4
@export var acceleration: float = 18.0
@export var sprint_acceleration: float = 24.0
@export var jump_velocity: float = 6.5
@export var mouse_sensitivity: float = 0.003
@export var min_pitch_degrees: float = -55.0
@export var max_pitch_degrees: float = 25.0

@onready var camera_pivot: Node3D = $CameraPivot
@onready var body_mesh: MeshInstance3D = _resolve_body_mesh()

var gravity: float = float(ProjectSettings.get_setting("physics/3d/default_gravity"))

func _ready() -> void:
    Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
    var ability_manager := get_node_or_null("/root/CharacterAbilityManager")
    if ability_manager != null:
        apply_character_profile(ability_manager.get_current_profile())

func _resolve_body_mesh() -> MeshInstance3D:
    var mesh := get_node_or_null("BodyMesh") as MeshInstance3D
    if mesh == null:
        mesh = get_node_or_null("Visual") as MeshInstance3D
    return mesh

func _physics_process(delta: float) -> void:
    if not is_on_floor():
        velocity.y -= gravity * delta
    elif Input.is_action_just_pressed("jump"):
        velocity.y = jump_velocity

    var input_vector := Input.get_vector(
        "move_left",
        "move_right",
        "move_forward",
        "move_back"
    )
    var camera_basis := camera_pivot.global_transform.basis
    var forward := -camera_basis.z
    var right := camera_basis.x
    forward.y = 0.0
    right.y = 0.0
    forward = forward.normalized()
    right = right.normalized()

    var direction := (right * input_vector.x + forward * -input_vector.y).normalized()
    var sprinting := Input.is_action_pressed("sprint") and input_vector.length_squared() > 0.01
    var current_speed := sprint_speed if sprinting else move_speed
    var current_acceleration := sprint_acceleration if sprinting else acceleration
    var target_velocity := direction * current_speed
    velocity.x = move_toward(velocity.x, target_velocity.x, current_acceleration * delta)
    velocity.z = move_toward(velocity.z, target_velocity.z, current_acceleration * delta)

    if direction.length_squared() > 0.001:
        var target_yaw := atan2(-direction.x, -direction.z)
        rotation.y = lerp_angle(rotation.y, target_yaw, minf(1.0, 10.0 * delta))

    move_and_slide()

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
        Input.mouse_mode = Input.MOUSE_MODE_CAPTURED if event.pressed else Input.MOUSE_MODE_VISIBLE
    elif event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
        _apply_look(event.relative)

func apply_touch_look(relative_motion: Vector2) -> void:
    _apply_look(relative_motion * 1.25)

func _apply_look(relative_motion: Vector2) -> void:
    var settings_store := get_node_or_null("/root/SettingsStore")
    var sensitivity := float(settings_store.get("camera_sensitivity")) if settings_store != null else mouse_sensitivity
    camera_pivot.rotation.y -= relative_motion.x * sensitivity
    camera_pivot.rotation.x -= relative_motion.y * sensitivity
    camera_pivot.rotation.x = clampf(
        camera_pivot.rotation.x,
        deg_to_rad(min_pitch_degrees),
        deg_to_rad(max_pitch_degrees)
    )

func apply_character_profile(profile: Dictionary) -> void:
    var character_id := str(profile.get("id", "aerin"))
    var accent := Color(0.66, 0.82, 0.91)
    match character_id:
        "rowan":
            accent = Color(0.34, 0.62, 0.39)
        "sora":
            accent = Color(0.62, 0.49, 0.82)
        "nami":
            accent = Color(0.22, 0.72, 0.78)
    var material := StandardMaterial3D.new()
    material.albedo_color = accent
    material.roughness = 0.72
    if body_mesh != null and is_instance_valid(body_mesh):
        body_mesh.material_override = material
    var anime_visual := get_node_or_null("AnimeVisual")
    if anime_visual != null and anime_visual.has_method("set_character_profile"):
        anime_visual.set_character_profile(profile)

func perform_breeze_step() -> bool:
    var forward := -camera_pivot.global_transform.basis.z
    forward.y = 0.0
    forward = forward.normalized()
    velocity.x += forward.x * 7.5
    velocity.z += forward.z * 7.5
    velocity.y = maxf(velocity.y, 2.0)
    return true

func perform_root_bridge() -> bool:
    var forward := -camera_pivot.global_transform.basis.z
    forward.y = 0.0
    forward = forward.normalized()
    var bridge_position := global_position + forward * 4.0
    bridge_position.y = 0.22
    _spawn_temporary_platform(bridge_position, Vector3(6.0, 0.4, 2.2), Color(0.35, 0.58, 0.32), 8.0)
    return true

func perform_echo_reveal() -> bool:
    var revealed_count := 0
    for marker in get_tree().get_nodes_in_group("discoveries"):
        if marker.has_method("reveal_for"):
            marker.reveal_for(5.0)
            revealed_count += 1
    return revealed_count > 0

func perform_tide_steps() -> bool:
    var forward := -camera_pivot.global_transform.basis.z
    var right := camera_pivot.global_transform.basis.x
    forward.y = 0.0
    right.y = 0.0
    forward = forward.normalized()
    right = right.normalized()
    for index in range(1, 4):
        var side_offset := 0.0 if index == 2 else (0.55 if index == 1 else -0.55)
        var platform_position := global_position + forward * (2.5 * float(index)) + right * side_offset
        platform_position.y = 0.18
        _spawn_temporary_platform(platform_position, Vector3(2.2, 0.38, 2.2), Color(0.18, 0.67, 0.76), 8.0)
    return true

func _spawn_temporary_platform(world_position: Vector3, platform_size: Vector3, color: Color, lifetime: float) -> void:
    var platform := StaticBody3D.new()
    platform.name = "TemporaryTraversalPlatform"

    var platform_mesh := MeshInstance3D.new()
    var box_mesh := BoxMesh.new()
    box_mesh.size = platform_size
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.roughness = 0.65
    platform_mesh.mesh = box_mesh
    platform_mesh.material_override = material
    platform.add_child(platform_mesh)

    var collision := CollisionShape3D.new()
    var box_shape := BoxShape3D.new()
    box_shape.size = platform_size
    collision.shape = box_shape
    platform.add_child(collision)

    get_tree().current_scene.add_child(platform)
    platform.global_position = world_position
    platform.global_rotation.y = rotation.y
    _remove_platform_after(platform, lifetime)

func _remove_platform_after(platform: Node, lifetime: float) -> void:
    await get_tree().create_timer(lifetime).timeout
    if is_instance_valid(platform):
        platform.queue_free()
