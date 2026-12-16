extends SceneTree

const WORLD_SCRIPT = preload("res://scripts/battle_royale_world_builder.gd")

func _initialize() -> void:
    call_deferred("_run")

func _run() -> void:
    var world := Node3D.new()
    world.set_script(WORLD_SCRIPT)
    root.add_child(world)
    await process_frame

    var landmarks := get_nodes_in_group("battle_landmarks")
    var cover := get_nodes_in_group("battle_cover")
    var water := get_nodes_in_group("battle_water")
    var tree_count := 0
    var waymark_count := 0
    for node in world.get_children():
        if str(node.name).begins_with("Forest_Tree_"):
            tree_count += 1
        if str(node.name).begins_with("Atlas_Waymark_"):
            waymark_count += 1

    if not _check(landmarks.size() >= 4, "Major Verdant Reach landmarks should be registered for discovery"):
        return
    if not _check(cover.size() >= 35, "World should expose tactical cover for AI"):
        return
    if not _check(water.size() >= 2, "River and basin water should be present"):
        return
    if not _check(tree_count >= 20, "Forest canopy should be populated"):
        return
    if not _check(waymark_count >= 6, "Atlas waymarks should be distributed through the region"):
        return
    if not _check(world.get_node_or_null("Landmark_Canopy_Observatory_Base") != null, "Canopy Observatory should exist"):
        return
    if not _check(world.get_node_or_null("Landmark_Forgotten_Shrine_Floor") != null, "Forgotten Shrine should exist"):
        return
    if not _check(world.get_node_or_null("Riverglass_River") != null, "Riverglass river should exist"):
        return
    if not _check(world.get_node("Landmark_GreatRoot").get_meta("landmark_id") == "great_root", "Great Root should expose its discovery identifier"):
        return
    print("PASS: Verdant Reach battlefield biomes, landmarks, river crossings, foliage, waymarks, and tactical cover")
    quit(0)

func _check(condition: bool, message: String) -> bool:
    if condition:
        return true
    push_error("FAIL: " + message)
    quit(1)
    return false
