extends CanvasLayer
class_name LastSurvivorGameHUD

var status_label: Label
var prompt_label: Label
var message_label: Label
var message_time_left: float = 0.0
var touch_controls: Control
var pause_panel: PanelContainer

func _ready() -> void:
    process_mode = Node.PROCESS_MODE_ALWAYS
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

    var pause_button := Button.new()
    pause_button.text = "Ⅱ"
    pause_button.set_anchors_preset(Control.PRESET_CENTER_TOP)
    pause_button.position = Vector2(-38.0, 18.0)
    pause_button.custom_minimum_size = Vector2(76.0, 54.0)
    pause_button.add_theme_font_size_override("font_size", 24)
    pause_button.pressed.connect(_toggle_pause)
    overlay.add_child(pause_button)

    pause_panel = PanelContainer.new()
    pause_panel.name = "PausePanel"
    pause_panel.set_anchors_preset(Control.PRESET_CENTER)
    pause_panel.offset_left = -220.0
    pause_panel.offset_top = -190.0
    pause_panel.offset_right = 220.0
    pause_panel.offset_bottom = 190.0
    pause_panel.visible = false
    pause_panel.process_mode = Node.PROCESS_MODE_ALWAYS
    pause_panel.mouse_filter = Control.MOUSE_FILTER_STOP
    overlay.add_child(pause_panel)

    var pause_layout := VBoxContainer.new()
    pause_layout.add_theme_constant_override("separation", 14)
    pause_panel.add_child(pause_layout)

    var pause_title := Label.new()
    pause_title.text = "PAUSED"
    pause_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    pause_title.add_theme_font_size_override("font_size", 30)
    pause_layout.add_child(pause_title)

    var resume_button := _make_pause_button("RESUME")
    resume_button.pressed.connect(_resume_game)
    pause_layout.add_child(resume_button)

    var title_button := _make_pause_button("RETURN TO TITLE")
    title_button.pressed.connect(_return_to_title)
    pause_layout.add_child(title_button)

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

func _make_pause_button(caption: String) -> Button:
    var button := Button.new()
    button.text = caption
    button.custom_minimum_size = Vector2(360.0, 58.0)
    button.add_theme_font_size_override("font_size", 20)
    return button

func _toggle_pause() -> void:
    if get_tree().paused:
        _resume_game()
        return
    get_tree().paused = true
    if pause_panel != null:
        pause_panel.visible = true
    if touch_controls != null:
        touch_controls.visible = false

func _resume_game() -> void:
    if pause_panel != null:
        pause_panel.visible = false
    get_tree().paused = false
    if touch_controls != null:
        touch_controls.visible = true

func _return_to_title() -> void:
    get_tree().paused = false
    get_tree().change_scene_to_file("res://scenes/title_screen.tscn")

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("ui_cancel") and not event.is_echo():
        _toggle_pause()
        get_viewport().set_input_as_handled()
