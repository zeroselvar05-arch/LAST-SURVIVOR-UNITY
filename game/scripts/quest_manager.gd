extends Node
class_name LastSurvivorQuestManager

signal quest_updated(quest_name: String, objective: String)
signal quest_completed(quest_name: String, reward_names: Array[String])

var quests: Array = []
var reward_names_by_id: Dictionary = {}

func _ready() -> void:
    _load_quests()
    _complete_ready_quests()

func _load_quests() -> void:
    var file := FileAccess.open("res://data/verdant_reach.json", FileAccess.READ)
    if file == null:
        push_error("Could not load the Verdant Reach quest data.")
        return
    var data = JSON.parse_string(file.get_as_text())
    if typeof(data) != TYPE_DICTIONARY:
        push_error("The Verdant Reach quest data is invalid.")
        return
    quests = data.get("quests", [])
    reward_names_by_id.clear()
    for reward in data.get("rewards", []):
        reward_names_by_id[str(reward.get("id", ""))] = str(reward.get("name", ""))

func complete_step(step_id: String) -> bool:
    if not ProgressStore.complete_quest_step(step_id):
        return false
    _complete_ready_quests()
    quest_updated.emit(get_current_quest_name(), get_current_objective())
    return true

func get_current_quest_name() -> String:
    for quest in quests:
        var quest_id := str(quest.get("id", ""))
        if not ProgressStore.is_quest_completed(quest_id) and _prerequisites_met(quest):
            return str(quest.get("name", "Explore Verdant Reach"))
    return "Verdant Reach Restored"

func get_current_objective() -> String:
    for quest in quests:
        var quest_id := str(quest.get("id", ""))
        if ProgressStore.is_quest_completed(quest_id) or not _prerequisites_met(quest):
            continue
        for step in quest.get("steps", []):
            var step_id := str(step.get("id", ""))
            if not ProgressStore.has_completed_quest_step(step_id):
                return str(step.get("objective", "Explore the region."))
    return "Explore Verdant Reach and record its remaining discoveries."

func _prerequisites_met(quest: Dictionary) -> bool:
    for prerequisite in quest.get("prerequisites", []):
        if not ProgressStore.is_quest_completed(str(prerequisite)):
            return false
    return true

func _complete_ready_quests() -> void:
    var changed := true
    while changed:
        changed = false
        for quest in quests:
            var quest_id := str(quest.get("id", ""))
            if quest_id.is_empty() or ProgressStore.is_quest_completed(quest_id):
                continue
            if not _prerequisites_met(quest):
                continue
            var all_steps_complete := true
            for step in quest.get("steps", []):
                if not ProgressStore.has_completed_quest_step(str(step.get("id", ""))):
                    all_steps_complete = false
                    break
            if all_steps_complete and ProgressStore.complete_quest(quest_id):
                changed = true
                var reward_names: Array[String] = []
                for reward_id in quest.get("completion_rewards", []):
                    var reward_key := str(reward_id)
                    if ProgressStore.unlock_reward(reward_key):
                        reward_names.append(str(reward_names_by_id.get(reward_key, reward_key)))
                quest_completed.emit(str(quest.get("name", quest_id)), reward_names)
