extends RefCounted
class_name BattleRoyaleMatchFlow

enum MatchPhase {
    LOBBY,
    DEPLOYMENT,
    ACTIVE,
    FINAL_CIRCLE,
    COMPLETE
}

signal phase_changed(phase: int)
signal alive_count_changed(alive_count: int)
signal match_completed(winner_id: String)

@export_range(2, 100, 1) var minimum_combatants: int = 2
var phase: MatchPhase = MatchPhase.LOBBY
var combatants: Dictionary = {}
var elimination_counts: Dictionary = {}
var winner_id: String = ""

func register_combatant(combatant_id: String) -> bool:
    var normalized_id := combatant_id.strip_edges()
    if phase != MatchPhase.LOBBY or normalized_id.is_empty():
        return false
    if combatants.has(normalized_id):
        return false
    combatants[normalized_id] = true
    elimination_counts[normalized_id] = 0
    alive_count_changed.emit(get_alive_count())
    return true

func begin_deployment() -> bool:
    if phase != MatchPhase.LOBBY or combatants.size() < minimum_combatants:
        return false
    _set_phase(MatchPhase.DEPLOYMENT)
    return true

func begin_match() -> bool:
    if phase != MatchPhase.DEPLOYMENT:
        return false
    _set_phase(MatchPhase.ACTIVE)
    return true

func enter_final_circle(minimum_alive: int = 4) -> bool:
    if phase != MatchPhase.ACTIVE:
        return false
    if minimum_alive < 2 or get_alive_count() > minimum_alive:
        return false
    _set_phase(MatchPhase.FINAL_CIRCLE)
    return true

func record_elimination(victim_id: String, attacker_id: String = "") -> bool:
    if phase != MatchPhase.ACTIVE and phase != MatchPhase.FINAL_CIRCLE:
        return false
    if not combatants.has(victim_id) or not bool(combatants[victim_id]):
        return false

    combatants[victim_id] = false
    if not attacker_id.is_empty() and attacker_id != victim_id and elimination_counts.has(attacker_id):
        elimination_counts[attacker_id] = int(elimination_counts[attacker_id]) + 1

    var remaining := get_alive_count()
    alive_count_changed.emit(remaining)
    if remaining <= 1:
        _complete_match(_find_last_survivor())
    return true

func get_alive_count() -> int:
    var count := 0
    for is_alive in combatants.values():
        if bool(is_alive):
            count += 1
    return count

func get_elimination_count(combatant_id: String) -> int:
    return int(elimination_counts.get(combatant_id, 0))

func get_winner_id() -> String:
    return winner_id

func reset_match() -> void:
    combatants.clear()
    elimination_counts.clear()
    winner_id = ""
    _set_phase(MatchPhase.LOBBY)
    alive_count_changed.emit(0)

func _find_last_survivor() -> String:
    for combatant_id in combatants:
        if bool(combatants[combatant_id]):
            return str(combatant_id)
    return ""

func _complete_match(final_winner_id: String) -> void:
    winner_id = final_winner_id
    _set_phase(MatchPhase.COMPLETE)
    match_completed.emit(winner_id)

func _set_phase(next_phase: MatchPhase) -> void:
    if phase == next_phase:
        return
    phase = next_phase
    phase_changed.emit(int(phase))
