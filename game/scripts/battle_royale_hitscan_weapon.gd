extends Node
class_name BattleRoyaleHitscanWeapon

signal shot_fired(ammo_remaining: int)
signal weapon_reloaded(ammo_loaded: int)
signal hit_confirmed(target_id: String, damage: float)

@export var damage: float = 24.0
@export var range_meters: float = 120.0
@export var magazine_capacity: int = 24
@export var reserve_ammo: int = 120
@export var maximum_reserve_ammo: int = 240
@export var fire_interval: float = 0.16
@export var reload_duration: float = 1.45
@export_range(0.0, 12.0, 0.1) var spread_degrees: float = 0.8
@export_range(0.0, 4.0, 0.05) var recoil_degrees: float = 0.25
@export_range(1, 16, 1) var pellet_count: int = 1
@export_enum("automatic", "semi_auto", "pump_action") var trigger_mode: String = "automatic"

var ammo_in_magazine: int
var _fire_cooldown: float = 0.0
var _is_reloading: bool = false
var _reload_timer: float = 0.0
var _recoil_accumulator: float = 0.0

func _ready() -> void:
    ammo_in_magazine = magazine_capacity

func _process(delta: float) -> void:
    _fire_cooldown = maxf(0.0, _fire_cooldown - delta)
    _recoil_accumulator = move_toward(_recoil_accumulator, 0.0, delta * 2.1)
    if _is_reloading:
        _reload_timer -= delta
        if _reload_timer <= 0.0:
            _finish_reload()

func try_fire(origin: Vector3, direction: Vector3, world: World3D, attacker_id: String) -> bool:
    return _try_fire_with_damage(origin, direction, world, attacker_id, damage)

func try_fire_with_damage(origin: Vector3, direction: Vector3, world: World3D, attacker_id: String, damage_override: float) -> bool:
    return _try_fire_with_damage(origin, direction, world, attacker_id, damage_override)

func _try_fire_with_damage(origin: Vector3, direction: Vector3, world: World3D, attacker_id: String, shot_damage: float) -> bool:
    if _is_reloading or _fire_cooldown > 0.0 or ammo_in_magazine <= 0:
        return false
    if shot_damage <= 0.0 or range_meters <= 0.0 or direction.length_squared() < 0.001:
        return false
    ammo_in_magazine -= 1
    _fire_cooldown = maxf(fire_interval, 0.01)
    _recoil_accumulator = minf(_recoil_accumulator + recoil_degrees, recoil_degrees * 4.0)
    shot_fired.emit(ammo_in_magazine)

    var forward := direction.normalized()
    var right := forward.cross(Vector3.UP).normalized()
    if right.length_squared() < 0.001:
        right = Vector3.RIGHT
    var up := right.cross(forward).normalized()
    var pellets := maxi(1, pellet_count)
    var pellet_damage := shot_damage / float(pellets)
    var total_spread := deg_to_rad(spread_degrees + _recoil_accumulator)
    for pellet_index in range(pellets):
        var angle := randf_range(0.0, TAU)
        var radius := tan(total_spread) * sqrt(randf())
        var shot_direction := (forward + right * cos(angle) * radius + up * sin(angle) * radius).normalized()
        var query := PhysicsRayQueryParameters3D.create(origin, origin + shot_direction * range_meters)
        query.collide_with_areas = true
        query.collide_with_bodies = true
        var owner_actor := get_parent()
        if owner_actor is CollisionObject3D:
            query.exclude = [owner_actor.get_rid()]
        var hit := world.direct_space_state.intersect_ray(query)
        if hit.is_empty():
            continue
        var collider: Object = hit.get("collider")
        var target := _find_combatant(collider)
        if target != null and target.has_method("apply_damage"):
            var target_id := str(target.get("combatant_id"))
            var applied: float = target.apply_damage(pellet_damage, attacker_id)
            if applied > 0.0:
                hit_confirmed.emit(target_id, applied)
    return true

func add_reserve_ammo(amount: int) -> int:
    if amount <= 0:
        return 0
    var accepted := mini(amount, maxi(0, maximum_reserve_ammo - reserve_ammo))
    reserve_ammo += accepted
    return accepted

func begin_reload() -> bool:
    if _is_reloading or ammo_in_magazine >= magazine_capacity or reserve_ammo <= 0:
        return false
    _is_reloading = true
    _reload_timer = maxf(reload_duration, 0.1)
    return true

func cancel_reload() -> bool:
    if not _is_reloading:
        return false
    _is_reloading = false
    _reload_timer = 0.0
    return true

func _finish_reload() -> void:
    var needed := magazine_capacity - ammo_in_magazine
    var loaded := mini(needed, reserve_ammo)
    ammo_in_magazine += loaded
    reserve_ammo -= loaded
    _is_reloading = false
    _reload_timer = 0.0
    weapon_reloaded.emit(ammo_in_magazine)

func _find_combatant(node: Object) -> Node:
    var current: Node = node as Node
    while current != null:
        if current.has_method("apply_damage"):
            return current
        var attached_component := current.get_node_or_null("Combatant")
        if attached_component != null and attached_component.has_method("apply_damage"):
            return attached_component
        for child in current.get_children():
            if child.has_method("apply_damage"):
                return child
        current = current.get_parent()
    return null
