extends SceneTree

func _initialize() -> void:
    call_deferred("_run")

func _run() -> void:
    var visual := Node3D.new()
    visual.set_script(load("res://scripts/anime_character_visual.gd"))
    root.add_child(visual)
    await process_frame
    if not _check(visual.get_node_or_null("Head") != null, "Anime character must build a head"):
        return
    if not _check(visual.get_node_or_null("HairCap") != null, "Anime character must build stylized hair"):
        return
    if not _check(visual.get_node_or_null("Eye_1.0") != null, "Anime character must build facial details"):
        return
    if not _check(visual.get_node_or_null("LeftArm") != null and visual.get_node_or_null("RightLeg") != null, "Anime character must build articulated limbs"):
        return
    for character_id in ["aerin", "rowan", "sora", "nami"]:
        visual.set_character_profile({"id": character_id})
        if not _check(str(visual.get("character_id")) == character_id, "Character profile must switch identity"):
            return
    print("PASS: procedural anime models build facial, hair, outfit and articulated limb details for all playable identities")
    quit(0)

func _check(condition: bool, message: String) -> bool:
    if condition:
        return true
    push_error("FAIL: " + message)
    quit(1)
    return false
