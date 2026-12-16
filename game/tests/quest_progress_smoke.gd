extends SceneTree

func _initialize() -> void:
    call_deferred("_run_tests")

func _run_tests() -> void:
    await process_frame
    var progress: Variant = root.get_node_or_null("ProgressStore")
    var quest_manager: Variant = root.get_node_or_null("QuestManager")
    var character_manager: Variant = root.get_node_or_null("CharacterAbilityManager")
    var settings_store: Variant = root.get_node_or_null("SettingsStore")
    if not _check(progress != null, "ProgressStore autoload is missing"):
        return
    if not _check(quest_manager != null, "QuestManager autoload is missing"):
        return
    if not _check(character_manager != null, "CharacterAbilityManager autoload is missing"):
        return
    if not _check(settings_store != null, "SettingsStore autoload is missing"):
        return

    progress.discovered_markers.clear()
    progress.completed_quest_steps.clear()
    progress.completed_quests.clear()
    progress.unlocked_rewards.clear()
    progress.selected_character_id = "aerin"
    progress.save_game()

    if not _check(quest_manager.get_current_quest_name() == "The First Waymark", "First tutorial quest should be active"):
        return
    if not _check(quest_manager.get_current_objective() == "Speak with Tavi at Riverglass Crossing.", "First objective should direct the player to Tavi"):
        return
    if not _check(character_manager.characters.size() == 4, "All four character profiles should load from the content pack"):
        return
    character_manager.selected_index = 0
    character_manager.cycle_character()
    if not _check(progress.get_selected_character_id() == "rowan", "Character cycling should persist the selected character"):
        return
    if not _check(character_manager.select_character("nami"), "Character selection screen should be able to select Nami"):
        return
    if not _check(progress.get_selected_character_id() == "nami", "Direct character selection should persist"):
        return
    progress.set_selected_character_id("aerin")

    settings_store.set_master_volume(0.55)
    settings_store.set_camera_sensitivity(0.0045)
    settings_store.set_reduced_effects(true)
    settings_store.load_settings()
    if not _check(is_equal_approx(settings_store.master_volume, 0.55), "Master volume setting should persist"):
        return
    if not _check(is_equal_approx(settings_store.camera_sensitivity, 0.0045), "Camera sensitivity setting should persist"):
        return
    if not _check(settings_store.reduced_effects, "Reduced effects setting should persist"):
        return

    if not _check(quest_manager.complete_step("meet_tavi"), "Tavi step should complete once"):
        return
    if not _check(not quest_manager.complete_step("meet_tavi"), "A completed quest step must not complete twice"):
        return
    if not _check(quest_manager.get_current_objective() == "Inspect the old stone marker beside the river.", "Quest should advance to marker inspection"):
        return

    if not _check(quest_manager.complete_step("inspect_marker"), "Marker inspection step should complete"):
        return
    if not _check(quest_manager.get_current_objective() == "Activate the marker and record the discovery in the Atlas.", "Quest should advance to waymark activation"):
        return

    if not _check(quest_manager.complete_step("activate_waymark"), "Waymark activation step should complete"):
        return
    if not _check(progress.is_quest_completed("first_waymark"), "First Waymark quest should complete after its three steps"):
        return
    if not _check(progress.has_unlocked_reward("atlas_entry_riverglass"), "First quest should unlock its Atlas entry reward"):
        return
    if not _check(progress.has_unlocked_reward("cosmetic_leaf_pin"), "First quest should unlock its cosmetic reward"):
        return
    if not _check(quest_manager.get_current_quest_name() == "Eyes Above the Canopy", "Next quest should unlock after the first quest"):
        return

    var lens_script: Script = load("res://scripts/canopy_lens_puzzle.gd")
    var lens_puzzle: Variant = lens_script.new()
    lens_puzzle.marker_id = "canopy_observatory"
    lens_puzzle.display_name = "Canopy Observatory"
    lens_puzzle.discovery_text = "The observatory route is now recorded."
    root.add_child(lens_puzzle)
    if not _check(not lens_puzzle.submit_pad(0), "Incorrect beacon order should reset the lens sequence"):
        return
    if not _check(lens_puzzle.submit_pad(1), "Leaf beacon should be accepted first"):
        return
    if not _check(lens_puzzle.submit_pad(2), "Tide beacon should be accepted second"):
        return
    if not _check(lens_puzzle.submit_pad(0), "Sky beacon should complete the lens sequence"):
        return
    if not _check(progress.is_quest_completed("eyes_above_canopy"), "Correct lens sequence should complete the observatory quest"):
        return
    if not _check(progress.is_discovered("canopy_observatory"), "Solved observatory should be added to the Atlas"):
        return
    lens_puzzle.queue_free()


    if not _check(quest_manager.complete_step("speak_keeper"), "Keeper Elin guidance should be recorded"):
        return
    var shrine_script: Script = load("res://scripts/shrine_symbol_puzzle.gd")
    var shrine_puzzle: Variant = shrine_script.new()
    shrine_puzzle.marker_id = "forgotten_shrine"
    shrine_puzzle.display_name = "The Forgotten Shrine"
    shrine_puzzle.discovery_text = "The shrine record is now preserved."
    root.add_child(shrine_puzzle)
    if not _check(not shrine_puzzle.submit_symbol(1), "Incorrect shrine symbol should reset the sequence"):
        return
    if not _check(shrine_puzzle.submit_symbol(0), "Moon seal should be accepted first"):
        return
    if not _check(shrine_puzzle.submit_symbol(2), "River seal should be accepted second"):
        return
    if not _check(shrine_puzzle.submit_symbol(1), "Leaf seal should complete the shrine sequence"):
        return
    if not _check(progress.is_quest_completed("symbols_in_stone"), "Correct shrine sequence should complete its quest"):
        return
    if not _check(progress.is_discovered("forgotten_shrine"), "Solved shrine should be added to the Atlas"):
        return
    shrine_puzzle.queue_free()

    var basin_script: Script = load("res://scripts/basin_route_puzzle.gd")
    var basin_puzzle: Variant = basin_script.new()
    basin_puzzle.marker_id = "mistfall_basin"
    basin_puzzle.display_name = "Mistfall Basin"
    basin_puzzle.discovery_text = "The basin route is restored."
    root.add_child(basin_puzzle)
    if not _check(quest_manager.complete_step("enter_basin"), "Entering Mistfall Basin should begin its quest"):
        return
    if not _check(not basin_puzzle.submit_light(0), "Incorrect basin light should reset the route"):
        return
    if not _check(basin_puzzle.submit_light(2), "Tide light should be accepted first"):
        return
    if not _check(basin_puzzle.submit_light(0), "Moon light should be accepted second"):
        return
    if not _check(basin_puzzle.submit_light(1), "Leaf light should complete the route"):
        return
    if not _check(progress.has_completed_quest_step("follow_lights"), "Aligned basin lights should complete the route step"):
        return
    if not _check(basin_puzzle.restore_beacon(), "Restored route should allow beacon activation"):
        return
    if not _check(progress.is_quest_completed("through_the_mist"), "Restored basin beacon should complete the basin quest"):
        return
    if not _check(progress.is_discovered("mistfall_basin"), "Restored basin should be added to the Atlas"):
        return
    basin_puzzle.queue_free()

    var root_script: Script = load("res://scripts/great_root_puzzle.gd")
    var pad_script: Script = load("res://scripts/puzzle_pad.gd")
    var root_puzzle: Variant = root_script.new()
    root_puzzle.marker_id = "great_root"
    root_puzzle.display_name = "The Great Root"
    root_puzzle.discovery_text = "Verdant Reach is restored."
    var finale_pads: Array = []
    for pad_id in range(4):
        var pad: Area3D = pad_script.new()
        pad.pad_id = pad_id
        pad.display_name = ["Origin", "Canopy", "Mist", "Confirm Signal"][pad_id]
        root_puzzle.add_child(pad)
        finale_pads.append(pad)
    root.add_child(root_puzzle)
    root_puzzle.player_in_range = true
    finale_pads[0].activated.emit(0, "Origin")
    if not _check(root_puzzle.fragment_index == 0, "Wrong first pad activation should reset the finale"):
        return
    finale_pads[1].activated.emit(1, "Canopy")
    if not _check(root_puzzle.fragment_index == 1, "Connected Canopy pad should place the first record"):
        return
    finale_pads[0].activated.emit(0, "Origin")
    if not _check(root_puzzle.fragment_index == 2, "Connected Origin pad should place the second record"):
        return
    finale_pads[2].activated.emit(2, "Mist")
    if not _check(root_puzzle.fragment_index == 3, "Connected Mist pad should place the third record"):
        return
    if not _check(progress.has_completed_quest_step("place_fragments"), "All records should complete the placement step"):
        return
    if not _check(root_puzzle.submit_fragment(3), "Placed records should allow final signal confirmation"):
        return
    if not _check(progress.is_quest_completed("the_great_roots_signal"), "Great Root finale should complete the region quest"):
        return
    if not _check(progress.has_unlocked_reward("verdant_reach_complete"), "Region finale should unlock completion reward"):
        return
    if not _check(progress.is_discovered("great_root"), "Restored Great Root should be added to Atlas"):
        return
    root_puzzle.queue_free()

    if not _check(progress.discover_marker("riverglass_crossing"), "First waymark should be added to the Atlas"):
        return
    progress.save_game()
    progress.load_game()
    if not _check(progress.is_discovered("riverglass_crossing"), "Atlas discovery should survive save and reload"):
        return
    if not _check(progress.is_quest_completed("first_waymark"), "Quest completion should survive save and reload"):
        return
    if not _check(progress.has_completed_quest_step("inspect_marker"), "Quest step progress should survive save and reload"):
        return
    if not _check(progress.has_unlocked_reward("cosmetic_leaf_pin"), "Unlocked rewards should survive save and reload"):
        return
    progress.set_selected_character_id("sora")
    progress.save_game()
    progress.load_game()
    if not _check(progress.get_selected_character_id() == "sora", "Selected character should survive save and reload"):
        return
    if not _check(progress.has_save_data(), "Continue should be enabled after progress exists"):
        return

    print("PASS: first quest progression, unlocks, Atlas discovery, and offline save/reload.")
    quit(0)

func _check(condition: bool, message: String) -> bool:
    if not condition:
        push_error("FAIL: " + message)
        quit(1)
        return false
    return true
