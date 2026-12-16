extends CharacterBody3D
class_name LastSurvivorPlayerController

@export var move_speed: float = 5.2
@export var acceleration: float = 18.0
@export var jump_velocity: float = 6.5
@export var mouse_sensitivity: float = 0.003
@export var min_pitch_degrees: float = -55.0
@export var max_pitch_degrees: float = 25.0

@onready var camera_pivot: Node3D = $CameraPivot

var gravity: float = float(ProjectSettings.get_setting("physics/3d/default_gravity"))

func _ready() -> void:
    Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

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
    var target_velocity := direction * move_speed
    velocity.x = move_toward(velocity.x, target_velocity.x, acceleration * delta)
    velocity.z = move_toward(velocity.z, target_velocity.z, acceleration * delta)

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
    camera_pivot.rotation.y -= relative_motion.x * mouse_sensitivity
    camera_pivot.rotation.x -= relative_motion.y * mouse_sensitivity
    camera_pivot.rotation.x = clampf(
        camera_pivot.rotation.x,
        deg_to_rad(min_pitch_degrees),
        deg_to_rad(max_pitch_degrees)
    )
