extends SceneTree

func _initialize() -> void:
    call_deferred("_run")

func _run() -> void:
    var weapon := Node.new()
    weapon.name = "WeaponReloadTest"
    weapon.set_script(load("res://scripts/battle_royale_hitscan_weapon.gd"))
    root.add_child(weapon)
    await process_frame

    weapon.set("magazine_capacity", 24)
    weapon.set("ammo_in_magazine", 0)
    weapon.set("reserve_ammo", 11)
    weapon.set("maximum_reserve_ammo", 120)
    weapon.set("reload_duration", 0.05)

    if not _check(weapon.begin_reload(), "Reload should begin when magazine is empty and reserve ammo exists"):
        return
    if not _check(not weapon.begin_reload(), "A second reload must not start while reloading"):
        return
    if not _check(not weapon.try_fire(Vector3.ZERO, Vector3.FORWARD, null, "reload_test"), "Firing must be blocked during reload"):
        return
    await create_timer(0.12).timeout
    if not _check(not bool(weapon.get("_is_reloading")), "Reload should finish after its timer"):
        return
    if not _check(int(weapon.get("ammo_in_magazine")) == 11, "Partial reserve should load only the available rounds"):
        return
    if not _check(int(weapon.get("reserve_ammo")) == 0, "Reload must consume exactly the rounds transferred"):
        return

    if not _check(not weapon.begin_reload(), "Reload must reject an empty reserve"):
        return
    if not _check(weapon.add_reserve_ammo(500) == 120, "Reserve pickup must respect the configured ammo cap"):
        return
    if not _check(int(weapon.get("reserve_ammo")) == 120, "Reserve ammo must never exceed its cap"):
        return
    if not _check(weapon.begin_reload(), "Reload should restart when reserve ammo becomes available"):
        return
    await create_timer(0.12).timeout
    if not _check(int(weapon.get("ammo_in_magazine")) == 24, "Reload should fill the magazine to capacity"):
        return
    if not _check(int(weapon.get("reserve_ammo")) == 107, "Reload should deduct only the rounds loaded"):
        return

    print("PASS: reload state, duplicate prevention, firing lockout, partial reload, full reload and ammo caps")
    quit(0)

func _check(condition: bool, message: String) -> bool:
    if condition:
        return true
    push_error("FAIL: " + message)
    quit(1)
    return false
