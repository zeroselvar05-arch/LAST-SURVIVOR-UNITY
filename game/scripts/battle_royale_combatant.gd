extends Node
class_name BattleRoyaleCombatant

signal health_changed(current: float, maximum: float)
signal shield_changed(current: float, maximum: float)
signal eliminated(combatant_id: String, attacker_id: String)

@export var combatant_id: String = "combatant"
@export var maximum_health: float = 100.0
@export var maximum_shield: float = 50.0

var current_health: float
var current_shield: float
var is_eliminated: bool = false

func _ready() -> void:
    maximum_health = maxf(1.0, maximum_health)
    maximum_shield = maxf(0.0, maximum_shield)
    current_health = maximum_health
    current_shield = maximum_shield
    health_changed.emit(current_health, maximum_health)
    shield_changed.emit(current_shield, maximum_shield)

func apply_damage(amount: float, attacker_id: String = "") -> float:
    if is_eliminated or not is_finite(amount) or amount <= 0.0:
        return 0.0
    var remaining := amount
    var shield_damage := minf(current_shield, remaining)
    current_shield -= shield_damage
    remaining -= shield_damage
    var health_damage := minf(current_health, remaining)
    current_health -= health_damage
    if shield_damage > 0.0:
        shield_changed.emit(current_shield, maximum_shield)
    if health_damage > 0.0:
        health_changed.emit(current_health, maximum_health)
    if current_health <= 0.0:
        is_eliminated = true
        eliminated.emit(combatant_id, attacker_id)
    return shield_damage + health_damage

func restore_health(amount: float) -> float:
    if is_eliminated or not is_finite(amount) or amount <= 0.0:
        return 0.0
    var restored := minf(amount, maximum_health - current_health)
    current_health += restored
    if restored > 0.0:
        health_changed.emit(current_health, maximum_health)
    return restored

func restore_shield(amount: float) -> float:
    if is_eliminated or not is_finite(amount) or amount <= 0.0:
        return 0.0
    var restored := minf(amount, maximum_shield - current_shield)
    current_shield += restored
    if restored > 0.0:
        shield_changed.emit(current_shield, maximum_shield)
    return restored

func reset_combatant() -> void:
    is_eliminated = false
    current_health = maximum_health
    current_shield = maximum_shield
    health_changed.emit(current_health, maximum_health)
    shield_changed.emit(current_shield, maximum_shield)
