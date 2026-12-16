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
    print("VERDANT TRIAL SMOKE TEST PASSED")
    quit(0)
