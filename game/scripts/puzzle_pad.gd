extends Area3D
class_name LastSurvivorPuzzlePad

signal activated(pad_id: int, display_name: String)

@export var pad_id: int = 0
@export var display_name: String = "Beacon"

var player_in_range: bool = false

func _ready() -> void:
    collision_layer = 0
    collision_mask = 1
    monitoring = true
    body_entered.connect(_on_body_entered)
    body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node3D) -> void:
    if body.is_in_group("player"):
        player_in_range = true

func _on_body_exited(body: Node3D) -> void:
    if body.is_in_group("player"):
        player_in_range = false

func _unhandled_input(event: InputEvent) -> void:
    if player_in_range and event.is_action_pressed("interact") and not event.is_echo():
        activated.emit(pad_id, display_name)
        get_viewport().set_input_as_handled()
