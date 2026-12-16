extends Control
class_name LastSurvivorTouchControls

@export var joystick_radius: float = 76.0
@export var button_radius: float = 48.0

var move_touch_index: int = -1
var look_touch_index: int = -1
var jump_touch_index: int = -1
var interact_touch_index: int = -1
var ability_touch_index: int = -1
var cycle_touch_index: int = -1
var weapon_touch_index: int = -1
var fire_touch_index: int = -1
var reload_touch_index: int = -1
var sprint_touch_index: int = -1
var move_origin := Vector2.ZERO
var move_vector := Vector2.ZERO
var player: Node = null

func _ready() -> void:
    mouse_filter = Control.MOUSE_FILTER_STOP
    player = get_tree().get_first_node_in_group("player")
    queue_redraw()

func _gui_input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        if event.pressed:
            _begin_touch(event)
        else:
            _end_touch(event.index)
    elif event is InputEventScreenDrag:
        _drag_touch(event)

func _begin_touch(event: InputEventScreenTouch) -> void:
    var point := event.position
    var jump_center := Vector2(size.x - 105.0, size.y - 105.0)
    var interact_center := Vector2(size.x - 105.0, size.y - 225.0)
    var ability_center := Vector2(size.x - 105.0, size.y - 345.0)
    var cycle_center := Vector2(size.x - 112.0, 104.0)
    var weapon_center := Vector2(size.x - 112.0, 224.0)
    var fire_center := Vector2(size.x - 220.0, size.y - 112.0)
    var reload_center := Vector2(size.x - 220.0, size.y - 232.0)
    var sprint_center := Vector2(size.x * 0.43, size.y - 112.0)
    if point.distance_to(sprint_center) <= button_radius * 1.4 and sprint_touch_index == -1:
        sprint_touch_index = event.index
        Input.action_press("sprint")
    elif point.distance_to(fire_center) <= button_radius * 1.4 and fire_touch_index == -1:
        fire_touch_index = event.index
        Input.action_press("fire")
    elif point.distance_to(reload_center) <= button_radius * 1.4 and reload_touch_index == -1:
        reload_touch_index = event.index
        Input.action_press("reload")
    elif point.distance_to(weapon_center) <= button_radius * 1.4 and weapon_touch_index == -1:
        weapon_touch_index = event.index
        if player != null:
            var inventory := player.get_node_or_null("Inventory")
            if inventory != null:
                inventory.switch_weapon()
    elif point.distance_to(cycle_center) <= button_radius * 1.4 and cycle_touch_index == -1:
        cycle_touch_index = event.index
        var ability_manager := get_node_or_null("/root/CharacterAbilityManager")
        if ability_manager != null:
            ability_manager.cycle_character()
    elif point.distance_to(ability_center) <= button_radius * 1.4 and ability_touch_index == -1:
        ability_touch_index = event.index
        var ability_manager := get_node_or_null("/root/CharacterAbilityManager")
        if ability_manager != null:
            ability_manager.activate_current_ability()
    elif point.distance_to(jump_center) <= button_radius * 1.4 and jump_touch_index == -1:
        jump_touch_index = event.index
        Input.action_press("jump")
    elif point.distance_to(interact_center) <= button_radius * 1.4 and interact_touch_index == -1:
        interact_touch_index = event.index
        Input.action_press("interact")
    elif point.x <= size.x * 0.46 and move_touch_index == -1:
        move_touch_index = event.index
        move_origin = point
        move_vector = Vector2.ZERO
        _apply_move_actions()
    elif point.x > size.x * 0.46 and look_touch_index == -1:
        look_touch_index = event.index
    queue_redraw()

func _drag_touch(event: InputEventScreenDrag) -> void:
    if event.index == move_touch_index:
        move_vector = (event.position - move_origin).limit_length(joystick_radius) / joystick_radius
        _apply_move_actions()
        queue_redraw()
    elif event.index == look_touch_index and player != null:
        if player.has_method("apply_touch_look"):
            player.apply_touch_look(event.relative)

func _end_touch(index: int) -> void:
    if index == move_touch_index:
        move_touch_index = -1
        move_vector = Vector2.ZERO
        _release_move_actions()
    if index == look_touch_index:
        look_touch_index = -1
    if index == jump_touch_index:
        jump_touch_index = -1
        Input.action_release("jump")
    if index == interact_touch_index:
        interact_touch_index = -1
        Input.action_release("interact")
    if index == ability_touch_index:
        ability_touch_index = -1
    if index == cycle_touch_index:
        cycle_touch_index = -1
    if index == weapon_touch_index:
        weapon_touch_index = -1
    if index == fire_touch_index:
        fire_touch_index = -1
        Input.action_release("fire")
    if index == reload_touch_index:
        reload_touch_index = -1
        Input.action_release("reload")
    if index == sprint_touch_index:
        sprint_touch_index = -1
        Input.action_release("sprint")
    queue_redraw()

func _apply_move_actions() -> void:
    _set_action("move_left", maxf(0.0, -move_vector.x))
    _set_action("move_right", maxf(0.0, move_vector.x))
    _set_action("move_forward", maxf(0.0, -move_vector.y))
    _set_action("move_back", maxf(0.0, move_vector.y))

func _release_move_actions() -> void:
    for action in ["move_left", "move_right", "move_forward", "move_back"]:
        Input.action_release(action)

func _set_action(action: StringName, strength: float) -> void:
    if strength > 0.04:
        Input.action_press(action, strength)
    else:
        Input.action_release(action)

func _draw() -> void:
    var base := move_origin if move_touch_index != -1 else Vector2(124.0, size.y - 132.0)
    var knob := base + move_vector * joystick_radius
    draw_circle(base, joystick_radius, Color(0.08, 0.13, 0.17, 0.30))
    draw_arc(base, joystick_radius, 0.0, TAU, 48, Color(0.72, 0.88, 0.91, 0.48), 3.0)
    draw_circle(knob, 30.0, Color(0.72, 0.88, 0.91, 0.62))

    var jump_center := Vector2(size.x - 105.0, size.y - 105.0)
    var interact_center := Vector2(size.x - 105.0, size.y - 225.0)
    var ability_center := Vector2(size.x - 105.0, size.y - 345.0)
    var cycle_center := Vector2(size.x - 112.0, 104.0)
    var weapon_center := Vector2(size.x - 112.0, 224.0)
    var fire_center := Vector2(size.x - 220.0, size.y - 112.0)
    var reload_center := Vector2(size.x - 220.0, size.y - 232.0)
    var sprint_center := Vector2(size.x * 0.43, size.y - 112.0)
    draw_circle(sprint_center, button_radius * 0.82, Color(0.10, 0.25, 0.20, 0.42))
    draw_arc(sprint_center, button_radius * 0.82, 0.0, TAU, 48, Color(0.48, 0.92, 0.67, 0.78), 3.0)
    draw_string(ThemeDB.fallback_font, sprint_center + Vector2(-29.0, 6.0), "SPRINT", HORIZONTAL_ALIGNMENT_CENTER, -1, 13, Color.WHITE)
    draw_circle(fire_center, button_radius, Color(0.45, 0.12, 0.12, 0.42))
    draw_arc(fire_center, button_radius, 0.0, TAU, 48, Color(1.0, 0.58, 0.48, 0.78), 3.0)
    draw_string(ThemeDB.fallback_font, fire_center + Vector2(-23.0, 6.0), "FIRE", HORIZONTAL_ALIGNMENT_CENTER, -1, 15, Color.WHITE)
    draw_circle(reload_center, button_radius, Color(0.08, 0.13, 0.17, 0.38))
    draw_arc(reload_center, button_radius, 0.0, TAU, 48, Color(0.85, 0.88, 0.90, 0.72), 3.0)
    draw_string(ThemeDB.fallback_font, reload_center + Vector2(-27.0, 6.0), "LOAD", HORIZONTAL_ALIGNMENT_CENTER, -1, 14, Color.WHITE)
    draw_circle(cycle_center, button_radius, Color(0.08, 0.13, 0.17, 0.38))
    draw_arc(cycle_center, button_radius, 0.0, TAU, 48, Color(0.76, 0.72, 0.92, 0.72), 3.0)
    draw_string(ThemeDB.fallback_font, cycle_center + Vector2(-22.0, 6.0), "CHAR", HORIZONTAL_ALIGNMENT_CENTER, -1, 14, Color.WHITE)
    draw_circle(weapon_center, button_radius, Color(0.08, 0.13, 0.17, 0.42))
    draw_arc(weapon_center, button_radius, 0.0, TAU, 48, Color(0.72, 0.82, 1.0, 0.78), 3.0)
    draw_string(ThemeDB.fallback_font, weapon_center + Vector2(-25.0, 6.0), "WEAPON", HORIZONTAL_ALIGNMENT_CENTER, -1, 12, Color.WHITE)
    draw_circle(ability_center, button_radius, Color(0.08, 0.13, 0.17, 0.38))
    draw_arc(ability_center, button_radius, 0.0, TAU, 48, Color(0.92, 0.84, 0.60, 0.72), 3.0)
    draw_string(ThemeDB.fallback_font, ability_center + Vector2(-23.0, 6.0), "SKILL", HORIZONTAL_ALIGNMENT_CENTER, -1, 14, Color.WHITE)
    draw_circle(interact_center, button_radius, Color(0.08, 0.13, 0.17, 0.38))
    draw_arc(interact_center, button_radius, 0.0, TAU, 48, Color(0.92, 0.84, 0.60, 0.72), 3.0)
    draw_string(ThemeDB.fallback_font, interact_center + Vector2(-25.0, 6.0), "ACT", HORIZONTAL_ALIGNMENT_CENTER, -1, 15, Color.WHITE)
    draw_circle(jump_center, button_radius, Color(0.08, 0.13, 0.17, 0.38))
    draw_arc(jump_center, button_radius, 0.0, TAU, 48, Color(0.72, 0.88, 0.91, 0.72), 3.0)
    draw_string(ThemeDB.fallback_font, jump_center + Vector2(-27.0, 6.0), "JUMP", HORIZONTAL_ALIGNMENT_CENTER, -1, 15, Color.WHITE)
