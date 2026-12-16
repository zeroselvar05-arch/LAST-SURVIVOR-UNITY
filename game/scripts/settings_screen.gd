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
    panel.custom_minimum_size = Vector2(620.0, 0.0)
    center.add_child(panel)

    var layout := VBoxContainer.new()
    layout.add_theme_constant_override("separation", 18)
    panel.add_child(layout)

    var title := Label.new()
    title.text = "SETTINGS"
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 32)
    layout.add_child(title)

    var volume_label := Label.new()
    volume_label.text = "Master volume"
    layout.add_child(volume_label)

    var volume_slider := HSlider.new()
    volume_slider.min_value = 0.0
    volume_slider.max_value = 1.0
    volume_slider.step = 0.05
    volume_slider.value = SettingsStore.master_volume
    volume_slider.value_changed.connect(SettingsStore.set_master_volume)
    layout.add_child(volume_slider)

    var sensitivity_label := Label.new()
    sensitivity_label.text = "Camera sensitivity"
    layout.add_child(sensitivity_label)

    var sensitivity_slider := HSlider.new()
    sensitivity_slider.min_value = 0.001
    sensitivity_slider.max_value = 0.01
    sensitivity_slider.step = 0.0005
    sensitivity_slider.value = SettingsStore.camera_sensitivity
    sensitivity_slider.value_changed.connect(SettingsStore.set_camera_sensitivity)
    layout.add_child(sensitivity_slider)

    var reduced_effects := CheckButton.new()
    reduced_effects.text = "Reduce visual effects"
    reduced_effects.button_pressed = SettingsStore.reduced_effects
    reduced_effects.toggled.connect(SettingsStore.set_reduced_effects)
    layout.add_child(reduced_effects)

    var back_button := Button.new()
    back_button.text = "BACK"
    back_button.custom_minimum_size = Vector2(420.0, 56.0)
    back_button.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/title_screen.tscn"))
    layout.add_child(back_button)
