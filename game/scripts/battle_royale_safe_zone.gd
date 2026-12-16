extends RefCounted
class_name BattleRoyaleSafeZone

signal radius_changed(current_radius: float)
signal shrink_completed(phase_index: int)

var center: Vector3 = Vector3.ZERO
var current_radius: float = 180.0
var target_radius: float = 180.0
var shrink_start_radius: float = 180.0
var outside_damage_per_second: float = 5.0
var shrink_duration: float = 0.0
var shrink_elapsed: float = 0.0
var phase_index: int = 0
var is_shrinking: bool = false

func configure(zone_center: Vector3, starting_radius: float, damage_per_second: float) -> bool:
    if starting_radius <= 0.0 or damage_per_second < 0.0:
        return false
    center = zone_center
    current_radius = starting_radius
    target_radius = starting_radius
    shrink_start_radius = starting_radius
    outside_damage_per_second = damage_per_second
    shrink_duration = 0.0
    shrink_elapsed = 0.0
    phase_index = 0
    is_shrinking = false
    radius_changed.emit(current_radius)
    return true

func begin_shrink(next_radius: float, duration_seconds: float) -> bool:
    if is_shrinking or next_radius <= 0.0 or next_radius >= current_radius:
        return false
    if duration_seconds <= 0.0:
        return false
    shrink_start_radius = current_radius
    target_radius = next_radius
    shrink_duration = duration_seconds
    shrink_elapsed = 0.0
    phase_index += 1
    is_shrinking = true
    return true

func advance(delta_seconds: float) -> void:
    if not is_shrinking or delta_seconds <= 0.0:
        return
    shrink_elapsed = minf(shrink_elapsed + delta_seconds, shrink_duration)
    var progress := clampf(shrink_elapsed / shrink_duration, 0.0, 1.0)
    current_radius = lerpf(shrink_start_radius, target_radius, progress)
    radius_changed.emit(current_radius)
    if shrink_elapsed >= shrink_duration:
        current_radius = target_radius
        is_shrinking = false
        shrink_completed.emit(phase_index)

func is_position_safe(world_position: Vector3) -> bool:
    var offset := world_position - center
    offset.y = 0.0
    return offset.length_squared() <= current_radius * current_radius

func get_damage_for_position(world_position: Vector3, delta_seconds: float) -> float:
    if is_position_safe(world_position) or delta_seconds <= 0.0:
        return 0.0
    return outside_damage_per_second * delta_seconds
