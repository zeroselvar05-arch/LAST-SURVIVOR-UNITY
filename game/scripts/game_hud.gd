extends CanvasLayer
class_name LastSurvivorGameHUD

var status_label: Label
var prompt_label: Label
var message_label: Label
var message_time_left: float = 0.0
var touch_controls: Control

func _ready() -> void:
    var overlay := Control.new()
    overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(overlay)

    status_label = Label.new()
    status_label.position = Vector2(24.0, 20.0)
    status_label.size = Vector2(700.0, 112.0)
    status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    status_label.add_theme_font_size_override("font_size", 20)
    status_label.add_theme_color_override("font_color", Color(0.96, 0.97, 0.88))
    status_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
    overlay.add_child(status_label)

    prompt_label = Label.new()
    prompt_label.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    prompt_label.position = Vector2(-260.0, -160.0)
    prompt_label.size = Vector2(520.0, 40.0)
    prompt_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    prompt_label.add_theme_font_size_override("font_size", 20)
    prompt_label.add_theme_color_override("font_color", Color(1.0, 0.91, 0.67))
    prompt_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
    overlay.add_child(prompt_label)

    message_label = Label.new()
    message_label.set_anchors_preset(Control.PRESET_CENTER_TOP)
    message_label.position = Vector2(-360.0, 142.0)
    message_label.size = Vector2(720.0, 100.0)
    message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    message_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    message_label.add_theme_font_size_override("font_size", 18)
    message_label.add_theme_color_override("font_color", Color(0.92, 0.96, 0.92))
    message_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
    overlay.add_child(message_label)

    for item in get_tree().get_nodes_in_group("interactables"):
        if item.has_signal("message_requested"):
            item.message_requested.connect(_on_message_requested)
        if item.has_signal("focus_changed"):
            item.focus_changed.connect(_on_focus_changed)
        if item.has_signal("discovered"):
            item.discovered.connect(_on_discovered)

    QuestManager.quest_completed.connect(_on_quest_completed)
    CharacterAbilityManager.character_changed.connect(_on_character_changed)
    CharacterAbilityManager.ability_feedback.connect(_on_ability_feedback)
    CharacterAbilityManager.apply_selected_character()

    touch_controls = preload("res://scripts/touch_controls.gd").new()
    touch_controls.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(touch_controls)
    _refresh_status()

func _process(delta: float) -> void:
    if message_time_left > 0.0:
        message_time_left -= delta
        if message_time_left <= 0.0:
            message_label.text = ""
    _refresh_status()

func _refresh_status() -> void:
    status_label.text = "VERDANT REACH   •   ATLAS %d / 5\n%s  •  %s\n%s\n%s" % [
        ProgressStore.get_discovered_count(),
        CharacterAbilityManager.get_current_character_name(),
        CharacterAbilityManager.get_current_ability_name(),
        QuestManager.get_current_quest_name(),
        QuestManager.get_current_objective()
    ]

func _on_focus_changed(display_name: String, is_focused: bool) -> void:
    if is_focused:
        prompt_label.text = "ACTIVATE / SPEAK  •  " + display_name
    else:
        prompt_label.text = ""

func _on_discovered(display_name: String, discovery_text: String) -> void:
    _on_message_requested("ATLAS UPDATED  •  " + display_name + "\n" + discovery_text)

func _on_message_requested(message: String) -> void:
    message_label.text = message
    message_time_left = 5.0
    _refresh_status()

func _on_quest_completed(quest_name: String, reward_names: Array[String]) -> void:
    var message := "QUEST COMPLETE  •  " + quest_name
    if not reward_names.is_empty():
        message += "\nRewards unlocked: " + str(reward_names.size())
    _on_message_requested(message)

func _on_character_changed(character_name: String, ability_name: String) -> void:
    _on_message_requested(character_name + " selected  •  " + ability_name)

func _on_ability_feedback(message: String) -> void:
    _on_message_requested(message)
