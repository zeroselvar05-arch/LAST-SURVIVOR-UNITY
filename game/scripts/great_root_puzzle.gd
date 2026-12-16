extends Area3D
class_name LastSurvivorGreatRootPuzzle

signal message_requested(message: String)
signal focus_changed(display_name: String, is_focused: bool)
signal discovered(display_name: String, discovery_text: String)

@export var marker_id := "great_root"
@export var display_name := "The Great Root"
@export_multiline var discovery_text := "The Great Root's signal reconnects Verdant Reach to the Shattered Atlas."
@export var target_sequence: Array[int] = [1, 0, 2]

var player_in_range := false
var fragment_index := 0
var signal_confirmed := false

func _ready() -> void:
    collision_layer = 0
    collision_mask = 1
    signal_confirmed = ProgressStore.has_completed_quest_step("complete_signal")
    if signal_confirmed:
        fragment_index = target_sequence.size()
    body_entered.connect(_on_body_entered)
    body_exited.connect(_on_body_exited)
    for child in get_children():
        if child is LastSurvivorPuzzlePad:
            child.activated.connect(_on_pad_activated)

func _prerequisites_met() -> bool:
    return ProgressStore.is_quest_completed("eyes_above_canopy") and ProgressStore.is_quest_completed("symbols_in_stone") and ProgressStore.is_quest_completed("through_the_mist")

func _on_body_entered(body: Node3D) -> void:
    if not body.is_in_group("player"):
        return
    player_in_range = true
    focus_changed.emit(display_name, true)
    if not _prerequisites_met():
        message_requested.emit("The Great Root awaits the three restored records: Observatory, Shrine, and Mistfall.")
        return
    if not ProgressStore.has_completed_quest_step("reach_great_root"):
        QuestManager.complete_step("reach_great_root")
    if signal_confirmed:
        message_requested.emit("The Atlas signal is restored. Verdant Reach is complete.")
    else:
        message_requested.emit("Place the records in order: CANOPY, ORIGIN, MIST. Then confirm the signal.")

func _on_body_exited(body: Node3D) -> void:
    if body.is_in_group("player"):
        player_in_range = false
        focus_changed.emit(display_name, false)

func _on_pad_activated(pad_id: int, _pad_name: String) -> void:
    if not player_in_range:
        return
    submit_fragment(pad_id)

func submit_fragment(fragment_id: int) -> bool:
    if not _prerequisites_met():
        message_requested.emit("Restore all three routes before approaching the Great Root.")
        return false
    if signal_confirmed:
        return false
    if not ProgressStore.has_completed_quest_step("reach_great_root"):
        QuestManager.complete_step("reach_great_root")
    if fragment_id == 3:
        if fragment_index != target_sequence.size():
            message_requested.emit("Place all three Atlas records before confirming the signal.")
            return false
        if QuestManager.complete_step("complete_signal"):
            signal_confirmed = true
            ProgressStore.discover_marker(marker_id)
            message_requested.emit("The Great Root awakens. Verdant Reach is restored!")
            discovered.emit(display_name, discovery_text)
            return true
        return false
    if fragment_index >= target_sequence.size():
        return false
    if fragment_id != target_sequence[fragment_index]:
        fragment_index = 0
        message_requested.emit("The records do not align. The sequence resets: CANOPY, ORIGIN, MIST.")
        return false
    fragment_index += 1
    if fragment_index == target_sequence.size():
        QuestManager.complete_step("place_fragments")
        message_requested.emit("All three Atlas records are in place. Confirm the restored signal.")
    else:
        message_requested.emit("Atlas record %d of 3 placed." % fragment_index)
    return true

func reveal_for(duration: float) -> void:
    var beacon: Variant = get_meta("beacon_mesh", null)
    if not is_instance_valid(beacon) or not (beacon is MeshInstance3D):
        return
    var material := beacon.material_override as StandardMaterial3D
    if material == null:
        return
    material.emission_energy_multiplier = 1.2 if SettingsStore.reduced_effects else 2.6
    var effect_duration := minf(duration, 2.0) if SettingsStore.reduced_effects else duration
    await get_tree().create_timer(effect_duration).timeout
    if is_instance_valid(material):
        material.emission_energy_multiplier = 0.7
