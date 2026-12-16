extends "res://scripts/player_controller.gd"
class_name BattleRoyalePlayerController

@onready var weapon: BattleRoyaleHitscanWeapon = $Weapon
@onready var combatant: BattleRoyaleCombatant = $Combatant
@onready var inventory: BattleRoyaleWeaponInventory = $Inventory

func _ready() -> void:
    super._ready()
    add_to_group("player")
    combatant.combatant_id = "player"
    combatant.eliminated.connect(_on_eliminated)

func _process(_delta: float) -> void:
    var trigger_mode := str(weapon.get("trigger_mode"))
    if trigger_mode == "automatic" and Input.is_action_pressed("fire"):
        fire_weapon()
    elif trigger_mode != "automatic" and Input.is_action_just_pressed("fire"):
        fire_weapon()
    if Input.is_action_just_pressed("reload"):
        weapon.begin_reload()

func _unhandled_input(event: InputEvent) -> void:
    super._unhandled_input(event)
    if event.is_action_pressed("fire") and not event.is_echo():
        fire_weapon()
        get_viewport().set_input_as_handled()
    elif event.is_action_pressed("reload") and not event.is_echo():
        weapon.begin_reload()
        get_viewport().set_input_as_handled()
    elif event.is_action_pressed("switch_weapon") and not event.is_echo():
        inventory.switch_weapon()
        get_viewport().set_input_as_handled()

func fire_weapon() -> bool:
    if weapon == null or not is_instance_valid(weapon):
        return false
    return weapon.try_fire(
        camera_pivot.global_position,
        -camera_pivot.global_transform.basis.z,
        get_world_3d(),
        combatant.combatant_id
    )

func _on_eliminated(_id: String, _attacker_id: String) -> void:
    set_physics_process(false)
    set_process_unhandled_input(false)
