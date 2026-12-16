extends CharacterBody3D
class_name BattleRoyaleBotController

@export var move_speed: float = 3.8
@export var detection_range: float = 32.0
@export var attack_range: float = 18.0
@export var attack_damage: float = 8.0
@export var attack_interval: float = 1.2
@export var combatant_id: String = "bot"
@export var patrol_radius: float = 14.0
@export var cover_search_radius: float = 22.0
@export_range(0.1, 0.9, 0.05) var retreat_health_ratio: float = 0.3
@export var strafe_speed_ratio: float = 0.42

@onready var navigation_agent: NavigationAgent3D = get_node_or_null("NavigationAgent3D")
@onready var combatant: Node = get_node_or_null("Combatant")
@onready var inventory: Node = get_node_or_null("Inventory")
@onready var weapon: Node = get_node_or_null("Weapon")

var target: Node3D
var _attack_cooldown: float = 0.0
var _gravity: float = float(ProjectSettings.get_setting("physics/3d/default_gravity"))
var _home_position := Vector3.ZERO
var _patrol_target := Vector3.ZERO
var _patrol_wait := 0.0
var _strafe_direction := 1.0
var _strafe_clock := 0.0
var _cover_target: Node3D

func _ready() -> void:
    add_to_group("battle_bots")
    _home_position = global_position
    _patrol_target = _home_position
    if combatant != null and combatant.has_signal("eliminated"):
        combatant.eliminated.connect(_on_eliminated)

func _physics_process(delta: float) -> void:
    _attack_cooldown = maxf(0.0, _attack_cooldown - delta)
    if not is_on_floor():
        velocity.y -= _gravity * delta
    _acquire_target()
    if target != null and is_instance_valid(target):
        _engage_target(delta)
    else:
        if not _seek_loot(delta):
            _patrol(delta)
    move_and_slide()

func _acquire_target() -> void:
    if target != null and is_instance_valid(target):
        var current_component := target.get_node_or_null("Combatant")
        if current_component != null and not bool(current_component.get("is_eliminated")) and global_position.distance_to(target.global_position) <= detection_range * 1.5:
            return
    target = null
    var best_score := INF
    var candidates := get_tree().get_nodes_in_group("player") + get_tree().get_nodes_in_group("battle_bots")
    for candidate in candidates:
        if not candidate is Node3D or candidate == self:
            continue
        var candidate_component := candidate.get_node_or_null("Combatant")
        if candidate_component == null or bool(candidate_component.get("is_eliminated")):
            continue
        var distance := global_position.distance_to(candidate.global_position)
        if distance > detection_range:
            continue
        var maximum_health := maxf(1.0, float(candidate_component.get("maximum_health")))
        var health_ratio := float(candidate_component.get("current_health")) / maximum_health
        var score := distance * (0.82 + health_ratio * 0.18)
        if _has_line_of_sight(candidate):
            score *= 0.88
        if score < best_score:
            best_score = score
            target = candidate
    _cover_target = null

func _seek_loot(delta: float) -> bool:
    if inventory == null or combatant == null:
        return false
    var best_pickup: Area3D
    var best_score := INF
    for candidate in get_tree().get_nodes_in_group("battle_loot"):
        if not candidate is Area3D or not is_instance_valid(candidate):
            continue
        var distance := global_position.distance_to(candidate.global_position)
        if distance > detection_range * 1.8:
            continue
        var loot_type := int(candidate.get("loot_type"))
        var useful := false
        match loot_type:
            0:
                useful = float(combatant.get("current_health")) < float(combatant.get("maximum_health")) * 0.78
            1:
                useful = float(combatant.get("current_shield")) < float(combatant.get("maximum_shield")) * 0.78
            2:
                useful = weapon != null and int(weapon.get("reserve_ammo")) < int(weapon.get("maximum_reserve_ammo"))
            3:
                var owned: Array = inventory.get("owned_weapons")
                useful = owned.size() < int(inventory.get("slot_capacity")) and not owned.has(str(candidate.get("display_name")).to_lower())
        if not useful:
            continue
        var priority := 0.72 if loot_type == 0 else (0.9 if loot_type == 1 else 1.0)
        var score := distance * priority
        if score < best_score:
            best_score = score
            best_pickup = candidate
    if best_pickup == null:
        return false
    if global_position.distance_to(best_pickup.global_position) <= 2.0:
        if best_pickup.has_method("apply_to") and best_pickup.apply_to(self):
            best_pickup.queue_free()
        return true
    _move_toward_position(best_pickup.global_position, delta, 0.82)
    return true

func _patrol(delta: float) -> void:
    _patrol_wait = maxf(0.0, _patrol_wait - delta)
    if global_position.distance_to(_patrol_target) < 2.0 or _patrol_wait > 0.0:
        velocity.x = move_toward(velocity.x, 0.0, move_speed * delta * 2.0)
        velocity.z = move_toward(velocity.z, 0.0, move_speed * delta * 2.0)
        if _patrol_wait <= 0.0:
            var angle := randf_range(0.0, TAU)
            var radius := randf_range(4.0, patrol_radius)
            _patrol_target = _home_position + Vector3(cos(angle) * radius, 0.0, sin(angle) * radius)
            _patrol_wait = randf_range(0.8, 2.2)
        return
    _move_toward_position(_patrol_target, delta, 0.62)

func _move_toward_position(destination: Vector3, delta: float, speed_ratio: float = 1.0) -> void:
    var direction := destination - global_position
    direction.y = 0.0
    if direction.length_squared() < 0.04:
        return
    direction = direction.normalized()
    direction = _avoid_obstacle_direction(direction)
    var speed := move_speed * speed_ratio
    velocity.x = move_toward(velocity.x, direction.x * speed, move_speed * 4.0 * delta)
    velocity.z = move_toward(velocity.z, direction.z * speed, move_speed * 4.0 * delta)
    rotation.y = lerp_angle(rotation.y, atan2(-direction.x, -direction.z), minf(1.0, 7.0 * delta))

func _avoid_obstacle_direction(direction: Vector3) -> Vector3:
    var origin := global_position + Vector3.UP * 0.85
    var forward_end := origin + direction * 3.4
    if not _ray_is_blocked(origin, forward_end):
        return direction
    var side := Vector3(-direction.z, 0.0, direction.x).normalized()
    var left_origin := origin + side * 0.85
    var right_origin := origin - side * 0.85
    var left_blocked := _ray_is_blocked(left_origin, left_origin + direction * 3.4)
    var right_blocked := _ray_is_blocked(right_origin, right_origin + direction * 3.4)
    var chosen_side := side
    if left_blocked and not right_blocked:
        chosen_side = -side
    elif right_blocked and not left_blocked:
        chosen_side = side
    else:
        chosen_side = side * _strafe_direction
    return (direction + chosen_side * 1.15).normalized()

func _ray_is_blocked(origin: Vector3, destination: Vector3) -> bool:
    var query := PhysicsRayQueryParameters3D.create(origin, destination)
    query.exclude = [get_rid()]
    query.collide_with_areas = false
    query.collide_with_bodies = true
    return not get_world_3d().direct_space_state.intersect_ray(query).is_empty()

func _find_cover_position(threat: Node3D) -> Vector3:
    var best_position := global_position
    var best_score := INF
    for cover in get_tree().get_nodes_in_group("battle_cover"):
        if not cover is Node3D:
            continue
        var distance := global_position.distance_to(cover.global_position)
        if distance > cover_search_radius:
            continue
        var away_from_threat: Vector3 = (cover.global_position - threat.global_position).normalized()
        var candidate_position: Vector3 = cover.global_position + away_from_threat * 3.2
        var score: float = distance + candidate_position.distance_to(threat.global_position) * 0.15
        if score < best_score:
            best_score = score
            best_position = candidate_position
            _cover_target = cover
    return best_position

func _engage_target(delta: float) -> void:
    var offset: Vector3 = target.global_position - global_position
    offset.y = 0.0
    var distance := offset.length()
    var target_combatant := target.get_node_or_null("Combatant")
    var effective_range := attack_range
    var effective_damage := attack_damage
    var effective_interval := attack_interval
    if weapon != null:
        effective_range = float(weapon.get("range_meters")) * 0.72
        effective_damage = float(weapon.get("damage")) * 0.42
        effective_interval = float(weapon.get("fire_interval")) * 2.2
    var health_ratio := 1.0
    if combatant != null:
        health_ratio = float(combatant.get("current_health")) / maxf(1.0, float(combatant.get("maximum_health")))
    var visible := _has_line_of_sight(target)
    if not visible or health_ratio <= retreat_health_ratio:
        if _cover_target == null or not is_instance_valid(_cover_target) or global_position.distance_to(_cover_target.global_position) < 2.0:
            var cover_position := _find_cover_position(target)
            if cover_position != global_position:
                _move_toward_position(cover_position, delta, 0.9)
            else:
                _move_toward_position(global_position - offset.normalized() * 7.0, delta, 0.8)
        else:
            var retreat_position := _cover_target.global_position + (global_position - target.global_position).normalized() * 3.2
            _move_toward_position(retreat_position, delta, 0.9)
    elif distance > effective_range:
        _move_toward_position(target.global_position, delta)
    else:
        _strafe_clock += delta
        if _strafe_clock >= 2.4:
            _strafe_clock = 0.0
            _strafe_direction *= -1.0
        var side := Vector3(-offset.z, 0.0, offset.x).normalized() * _strafe_direction
        var desired := side * move_speed * strafe_speed_ratio
        velocity.x = move_toward(velocity.x, desired.x, move_speed * 3.0 * delta)
        velocity.z = move_toward(velocity.z, desired.z, move_speed * 3.0 * delta)
        if _attack_cooldown <= 0.0 and visible:
            if weapon != null and weapon.has_method("try_fire"):
                var origin := global_position + Vector3.UP * 0.82
                var aim_point := target.global_position + Vector3.UP * 0.82
                var fired: bool
                if weapon.has_method("try_fire_with_damage"):
                    fired = weapon.try_fire_with_damage(origin, aim_point - origin, get_world_3d(), combatant_id, effective_damage)
                else:
                    fired = weapon.try_fire(origin, aim_point - origin, get_world_3d(), combatant_id)
                if fired:
                    _attack_cooldown = maxf(effective_interval, 0.2)
                elif int(weapon.get("ammo_in_magazine")) <= 0 and int(weapon.get("reserve_ammo")) > 0:
                    weapon.begin_reload()
                    _attack_cooldown = 0.5
            elif target_combatant != null and target_combatant.has_method("apply_damage"):
                _attack_cooldown = maxf(effective_interval, 0.2)
                target_combatant.apply_damage(effective_damage, combatant_id)
    if offset.length_squared() > 0.01:
        rotation.y = lerp_angle(rotation.y, atan2(-offset.x, -offset.z), minf(1.0, 7.0 * delta))

func _on_eliminated(_id: String, _attacker_id: String) -> void:
    queue_free()

func _has_line_of_sight(target_actor: Node3D) -> bool:
    if target_actor == null or not is_instance_valid(target_actor):
        return false
    var space_state := get_world_3d().direct_space_state
    var origin := global_position + Vector3.UP * 0.8
    var destination := target_actor.global_position + Vector3.UP * 0.8
    var query := PhysicsRayQueryParameters3D.create(origin, destination)
    query.exclude = [get_rid()]
    query.collide_with_areas = false
    query.collide_with_bodies = true
    var hit := space_state.intersect_ray(query)
    if hit.is_empty():
        return true
    var collider: Object = hit.get("collider")
    if collider == target_actor:
        return true
    if collider is Node and target_actor.is_ancestor_of(collider):
        return true
    return false
