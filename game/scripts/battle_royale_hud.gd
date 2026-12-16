extends CanvasLayer
class_name BattleRoyaleHUD

var status_label: Label
var health_label: Label
var ammo_label: Label
var player: Node
var combatant: Node
var weapon: Node
var match_session: Node3D

func _ready() -> void:
    layer = 10
    var panel := PanelContainer.new()
    panel.position = Vector2(18.0, 18.0)
    panel.custom_minimum_size = Vector2(320.0, 118.0)
    add_child(panel)
    var layout := VBoxContainer.new()
    layout.add_theme_constant_override("separation", 5)
    panel.add_child(layout)

    status_label = _make_label("LAST SURVIVOR  •  6 COMBATANTS")
    health_label = _make_label("HP 100  |  SHIELD 50")
    ammo_label = _make_label("AMMO 24 / 120")
    layout.add_child(status_label)
    layout.add_child(health_label)
    layout.add_child(ammo_label)

    player = get_tree().get_first_node_in_group("player")
    if player != null:
        combatant = player.get_node_or_null("Combatant")
        weapon = player.get_node_or_null("Weapon")
        if combatant != null:
            combatant.health_changed.connect(_on_health_changed)
            combatant.shield_changed.connect(_on_shield_changed)
        if weapon != null:
            weapon.shot_fired.connect(_on_ammo_changed)
            weapon.weapon_reloaded.connect(_on_ammo_changed)
    var touch_controls := preload("res://scripts/touch_controls.gd").new()
    touch_controls.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(touch_controls)
    _refresh()

func _process(_delta: float) -> void:
    _refresh()

func _make_label(caption: String) -> Label:
    var label := Label.new()
    label.text = caption
    label.add_theme_font_size_override("font_size", 17)
    label.add_theme_color_override("font_color", Color(0.95, 0.97, 0.91))
    return label

func _refresh() -> void:
    var alive := get_tree().get_nodes_in_group("player").size() + get_tree().get_nodes_in_group("battle_bots").size()
    status_label.text = "LAST SURVIVOR  •  %d ALIVE" % alive
    if combatant != null:
        health_label.text = "HP %d  |  SHIELD %d" % [int(combatant.get("current_health")), int(combatant.get("current_shield"))]
    if weapon != null:
        ammo_label.text = "AMMO %d / %d" % [int(weapon.get("ammo_in_magazine")), int(weapon.get("reserve_ammo"))]

func _on_health_changed(current: float, maximum: float) -> void:
    health_label.text = "HP %d / %d" % [int(current), int(maximum)]

func _on_shield_changed(current: float, maximum: float) -> void:
    if combatant != null:
        health_label.text = "HP %d  |  SHIELD %d / %d" % [int(combatant.get("current_health")), int(current), int(maximum)]

func _on_ammo_changed(_ammo: int) -> void:
    _refresh()
