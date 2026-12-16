extends Node
class_name LastSurvivorSettingsStore

const SETTINGS_PATH := "user://last_survivor_settings.json"

var master_volume: float = 0.8
var camera_sensitivity: float = 0.003
var reduced_effects: bool = false

func _ready() -> void:
    load_settings()

func set_master_volume(value: float) -> void:
    master_volume = clampf(value, 0.0, 1.0)
    _apply_master_volume()
    save_settings()

func set_camera_sensitivity(value: float) -> void:
    camera_sensitivity = clampf(value, 0.001, 0.01)
    save_settings()

func set_reduced_effects(enabled: bool) -> void:
    reduced_effects = enabled
    save_settings()

func save_settings() -> void:
    var file := FileAccess.open(SETTINGS_PATH, FileAccess.WRITE)
    if file == null:
        push_warning("Could not save settings.")
        return
    file.store_string(JSON.stringify({
        "schema_version": 1,
        "master_volume": master_volume,
        "camera_sensitivity": camera_sensitivity,
        "reduced_effects": reduced_effects
    }))

func load_settings() -> void:
    if not FileAccess.file_exists(SETTINGS_PATH):
        _apply_master_volume()
        return
    var file := FileAccess.open(SETTINGS_PATH, FileAccess.READ)
    if file == null:
        _apply_master_volume()
        return
    var data = JSON.parse_string(file.get_as_text())
    if typeof(data) != TYPE_DICTIONARY or int(data.get("schema_version", 0)) != 1:
        _apply_master_volume()
        return
    master_volume = clampf(float(data.get("master_volume", 0.8)), 0.0, 1.0)
    camera_sensitivity = clampf(float(data.get("camera_sensitivity", 0.003)), 0.001, 0.01)
    reduced_effects = bool(data.get("reduced_effects", false))
    _apply_master_volume()

func _apply_master_volume() -> void:
    var bus_index := AudioServer.get_bus_index("Master")
    if bus_index >= 0:
        AudioServer.set_bus_volume_db(bus_index, linear_to_db(maxf(master_volume, 0.001)))
