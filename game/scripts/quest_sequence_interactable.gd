extends Area3D
class_name LastSurvivorQuestSequence

signal message_requested(message: String)
signal focus_changed(display_name: String, is_focused: bool)
signal discovered(display_name: String, discovery_text: String)

@export var marker_id: String = ""
@export var display_name: String = "Atlas Landmark"
@export_multiline var discovery_text: String = ""
@export var step_ids: Array[String] = []
@export var step_messages: Array[String] = []
@export var required_quest_ids: Array[String] = []
@export var required_step_ids: Array[String] = []
@export var auto_complete_first_step: bool = true

var player_in_range: bool = false
var step_index: int = 0

func _ready() -> void:
    collision_layer = 0
    collision_mask = 1
    monitoring = true
    _sync_step_index()
    body_entered.connect(_on_body_entered)
    body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node3D) -> void:
    if not body.is_in_group("player"):
        return
    player_in_range = true
    focus_changed.emit(display_name, true)
    if auto_complete_first_step and step_index == 0 and _requirements_met(false):
        _advance_sequence()

func _on_body_exited(body: Node3D) -> void:
    if body.is_in_group("player"):
        player_in_range = false
        focus_changed.emit(display_name, false)

func _unhandled_input(event: InputEvent) -> void:
    if not player_in_range or not event.is_action_pressed("interact") or event.is_echo():
        return
    if not _requirements_met(true):
        message_requested.emit(_blocked_message())
        get_viewport().set_input_as_handled()
        return
    _advance_sequence()
    get_viewport().set_input_as_handled()

func _requirements_met(check_required_steps: bool) -> bool:
    for quest_id in required_quest_ids:
        if not ProgressStore.is_quest_completed(quest_id):
            return false
    if check_required_steps:
        for step_id in required_step_ids:
            if not ProgressStore.has_completed_quest_step(step_id):
                return false
    return true

func _blocked_message() -> String:
    if not required_quest_ids.is_empty():
        return "This Atlas landmark is still quiet. Restore the other waymarks first."
    if not required_step_ids.is_empty():
        return "The symbols need Keeper Elin's guidance. Speak with the archivist first."
    return "The waymark is not ready yet."

func _advance_sequence() -> void:
    _sync_step_index()
    if step_index >= step_ids.size():
        message_requested.emit(display_name + " is already recorded in your Atlas.")
        return

    var current_step := step_ids[step_index]
    if not QuestManager.complete_step(current_step):
        _sync_step_index()
        return

    var message := display_name + " — recorded progress."
    if step_index < step_messages.size() and not step_messages[step_index].is_empty():
        message = step_messages[step_index]
    step_index += 1
    message_requested.emit(message)

    if step_index >= step_ids.size():
        if ProgressStore.discover_marker(marker_id):
            discovered.emit(display_name, discovery_text)

func _sync_step_index() -> void:
    step_index = 0
    while step_index < step_ids.size() and ProgressStore.has_completed_quest_step(step_ids[step_index]):
        step_index += 1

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
