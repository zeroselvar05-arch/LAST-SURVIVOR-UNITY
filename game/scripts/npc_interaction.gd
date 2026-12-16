extends Area3D
class_name LastSurvivorNPCInteraction

signal message_requested(message: String)
signal focus_changed(display_name: String, is_focused: bool)

@export var npc_id: String = ""
@export var display_name: String = "Wayfinder"
@export var quest_step_id: String = ""
@export_multiline var dialogue: String = ""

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
    if QuestManager.complete_step(quest_step_id):
        message_requested.emit(dialogue)
    else:
        message_requested.emit(display_name + ": " + "Keep exploring; your Atlas records the steps you have already completed.")
    get_viewport().set_input_as_handled()
