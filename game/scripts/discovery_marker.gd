extends Area3D
class_name AtlasDiscoveryMarker

signal discovered(display_name: String, discovery_text: String)
signal focus_changed(display_name: String, is_focused: bool)

@export var marker_id: String = ""
@export var display_name: String = "Unknown Waymark"
@export_multiline var discovery_text: String = ""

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
        focus_changed.emit(display_name, true)

func _on_body_exited(body: Node3D) -> void:
    if body.is_in_group("player"):
        player_in_range = false
        focus_changed.emit(display_name, false)

func _unhandled_input(event: InputEvent) -> void:
    if not player_in_range or not event.is_action_pressed("interact") or event.is_echo():
        return
    if ProgressStore.discover_marker(marker_id):
        discovered.emit(display_name, discovery_text)
    else:
        discovered.emit(display_name, "This Atlas entry is already recorded.")
    get_viewport().set_input_as_handled()
