extends Area3D
class_name LastSurvivorCanopyLensPuzzle

signal message_requested(message: String)
signal focus_changed(display_name: String, is_focused: bool)
signal discovered(display_name: String, discovery_text: String)

@export var marker_id: String = "canopy_observatory"
@export var display_name: String = "Canopy Observatory"
@export_multiline var discovery_text: String = "The observatory lens reveals the old route through Verdant Reach."
@export var target_sequence: Array[int] = [1, 2, 0]

var player_in_range: bool = false
var current_index: int = 0
var solved: bool = false

func _ready() -> void:
    collision_layer = 0
    collision_mask = 1
    monitoring = true
    solved = ProgressStore.has_completed_quest_step("record_route")
    if solved:
        current_index = target_sequence.size()
    body_entered.connect(_on_body_entered)
    body_exited.connect(_on_body_exited)
    for child in get_children():
        if child is LastSurvivorPuzzlePad:
            child.activated.connect(_on_pad_activated)

func _on_body_entered(body: Node3D) -> void:
    if not body.is_in_group("player"):
        return
    player_in_range = true
    focus_changed.emit(display_name, true)
    if ProgressStore.is_quest_completed("first_waymark") and not ProgressStore.has_completed_quest_step("reach_observatory"):
        QuestManager.complete_step("reach_observatory")
        message_requested.emit("The inscription reads: LEAF → TIDE → SKY. Visit the three beacons in that order and activate each one.")

func _on_body_exited(body: Node3D) -> void:
    if body.is_in_group("player"):
        player_in_range = false
        focus_changed.emit(display_name, false)

func _on_pad_activated(pad_id: int, pad_name: String) -> void:
    if player_in_range:
        submit_pad(pad_id)

func submit_pad(pad_id: int) -> bool:
    if solved:
        message_requested.emit(display_name + " is already recorded in your Atlas.")
        return false
    if not ProgressStore.is_quest_completed("first_waymark"):
        message_requested.emit("Restore Riverglass Crossing before using the observatory.")
        return false
    if not ProgressStore.has_completed_quest_step("reach_observatory"):
        QuestManager.complete_step("reach_observatory")

    if current_index < target_sequence.size() and pad_id == target_sequence[current_index]:
        current_index += 1
        if current_index >= target_sequence.size():
            solved = true
            QuestManager.complete_step("align_lens")
            QuestManager.complete_step("record_route")
            ProgressStore.discover_marker(marker_id)
            message_requested.emit("The lens is aligned. The old route is now visible in the Atlas.")
            discovered.emit(display_name, discovery_text)
        else:
            message_requested.emit("Beacon %d of 3 aligned." % current_index)
        return true

    current_index = 0
    message_requested.emit("The beacons fell out of sequence. The lens resets; follow the inscription and try again.")
    return false

func reveal_for(duration: float) -> void:
    var beacon: Variant = get_meta("beacon_mesh", null)
    if not is_instance_valid(beacon) or not (beacon is MeshInstance3D):
        return
    var material := beacon.material_override as StandardMaterial3D
    if material == null:
        return
    material.emission_energy_multiplier = 1.4 if SettingsStore.reduced_effects else 2.4
    var effect_duration := minf(duration, 2.0) if SettingsStore.reduced_effects else duration
    await get_tree().create_timer(effect_duration).timeout
    if is_instance_valid(material):
        material.emission_energy_multiplier = 0.7
