extends Node

const SAVE_PATH := "user://last_survivor_save.json"
const SAVE_SCHEMA_VERSION := 5

var discovered_markers: Array[String] = []
var completed_quest_steps: Array[String] = []
var completed_quests: Array[String] = []
var unlocked_rewards: Array[String] = []
var completed_trials: Array[String] = []
var trial_best_times: Dictionary = {}
var selected_character_id: String = "aerin"

func _ready() -> void:
    load_game()

func is_discovered(marker_id: String) -> bool:
    return discovered_markers.has(marker_id)

func discover_marker(marker_id: String) -> bool:
    if marker_id.is_empty() or discovered_markers.has(marker_id):
        return false
    discovered_markers.append(marker_id)
    save_game()
    return true

func has_completed_quest_step(step_id: String) -> bool:
    return completed_quest_steps.has(step_id)

func complete_quest_step(step_id: String) -> bool:
    if step_id.is_empty() or completed_quest_steps.has(step_id):
        return false
    completed_quest_steps.append(step_id)
    save_game()
    return true

func is_quest_completed(quest_id: String) -> bool:
    return completed_quests.has(quest_id)

func complete_quest(quest_id: String) -> bool:
    if quest_id.is_empty() or completed_quests.has(quest_id):
        return false
    completed_quests.append(quest_id)
    save_game()
    return true

func unlock_reward(reward_id: String) -> bool:
    if reward_id.is_empty() or unlocked_rewards.has(reward_id):
        return false
    unlocked_rewards.append(reward_id)
    save_game()
    return true

func has_unlocked_reward(reward_id: String) -> bool:
    return unlocked_rewards.has(reward_id)

func complete_trial(trial_id: String, elapsed_seconds: float) -> bool:
    if trial_id.is_empty() or elapsed_seconds <= 0.0:
        return false
    var previous := get_trial_best_time(trial_id)
    if not completed_trials.has(trial_id):
        completed_trials.append(trial_id)
    if previous <= 0.0 or elapsed_seconds < previous:
        trial_best_times[trial_id] = elapsed_seconds
    save_game()
    return previous <= 0.0 or elapsed_seconds < previous

func has_completed_trial(trial_id: String) -> bool:
    return completed_trials.has(trial_id)

func get_trial_best_time(trial_id: String) -> float:
    return float(trial_best_times.get(trial_id, 0.0))

func set_selected_character_id(character_id: String) -> void:
    if character_id.is_empty() or selected_character_id == character_id:
        return
    selected_character_id = character_id
    save_game()

func get_selected_character_id() -> String:
    return selected_character_id

func get_discovered_count() -> int:
    return discovered_markers.size()

func has_save_data() -> bool:
    return not discovered_markers.is_empty() or not completed_quest_steps.is_empty() or not completed_quests.is_empty()

func reset_progress() -> void:
    discovered_markers.clear()
    completed_quest_steps.clear()
    completed_quests.clear()
    unlocked_rewards.clear()
    completed_trials.clear()
    trial_best_times.clear()
    save_game()

func save_game() -> void:
    var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
    if file == null:
        push_warning("Could not open the local save file for writing.")
        return
    var payload := {
        "schema_version": SAVE_SCHEMA_VERSION,
        "discovered_markers": discovered_markers,
        "completed_quest_steps": completed_quest_steps,
        "completed_quests": completed_quests,
        "unlocked_rewards": unlocked_rewards,
        "completed_trials": completed_trials,
        "trial_best_times": trial_best_times,
        "selected_character_id": selected_character_id
    }
    file.store_string(JSON.stringify(payload))

func load_game() -> void:
    discovered_markers.clear()
    completed_quest_steps.clear()
    completed_quests.clear()
    unlocked_rewards.clear()
    completed_trials.clear()
    trial_best_times.clear()
    selected_character_id = "aerin"
    if not FileAccess.file_exists(SAVE_PATH):
        return
    var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
    if file == null:
        push_warning("Could not open the local save file for reading.")
        return
    var parsed = JSON.parse_string(file.get_as_text())
    if typeof(parsed) != TYPE_DICTIONARY:
        push_warning("The local save file is invalid; starting with an empty Atlas.")
        return
    var schema_version := int(parsed.get("schema_version", 0))
    if schema_version < 1 or schema_version > SAVE_SCHEMA_VERSION:
        push_warning("The local save schema is not supported; starting with an empty Atlas.")
        return
    _append_valid_strings(discovered_markers, parsed.get("discovered_markers", []))
    if schema_version >= 2:
        _append_valid_strings(completed_quest_steps, parsed.get("completed_quest_steps", []))
        _append_valid_strings(completed_quests, parsed.get("completed_quests", []))
    if schema_version >= 3:
        _append_valid_strings(unlocked_rewards, parsed.get("unlocked_rewards", []))
    if schema_version >= 4:
        selected_character_id = str(parsed.get("selected_character_id", "aerin"))
    if schema_version >= 5:
        _append_valid_strings(completed_trials, parsed.get("completed_trials", []))
        var saved_times = parsed.get("trial_best_times", {})
        if typeof(saved_times) == TYPE_DICTIONARY:
            for trial_id in saved_times:
                var seconds := float(saved_times[trial_id])
                if typeof(trial_id) == TYPE_STRING and seconds > 0.0:
                    trial_best_times[trial_id] = seconds

func _append_valid_strings(target: Array[String], values: Variant) -> void:
    if typeof(values) != TYPE_ARRAY:
        return
    for value in values:
        if typeof(value) == TYPE_STRING and not target.has(value):
            target.append(value)
