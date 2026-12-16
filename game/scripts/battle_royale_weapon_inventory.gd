extends Node
class_name BattleRoyaleWeaponInventory

signal weapon_changed(weapon_id: String, weapon_name: String)
signal inventory_changed(weapon_ids: Array)

const WEAPON_DEFINITIONS := {
    "assault_rifle": {"name": "VANGUARD AR", "damage": 24.0, "range": 120.0, "magazine": 24, "reserve": 120, "fire_interval": 0.16, "reload": 1.45, "spread": 0.75, "recoil": 0.32, "pellets": 1, "trigger": "automatic"},
    "smg": {"name": "PHANTOM SMG", "damage": 15.0, "range": 72.0, "magazine": 36, "reserve": 180, "fire_interval": 0.085, "reload": 1.7, "spread": 1.55, "recoil": 0.18, "pellets": 1, "trigger": "automatic"},
    "marksman": {"name": "ECLIPSE DMR", "damage": 42.0, "range": 190.0, "magazine": 12, "reserve": 60, "fire_interval": 0.48, "reload": 1.9, "spread": 0.18, "recoil": 0.85, "pellets": 1, "trigger": "semi_auto"},
    "shotgun": {"name": "BREACH SHOTGUN", "damage": 68.0, "range": 28.0, "magazine": 6, "reserve": 36, "fire_interval": 0.72, "reload": 2.1, "spread": 5.4, "recoil": 1.15, "pellets": 8, "trigger": "pump_action"}
}

@export var weapon_path: NodePath = NodePath("../Weapon")
@export_range(1, 3, 1) var slot_capacity: int = 2

var weapon_node: Node
var owned_weapons: Array[String] = []
var active_index: int = 0
var _ammo_state: Dictionary = {}

func _ready() -> void:
    weapon_node = get_node_or_null(weapon_path)
    if weapon_node == null:
        push_error("Weapon inventory requires a Weapon node.")
        return
    pickup_weapon("assault_rifle")

func pickup_weapon(weapon_id: String) -> bool:
    if not WEAPON_DEFINITIONS.has(weapon_id) or weapon_node == null:
        return false
    if owned_weapons.has(weapon_id):
        return false
    if owned_weapons.size() >= slot_capacity:
        return false
    _cancel_active_reload()
    _store_active_ammo()
    owned_weapons.append(weapon_id)
    active_index = owned_weapons.size() - 1
    _equip_active()
    inventory_changed.emit(owned_weapons.duplicate())
    return true

func switch_weapon(direction: int = 1) -> bool:
    if owned_weapons.size() < 2 or direction == 0:
        return false
    _cancel_active_reload()
    _store_active_ammo()
    active_index = posmod(active_index + signi(direction), owned_weapons.size())
    _equip_active()
    return true

func get_active_weapon_id() -> String:
    if owned_weapons.is_empty():
        return ""
    return owned_weapons[active_index]

func get_active_weapon_name() -> String:
    return get_weapon_name(get_active_weapon_id())

func get_weapon_name(weapon_id: String) -> String:
    var definition: Dictionary = WEAPON_DEFINITIONS.get(weapon_id, {})
    return str(definition.get("name", "UNARMED"))

func add_ammo(amount: int) -> int:
    if weapon_node == null or amount <= 0:
        return 0
    var accepted: int = weapon_node.add_reserve_ammo(amount)
    _store_active_ammo()
    return accepted

func _cancel_active_reload() -> void:
    if weapon_node != null and weapon_node.has_method("cancel_reload"):
        weapon_node.cancel_reload()

func _store_active_ammo() -> void:
    if weapon_node == null or owned_weapons.is_empty():
        return
    var weapon_id := get_active_weapon_id()
    _ammo_state[weapon_id] = {
        "magazine": int(weapon_node.get("ammo_in_magazine")),
        "reserve": int(weapon_node.get("reserve_ammo"))
    }

func _equip_active() -> void:
    if weapon_node == null or owned_weapons.is_empty():
        return
    var weapon_id := get_active_weapon_id()
    var definition: Dictionary = WEAPON_DEFINITIONS[weapon_id]
    weapon_node.set("damage", definition["damage"])
    weapon_node.set("range_meters", definition["range"])
    weapon_node.set("magazine_capacity", definition["magazine"])
    weapon_node.set("maximum_reserve_ammo", definition["reserve"])
    weapon_node.set("fire_interval", definition["fire_interval"])
    weapon_node.set("reload_duration", definition["reload"])
    weapon_node.set("spread_degrees", definition["spread"])
    weapon_node.set("recoil_degrees", definition["recoil"])
    weapon_node.set("pellet_count", definition["pellets"])
    weapon_node.set("trigger_mode", definition["trigger"])
    var saved: Dictionary = _ammo_state.get(weapon_id, {})
    weapon_node.set("ammo_in_magazine", int(saved.get("magazine", definition["magazine"])))
    weapon_node.set("reserve_ammo", int(saved.get("reserve", definition["reserve"])))
    weapon_changed.emit(weapon_id, str(definition["name"]))
