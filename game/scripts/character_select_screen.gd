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
    panel.custom_minimum_size = Vector2(760.0, 0.0)
    center.add_child(panel)

    var layout := VBoxContainer.new()
    layout.add_theme_constant_override("separation", 12)
    panel.add_child(layout)

    var title := Label.new()
    title.text = "CHOOSE YOUR WAYFINDER"
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 30)
    layout.add_child(title)

    var selected_label := Label.new()
    selected_label.name = "SelectedLabel"
    selected_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    selected_label.text = "Selected: " + CharacterAbilityManager.get_current_character_name()
    layout.add_child(selected_label)

    var scroll := ScrollContainer.new()
    scroll.custom_minimum_size = Vector2(700.0, 420.0)
    layout.add_child(scroll)

    var list := VBoxContainer.new()
    list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    list.add_theme_constant_override("separation", 10)
    scroll.add_child(list)

    for profile in CharacterAbilityManager.characters:
        var character_id := str(profile.get("id", ""))
        var ability: Dictionary = profile.get("utility_ability", {})
        var button := Button.new()
        button.custom_minimum_size = Vector2(660.0, 84.0)
        button.text = "%s  •  %s\n%s" % [
            str(profile.get("name", "Wayfinder")),
            str(profile.get("role", "")),
            str(ability.get("name", "Explore"))
        ]
        button.add_theme_font_size_override("font_size", 18)
        button.pressed.connect(_select_character.bind(character_id, selected_label))
        list.add_child(button)

    var back_button := Button.new()
    back_button.text = "BACK"
    back_button.custom_minimum_size = Vector2(420.0, 56.0)
    back_button.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/title_screen.tscn"))
    layout.add_child(back_button)

func _select_character(character_id: String, selected_label: Label) -> void:
    if CharacterAbilityManager.select_character(character_id):
        selected_label.text = "Selected: " + CharacterAbilityManager.get_current_character_name()
