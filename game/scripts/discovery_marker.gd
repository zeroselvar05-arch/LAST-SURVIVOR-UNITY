extends Area3D
class_name AtlasDiscoveryMarker

signal discovered(display_name: String, discovery_text: String)
signal focus_changed(display_name: String, is_focused: bool)
signal message_requested(message: String)

@export var marker_id: String = ""
@export var display_name: String = "Unknown Waymark"
@export_multiline var discovery_text: String = ""
@export var inspect_step_id: String = ""
@export var activate_step_id: String = ""

var player_in_range: bool = false
var inspected: bool = false

func _ready() -> void:
    collision_layer = 0
    collision_mask = 1
    monitoring = true
    inspected = not inspect_step_id.is_empty() and ProgressStore.has_completed_quest_step(inspect_step_id)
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

    if ProgressStore.is_discovered(marker_id):
        message_requested.emit(display_name + " is already recorded in your Atlas.")
        get_viewport().set_input_as_handled()
        return

    if not inspect_step_id.is_empty() and not inspected:
        inspected = true
        QuestManager.complete_step(inspect_step_id)
        message_requested.emit("You inspect the old stone marker. Activate it to add this place to your Atlas.")
        get_viewport().set_input_as_handled()
        return

    if not activate_step_id.is_empty():
        QuestManager.complete_step(activate_step_id)
    if ProgressStore.discover_marker(marker_id):
        discovered.emit(display_name, discovery_text)
        message_requested.emit("Atlas updated: " + display_name + ".")
    get_viewport().set_input_as_handled()

func reveal_for(duration: float) -> void:
    var beacon: Variant = get_meta("beacon_mesh", null)
    if not is_instance_valid(beacon) or not beacon is MeshInstance3D:
        return
    var material := beacon.material_override as StandardMaterial3D
    if material == null:
        return
    material.emission_energy_multiplier = 1.4 if SettingsStore.reduced_effects else 2.4
    var effect_duration := minf(duration, 2.0) if SettingsStore.reduced_effects else duration
    await get_tree().create_timer(effect_duration).timeout
    if is_instance_valid(material):
        material.emission_energy_multiplier = 0.7
