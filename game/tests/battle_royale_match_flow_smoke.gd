extends SceneTree

func _initialize() -> void:
    call_deferred("_run_tests")

func _run_tests() -> void:
    var flow_script: Script = load("res://scripts/battle_royale_match_flow.gd")
    if not _check(flow_script != null, "Battle Royale match-flow script must load"):
        return

    var flow: Variant = flow_script.new()
    if not _check(not flow.begin_deployment(), "A match must reject deployment below its minimum combatant count"):
        return
    if not _check(flow.register_combatant("player"), "Player should register in the lobby"):
        return
    if not _check(not flow.register_combatant("player"), "Duplicate combatant IDs must be rejected"):
        return
    if not _check(flow.register_combatant("bot_01"), "First bot should register"):
        return
    if not _check(flow.register_combatant("bot_02"), "Second bot should register"):
        return
    if not _check(flow.register_combatant("bot_03"), "Third bot should register"):
        return
    if not _check(flow.get_alive_count() == 4, "Lobby roster should report four living combatants"):
        return
    if not _check(flow.begin_deployment(), "A valid lobby should enter deployment"):
        return
    if not _check(not flow.register_combatant("late_joiner"), "Roster must lock after deployment begins"):
        return
    if not _check(flow.begin_match(), "Deployment should transition into an active match"):
        return
    if not _check(not flow.record_elimination("missing_bot", "player"), "Unknown combatants must not be eliminable"):
        return
    if not _check(flow.record_elimination("bot_01", "player"), "A valid elimination should be recorded"):
        return
    if not _check(not flow.record_elimination("bot_01", "player"), "A combatant cannot be eliminated twice"):
        return
    if not _check(flow.get_elimination_count("player") == 1, "Attacker elimination count should increment once"):
        return
    if not _check(flow.enter_final_circle(3), "Match should enter the final circle at the configured alive count"):
        return
    if not _check(flow.record_elimination("bot_02", "bot_03"), "Final-circle eliminations should be accepted"):
        return
    if not _check(flow.record_elimination("bot_03", "player"), "The final bot elimination should complete the match"):
        return
    if not _check(flow.phase == 4, "Match should finish in COMPLETE phase"):
        return
    if not _check(flow.get_winner_id() == "player", "The last living combatant should be declared the winner"):
        return
    if not _check(flow.get_alive_count() == 1, "Completed match should retain one living winner"):
        return
    if not _check(flow.get_elimination_count("player") == 2, "Player elimination total should be correct"):
        return

    flow.reset_match()
    if not _check(flow.phase == 0 and flow.get_alive_count() == 0, "Reset should clear roster and return to lobby"):
        return
    print("PASS: Battle Royale match-flow state, roster, elimination, final-circle, winner, and reset tests")
    quit(0)

func _check(condition: bool, message: String) -> bool:
    if condition:
        return true
    push_error("FAIL: " + message)
    quit(1)
    return false
