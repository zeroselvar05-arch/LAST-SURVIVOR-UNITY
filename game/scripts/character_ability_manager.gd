extends Node
class_name LastSurvivorCharacterAbilityManager

signal character_changed(character_name: String, ability_name: String)
signal ability_feedback(message: String)

var characters: Array = []
var selected_index: int = 0
var cooldown_timer: Timer

func _ready() -> void:
    _load_characters()
    cooldown_timer = Timer.new()
    cooldown_timer.one_shot = true
    add_child(cooldown_timer)

func _load_characters() -> void:
    var file := FileAccess.open("res://data/verdant_reach.json", FileAccess.READ)
    if file == null:
        push_error("Could not load character profiles.")
        return
    var data = JSON.parse_string(file.get_as_text())
    if typeof(data) != TYPE_DICTIONARY:
        push_error("Character profile data is invalid.")
        return
    characters = data.get("characters", [])
    var saved_id := ProgressStore.get_selected_character_id()
    for index in range(characters.size()):
        if str(characters[index].get("id", "")) == saved_id:
            selected_index = index
            return

func get_current_profile() -> Dictionary:
    if characters.is_empty():
        return {}
    return characters[selected_index]

func get_current_character_name() -> String:
    var profile := get_current_profile()
    return str(profile.get("name", "Aerin"))

func get_current_ability_name() -> String:
    var profile := get_current_profile()
    var ability: Dictionary = profile.get("utility_ability", {})
    return str(ability.get("name", "Explore"))

func apply_selected_character() -> void:
    var player := get_tree().get_first_node_in_group("player")
    if player != null and player.has_method("apply_character_profile"):
        player.apply_character_profile(get_current_profile())
    character_changed.emit(get_current_character_name(), get_current_ability_name())

func cycle_character() -> void:
    if characters.is_empty():
        return
    selected_index = (selected_index + 1) % characters.size()
    var profile := get_current_profile()
    ProgressStore.set_selected_character_id(str(profile.get("id", "aerin")))
    apply_selected_character()

func select_character(character_id: String) -> bool:
    for index in range(characters.size()):
        if str(characters[index].get("id", "")) == character_id:
            selected_index = index
            ProgressStore.set_selected_character_id(character_id)
            apply_selected_character()
            return true
    return false

func activate_current_ability() -> void:
    if cooldown_timer != null and cooldown_timer.time_left > 0.0:
        ability_feedback.emit("Your ability is recharging.")
        return
    var player := get_tree().get_first_node_in_group("player")
    if player == null:
        ability_feedback.emit("The ability is not available yet.")
        return

    var profile := get_current_profile()
    var ability: Dictionary = profile.get("utility_ability", {})
    var ability_id := str(ability.get("id", ""))
    var activated := false

    match ability_id:
        "breeze_step":
            activated = player.has_method("perform_breeze_step") and player.perform_breeze_step()
        "root_bridge":
            activated = player.has_method("perform_root_bridge") and player.perform_root_bridge()
        "echo_reveal":
            activated = player.has_method("perform_echo_reveal") and player.perform_echo_reveal()
        "tide_steps":
            activated = player.has_method("perform_tide_steps") and player.perform_tide_steps()

    if activated:
        cooldown_timer.start(6.0)
        ability_feedback.emit(str(ability.get("name", "Ability")) + " activated.")
    else:
        ability_feedback.emit("This ability cannot be used here.")

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("cycle_character") and not event.is_echo():
        cycle_character()
        get_viewport().set_input_as_handled()
    elif event.is_action_pressed("ability") and not event.is_echo():
        activate_current_ability()
        get_viewport().set_input_as_handled()
