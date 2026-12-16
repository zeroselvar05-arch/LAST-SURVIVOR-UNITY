extends Area3D
class_name LastSurvivorMistfallLightPuzzle

signal message_requested(message: String)
signal focus_changed(display_name: String, is_focused: bool)
signal discovered(display_name: String, discovery_text: String)

@export var marker_id: String = "mistfall_basin"
@export var display_name: String = "Mistfall Basin"
@export_multiline var discovery_text: String = "The basin's hidden path is restored and recorded in the Atlas."
@export var target_sequence: Array[int] = [2, 0, 1]

var player_in_range: bool = false
var current_index: int = 0
var solved: bool = false

func _ready() -> void:
    collision_layer = 0
    collision_mask = 1
    monitoring = true
    solved = ProgressStore.has_completed_quest_step("restore_beacon")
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
    if not ProgressStore.is_quest_completed("first_waymark"):
        message_requested.emit("The basin lights are dormant. Restore Riverglass Crossing before following them.")
        return
    if not ProgressStore.has_completed_quest_step("enter_basin"):
        QuestManager.complete_step("enter_basin")
        message_requested.emit("Three route lights shimmer through the mist. Follow the water's reflection: TIDE → MOON → LEAF.")
    elif not solved:
        message_requested.emit("The route lights are waiting. Follow the reflected sequence: TIDE → MOON → LEAF.")

func _on_body_exited(body: Node3D) -> void:
    if body.is_in_group("player"):
        player_in_range = false
        focus_changed.emit(display_name, false)

func _on_pad_activated(pad_id: int, _pad_name: String) -> void:
    if player_in_range:
        submit_light(pad_id)

func submit_light(light_id: int) -> bool:
    if solved:
        message_requested.emit(display_name + " is already restored in your Atlas.")
        return false
    if not ProgressStore.is_quest_completed("first_waymark"):
        message_requested.emit("Restore Riverglass Crossing before using the basin lights.")
        return false
    if not ProgressStore.has_completed_quest_step("enter_basin"):
        QuestManager.complete_step("enter_basin")

    if current_index < target_sequence.size() and light_id == target_sequence[current_index]:
        current_index += 1
        if current_index >= target_sequence.size():
            solved = true
            QuestManager.complete_step("follow_lights")
            QuestManager.complete_step("restore_beacon")
            ProgressStore.discover_marker(marker_id)
            message_requested.emit("The three lights join into one clear path. Mistfall Basin is restored and its route is recorded in the Atlas.")
            discovered.emit(display_name, discovery_text)
        else:
            message_requested.emit("Route light %d of 3 is aligned." % current_index)
        return true

    current_index = 0
    message_requested.emit("The reflected path fades and resets. Read the water again: TIDE → MOON → LEAF.")
    return false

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
