extends SceneTree

func _initialize() -> void:
    call_deferred("_run")

func _run() -> void:
    var visual := Node3D.new()
    visual.set_script(load("res://scripts/anime_character_visual.gd"))
    root.add_child(visual)
    await process_frame

    for required_node in ["Body", "Head", "HairCap", "HairFringe", "Eye_White_Left", "Eye_Iris_Left", "Eye_Pupil_Right", "Eye_Glint_Right", "Nose", "Mouth", "Chest_Emblem", "Shoulder_Guard_L", "LeftArm", "RightArm", "LeftLeg", "RightLeg"]:
        if not _check(visual.get_node_or_null(required_node) != null, "Anime character missing visual component: " + required_node):
            return

    if not _check(str(visual.call("get_character_asset_path", "aerin")) == "", "Missing character assets should retain the procedural fallback"):
        return
    if not _check(str(visual.call("get_character_asset_path", "../invalid")) == "", "Asset IDs must not resolve outside the character library"):
        return

    var spike_count := 0
    for child in visual.get_children():
        if str(child.name).begins_with("HairSpike_"):
            spike_count += 1
            if not _check(child is MeshInstance3D and child.mesh is CylinderMesh, "Hair spikes must use supported tapered geometry"):
                return
    if not _check(spike_count == 3, "Anime hairstyle must contain three tapered silhouette spikes"):
        return

    for character_id in ["aerin", "rowan", "sora", "nami"]:
        visual.set_character_profile({"id": character_id})
        if not _check(str(visual.get("character_id")) == character_id, "Character profile must switch identity"):
            return

    print("PASS: anime character geometry, face, tapered hair, articulated limbs and four identity profiles")
    quit(0)

func _check(condition: bool, message: String) -> bool:
    if condition:
        return true
    push_error("FAIL: " + message)
    quit(1)
    return false
