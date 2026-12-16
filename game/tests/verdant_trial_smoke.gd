extends SceneTree

func _initialize() -> void:
    call_deferred("_run")

func _run() -> void:
    var packed := load("res://scenes/main.tscn") as PackedScene
    if packed == null:
        push_error("Could not load the exploration scene.")
        quit(1)
        return
    var scene := packed.instantiate()
    root.add_child(scene)
    await process_frame
    var trial := scene.get_node_or_null("VerdantTrial")
    if trial == null:
        push_error("VerdantTrial manager is missing from the main scene.")
        quit(1)
        return
    if trial.get_child_count() < 11:
        push_error("Expected five resonance gates and their visual components.")
        quit(1)
        return
    var player := Node3D.new()
    player.add_to_group("player")
    scene.add_child(player)
    for gate_data in trial.GATES:
        trial._on_gate_body_entered(player, str(gate_data["id"]))
    if trial.collected.size() != 5 or not trial.finished:
        push_error("The resonance trial did not complete after all five waymarks.")
        quit(1)
        return
    if not ProgressStore.has_completed_trial("verdant_resonance_run"):
        push_error("Completing all gates should persist the trial completion.")
        quit(1)
        return
    if not ProgressStore.has_unlocked_reward("cosmetic_resonance_trail"):
        push_error("Completing the trial should unlock its cosmetic reward.")
        quit(1)
        return
    if not ProgressStore.complete_trial("verdant_trial_smoke", 72.5):
        push_error("The first trial result should create a personal best.")
        quit(1)
        return
    if ProgressStore.complete_trial("verdant_trial_smoke", 80.0):
        push_error("A slower replay must not replace the personal best.")
        quit(1)
        return
    if not is_equal_approx(ProgressStore.get_trial_best_time("verdant_trial_smoke"), 72.5):
        push_error("The personal best time was not retained.")
        quit(1)
        return
    ProgressStore.save_game()
    ProgressStore.load_game()
    if not ProgressStore.has_completed_trial("verdant_trial_smoke"):
        push_error("Trial completion was not saved locally.")
        quit(1)
        return
    if not is_equal_approx(ProgressStore.get_trial_best_time("verdant_trial_smoke"), 72.5):
        push_error("The personal best was not restored from the local save.")
        quit(1)
        return
    print("VERDANT TRIAL PERSISTENCE SMOKE TEST PASSED")
    quit(0)
