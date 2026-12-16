extends Area3D
class_name LastSurvivorBasinRoutePuzzle

signal message_requested(message: String)
signal focus_changed(display_name: String, is_focused: bool)
signal discovered(display_name: String, discovery_text: String)

@export var marker_id: String = "mistfall_basin"
@export var display_name: String = "Mistfall Basin"
@export_multiline var discovery_text: String = "The basin route is restored and recorded in the Atlas."
@export var target_sequence: Array[int] = [2, 0, 1]

var player_in_range := false
var route_index := 0
var route_complete := false
var beacon_restored := false

func _ready() -> void:
    collision_layer = 0
    collision_mask = 1
    monitoring = true
    route_complete = ProgressStore.has_completed_quest_step("follow_lights")
    beacon_restored = ProgressStore.has_completed_quest_step("restore_beacon")
    if route_complete:
        route_index = target_sequence.size()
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
        message_requested.emit("Restore Riverglass Crossing before entering the basin.")
        return
    if not ProgressStore.has_completed_quest_step("enter_basin"):
        QuestManager.complete_step("enter_basin")
    if beacon_restored:
        message_requested.emit("The Mistfall beacon is restored. Its safe route is recorded.")
    elif route_complete:
        message_requested.emit("The route lights are aligned. Activate the central beacon to reconnect the path.")
    else:
        message_requested.emit("Follow the basin lights in order: TIDE, MOON, LEAF.")

func _on_body_exited(body: Node3D) -> void:
    if body.is_in_group("player"):
        player_in_range = false
        focus_changed.emit(display_name, false)

func _on_pad_activated(pad_id: int, _pad_name: String) -> void:
    if not player_in_range:
        return
    if pad_id == 3:
        restore_beacon()
    else:
        submit_light(pad_id)

func submit_light(pad_id: int) -> bool:
    if route_complete:
        return false
    if not ProgressStore.is_quest_completed("first_waymark"):
        message_requested.emit("The basin is waiting for the first waymark to be restored.")
        return false
    if pad_id == target_sequence[route_index]:
        route_index += 1
        if route_index >= target_sequence.size():
            route_complete = QuestManager.complete_step("follow_lights")
            message_requested.emit("The mist parts. The old side path is revealed; activate the central beacon.")
        else:
            message_requested.emit("Route light %d of 3 aligned." % route_index)
        return true
    route_index = 0
    message_requested.emit("That light is out of sequence. The route resets; follow TIDE, MOON, LEAF.")
    return false

func restore_beacon() -> bool:
    if beacon_restored:
        message_requested.emit("The basin beacon is already restored.")
        return false
    if not route_complete:
        message_requested.emit("Align all three route lights before restoring the beacon.")
        return false
    if QuestManager.complete_step("restore_beacon"):
        beacon_restored = true
        ProgressStore.discover_marker(marker_id)
        message_requested.emit("The Mistfall beacon shines again. The basin is now recorded in your Atlas.")
        discovered.emit(display_name, discovery_text)
        return true
    return false

func reveal_for(duration: float) -> void:
    var effect_duration := minf(duration, 2.0) if SettingsStore.reduced_effects else duration
    await get_tree().create_timer(effect_duration).timeout
