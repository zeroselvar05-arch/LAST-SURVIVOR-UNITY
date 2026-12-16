extends CanvasLayer
class_name BattleRoyaleHUD

var status_label: Label
var health_label: Label
var ammo_label: Label
var weapon_label: Label
var inventory: Node
var result_label: Label
var restart_button: Button
var player: Node
var combatant: Node
var weapon: Node
var match_session: Variant

func _ready() -> void:
    layer = 10
    var panel := PanelContainer.new()
    panel.position = Vector2(18.0, 18.0)
    panel.custom_minimum_size = Vector2(320.0, 118.0)
    add_child(panel)
    var layout := VBoxContainer.new()
    layout.add_theme_constant_override("separation", 5)
    panel.add_child(layout)

    status_label = _make_label("LAST SURVIVOR  •  DEPLOYING")
    health_label = _make_label("HP 100  |  SHIELD 50")
    ammo_label = _make_label("AMMO 24 / 120")
    weapon_label = _make_label("VANGUARD AR  |  SLOT 2 EMPTY")
    layout.add_child(status_label)
    layout.add_child(health_label)
    layout.add_child(ammo_label)
    layout.add_child(weapon_label)

    var result_panel := PanelContainer.new()
    result_panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
    result_panel.position = Vector2(-190.0, -70.0)
    result_panel.custom_minimum_size = Vector2(380.0, 140.0)
    result_panel.visible = false
    add_child(result_panel)
    var result_layout := VBoxContainer.new()
    result_panel.add_child(result_layout)
    result_label = _make_label("")
    result_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    result_layout.add_child(result_label)
    restart_button = Button.new()
    restart_button.text = "RETURN TO ARENA"
    restart_button.pressed.connect(_restart_match_scene)
    result_layout.add_child(restart_button)

    player = get_tree().get_first_node_in_group("player")
    if player != null:
        combatant = player.get_node_or_null("Combatant")
        weapon = player.get_node_or_null("Weapon")
        inventory = player.get_node_or_null("Inventory")
        if inventory != null:
            inventory.weapon_changed.connect(_on_weapon_changed)
            inventory.inventory_changed.connect(_on_inventory_changed)
        if combatant != null:
            combatant.health_changed.connect(_on_health_changed)
            combatant.shield_changed.connect(_on_shield_changed)
            combatant.eliminated.connect(_on_player_eliminated)
        if weapon != null:
            weapon.shot_fired.connect(_on_ammo_changed)
            weapon.weapon_reloaded.connect(_on_ammo_changed)
    var touch_controls := preload("res://scripts/touch_controls.gd").new()
    touch_controls.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(touch_controls)
    call_deferred("_bind_match_flow")
    _refresh()

func _bind_match_flow() -> void:
    var arena := get_parent()
    if arena == null:
        return
    match_session = arena.get("match_flow")
    if match_session == null:
        return
    if match_session.alive_count_changed.is_connected(_on_alive_count_changed) == false:
        match_session.alive_count_changed.connect(_on_alive_count_changed)
    if match_session.match_completed.is_connected(_on_match_completed) == false:
        match_session.match_completed.connect(_on_match_completed)
    _on_alive_count_changed(match_session.get_alive_count())

func _process(_delta: float) -> void:
    _refresh()

func _make_label(caption: String) -> Label:
    var label := Label.new()
    label.text = caption
    label.add_theme_font_size_override("font_size", 17)
    label.add_theme_color_override("font_color", Color(0.95, 0.97, 0.91))
    return label

func _refresh() -> void:
    if combatant != null:
        health_label.text = "HP %d  |  SHIELD %d" % [int(combatant.get("current_health")), int(combatant.get("current_shield"))]
    if weapon != null:
        ammo_label.text = "AMMO %d / %d" % [int(weapon.get("ammo_in_magazine")), int(weapon.get("reserve_ammo"))]
    _refresh_weapon_label()

func _on_alive_count_changed(alive_count: int) -> void:
    status_label.text = "LAST SURVIVOR  •  %d ALIVE" % alive_count

func _on_health_changed(current: float, maximum: float) -> void:
    health_label.text = "HP %d / %d" % [int(current), int(maximum)]

func _on_shield_changed(current: float, maximum: float) -> void:
    if combatant != null:
        health_label.text = "HP %d  |  SHIELD %d / %d" % [int(combatant.get("current_health")), int(current), int(maximum)]

func _on_ammo_changed(_ammo: int) -> void:
    _refresh()

func _on_weapon_changed(_weapon_id: String, _weapon_name: String) -> void:
    _refresh_weapon_label()
    _refresh()

func _on_inventory_changed(_weapon_ids: Array) -> void:
    _refresh_weapon_label()

func _refresh_weapon_label() -> void:
    if inventory == null:
        return
    var active_name := str(inventory.get_active_weapon_name())
    var ids: Array = inventory.get("owned_weapons")
    var second_name := "EMPTY"
    if ids.size() > 1:
        var definitions: Dictionary = inventory.get("WEAPON_DEFINITIONS")
        var second_id := str(ids[1] if str(ids[0]) == str(inventory.get_active_weapon_id()) else ids[0])
        var definition: Dictionary = definitions.get(second_id, {})
        second_name = str(definition.get("name", second_id.to_upper()))
    weapon_label.text = "%s  |  ALT: %s" % [active_name, second_name]

func _on_player_eliminated(_id: String, _attacker_id: String) -> void:
    result_label.text = "ELIMINATED"
    restart_button.text = "TRY AGAIN"
    _show_result()

func _on_match_completed(winner_id: String) -> void:
    if winner_id == "player":
        result_label.text = "VICTORY  •  YOU ARE THE LAST SURVIVOR"
    else:
        result_label.text = "MATCH COMPLETE  •  WINNER: %s" % winner_id
    restart_button.text = "PLAY AGAIN"
    _show_result()

func _show_result() -> void:
    var result_panel := result_label.get_parent().get_parent() as Control
    result_panel.visible = true
    Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _restart_match_scene() -> void:
    get_tree().reload_current_scene()
