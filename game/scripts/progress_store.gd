extends Node

const SAVE_PATH := "user://last_survivor_save.json"
const SAVE_SCHEMA_VERSION := 1

var discovered_markers: Array[String] = []

func _ready() -> void:
    load_game()

func is_discovered(marker_id: String) -> bool:
    return discovered_markers.has(marker_id)

func discover_marker(marker_id: String) -> bool:
    if marker_id.is_empty() or discovered_markers.has(marker_id):
        return false
    discovered_markers.append(marker_id)
    save_game()
    return true

func get_discovered_count() -> int:
    return discovered_markers.size()

func save_game() -> void:
    var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
    if file == null:
        push_warning("Could not open the local save file for writing.")
        return
    var payload := {
        "schema_version": SAVE_SCHEMA_VERSION,
        "discovered_markers": discovered_markers
    }
    file.store_string(JSON.stringify(payload))

func load_game() -> void:
    discovered_markers.clear()
    if not FileAccess.file_exists(SAVE_PATH):
        return
    var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
    if file == null:
        push_warning("Could not open the local save file for reading.")
        return
    var parsed = JSON.parse_string(file.get_as_text())
    if typeof(parsed) != TYPE_DICTIONARY:
        push_warning("The local save file is invalid; starting with an empty Atlas.")
        return
    if int(parsed.get("schema_version", 0)) != SAVE_SCHEMA_VERSION:
        push_warning("The local save schema is not supported; starting with an empty Atlas.")
        return
    var saved_ids = parsed.get("discovered_markers", [])
    if typeof(saved_ids) != TYPE_ARRAY:
        return
    for value in saved_ids:
        if typeof(value) == TYPE_STRING and not discovered_markers.has(value):
            discovered_markers.append(value)
