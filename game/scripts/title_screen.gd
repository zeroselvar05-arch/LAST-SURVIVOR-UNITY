extends Control

func _ready() -> void:
    set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    var background := ColorRect.new()
    background.color = Color(0.035, 0.075, 0.09)
    background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(background)

    var center := CenterContainer.new()
    center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(center)

    var panel := PanelContainer.new()
    panel.custom_minimum_size = Vector2(500.0, 0.0)
    center.add_child(panel)

    var layout := VBoxContainer.new()
    layout.add_theme_constant_override("separation", 16)
    panel.add_child(layout)

    var title := Label.new()
    title.text = "LAST SURVIVOR"
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 42)
    layout.add_child(title)

    var subtitle := Label.new()
    subtitle.text = "A journey through the Shattered Atlas"
    subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    subtitle.add_theme_font_size_override("font_size", 18)
    layout.add_child(subtitle)

    var start_button := _make_button("START NEW JOURNEY")
    start_button.pressed.connect(_start_new_journey)
    layout.add_child(start_button)

    var battle_button := _make_button("ENTER BATTLE ARENA")
    battle_button.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/battle_royale_arena.tscn"))
    layout.add_child(battle_button)

    var continue_button := _make_button("CONTINUE")
    continue_button.disabled = not ProgressStore.has_save_data()
    continue_button.pressed.connect(_continue_journey)
    layout.add_child(continue_button)

    var characters_button := _make_button("CHARACTERS")
    characters_button.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/character_select_screen.tscn"))
    layout.add_child(characters_button)

    var settings_button := _make_button("SETTINGS")
    settings_button.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/settings_screen.tscn"))
    layout.add_child(settings_button)

    var footer := Label.new()
    footer.text = "Explore • Discover • Restore"
    footer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    footer.add_theme_font_size_override("font_size", 15)
    layout.add_child(footer)

func _make_button(caption: String) -> Button:
    var button := Button.new()
    button.text = caption
    button.custom_minimum_size = Vector2(420.0, 58.0)
    button.add_theme_font_size_override("font_size", 20)
    return button

func _start_new_journey() -> void:
    ProgressStore.reset_progress()
    get_tree().change_scene_to_file("res://scenes/main.tscn")

func _continue_journey() -> void:
    get_tree().change_scene_to_file("res://scenes/main.tscn")
