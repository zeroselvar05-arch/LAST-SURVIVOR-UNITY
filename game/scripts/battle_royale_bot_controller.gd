extends CharacterBody3D
class_name BattleRoyaleBotController

@export var move_speed: float = 3.8
@export var detection_range: float = 32.0
@export var attack_range: float = 18.0
@export var attack_damage: float = 8.0
@export var attack_interval: float = 1.2
@export var combatant_id: String = "bot"

@onready var navigation_agent: NavigationAgent3D = get_node_or_null("NavigationAgent3D")
@onready var combatant: Node = get_node_or_null("Combatant")

var target: Node3D
var _attack_cooldown: float = 0.0
var _gravity: float = float(ProjectSettings.get_setting("physics/3d/default_gravity"))

func _ready() -> void:
    add_to_group("battle_bots")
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
        velocity.x = move_toward(velocity.x, 0.0, move_speed * delta * 2.0)
        velocity.z = move_toward(velocity.z, 0.0, move_speed * delta * 2.0)
    move_and_slide()

func _acquire_target() -> void:
    if target != null and is_instance_valid(target):
        var current_component := target.get_node_or_null("Combatant")
        if (current_component == null or not bool(current_component.get("is_eliminated"))) and global_position.distance_to(target.global_position) <= detection_range * 1.35:
            return
    target = null
    var best_distance := detection_range
    var candidates := get_tree().get_nodes_in_group("player") + get_tree().get_nodes_in_group("battle_bots")
    for candidate in candidates:
        if candidate is Node3D and candidate != self:
            var candidate_component := candidate.get_node_or_null("Combatant")
            if candidate_component == null or bool(candidate_component.get("is_eliminated")):
                continue
            var distance := global_position.distance_to(candidate.global_position)
            if distance < best_distance:
                best_distance = distance
                target = candidate

func _engage_target(delta: float) -> void:
    var offset: Vector3 = target.global_position - global_position
    offset.y = 0.0
    var distance := offset.length()
    if distance > attack_range:
        var direction := offset.normalized()
        velocity.x = move_toward(velocity.x, direction.x * move_speed, move_speed * 4.0 * delta)
        velocity.z = move_toward(velocity.z, direction.z * move_speed, move_speed * 4.0 * delta)
        if navigation_agent != null:
            navigation_agent.target_position = target.global_position
            if not navigation_agent.is_navigation_finished():
                var next_point := navigation_agent.get_next_path_position()
                var nav_direction := next_point - global_position
                nav_direction.y = 0.0
                if nav_direction.length_squared() > 0.01:
                    velocity.x = nav_direction.normalized().x * move_speed
                    velocity.z = nav_direction.normalized().z * move_speed
    else:
        velocity.x = move_toward(velocity.x, 0.0, move_speed * delta * 3.0)
        velocity.z = move_toward(velocity.z, 0.0, move_speed * delta * 3.0)
        if _attack_cooldown <= 0.0 and _has_line_of_sight(target):
            _attack_cooldown = maxf(attack_interval, 0.2)
            var target_combatant := target.get_node_or_null("Combatant")
            if target_combatant != null and target_combatant.has_method("apply_damage"):
                target_combatant.apply_damage(attack_damage, combatant_id)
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
