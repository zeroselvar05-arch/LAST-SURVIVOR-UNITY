extends Area3D
class_name LastSurvivorShrineSymbolPuzzle

signal message_requested(message: String)
signal focus_changed(display_name: String, is_focused: bool)
signal discovered(display_name: String, discovery_text: String)

@export var marker_id: String = "forgotten_shrine"
@export var display_name: String = "The Forgotten Shrine"
@export_multiline var discovery_text: String = "The shrine's origin record is now preserved in the Atlas."
@export var target_sequence: Array[int] = [0, 2, 1]

var player_in_range: bool = false
var current_index: int = 0
var solved: bool = false

func _ready() -> void:
    collision_layer = 0
    collision_mask = 1
    monitoring = true
    solved = ProgressStore.has_completed_quest_step("decode_symbols")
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
        message_requested.emit("Restore Riverglass Crossing before studying the shrine.")
        return
    if not ProgressStore.has_completed_quest_step("find_shrine"):
        QuestManager.complete_step("find_shrine")
    message_requested.emit("Keeper Elin's clue: follow the carved order — MOON, RIVER, LEAF. Activate the matching stone seals.")

func _on_body_exited(body: Node3D) -> void:
    if body.is_in_group("player"):
        player_in_range = false
        focus_changed.emit(display_name, false)

func _on_pad_activated(pad_id: int, _pad_name: String) -> void:
    if player_in_range:
        submit_symbol(pad_id)

func submit_symbol(symbol_id: int) -> bool:
    if solved:
        message_requested.emit(display_name + " is already recorded in your Atlas.")
        return false
    if not ProgressStore.is_quest_completed("first_waymark"):
        message_requested.emit("Restore Riverglass Crossing before using the shrine.")
        return false
    if not ProgressStore.has_completed_quest_step("speak_keeper"):
        message_requested.emit("Speak with Keeper Elin to learn the shrine's symbol order.")
        return false
    if not ProgressStore.has_completed_quest_step("find_shrine"):
        QuestManager.complete_step("find_shrine")

    if current_index < target_sequence.size() and symbol_id == target_sequence[current_index]:
        current_index += 1
        if current_index >= target_sequence.size():
            solved = true
            if QuestManager.complete_step("decode_symbols"):
                ProgressStore.discover_marker(marker_id)
                message_requested.emit("The seals resonate. The shrine's origin record is now in your Atlas.")
                discovered.emit(display_name, discovery_text)
            return true
        message_requested.emit("Symbol seal %d of 3 is aligned." % current_index)
        return true

    current_index = 0
    message_requested.emit("The symbols do not match. The sequence resets; review Keeper Elin's clue.")
    return false

func reveal_for(duration: float) -> void:
    var effect_duration := minf(duration, 2.0) if SettingsStore.reduced_effects else duration
    await get_tree().create_timer(effect_duration).timeout
