extends Node

## SaveFile.gd
## Centralized data store for the boilerplate project.

@export var autosave_seconds := 30
@export var save_path := "user://save.json"

var resources := {}
var workers := {}
var settings := {
    "theme": "dark",
    "locale": "en"
}
var metadata := {}

var _autosave_timer: Timer

func _ready() -> void:
    _autosave_timer = Timer.new()
    _autosave_timer.wait_time = autosave_seconds
    _autosave_timer.timeout.connect(_on_autosave_timeout)
    add_child(_autosave_timer)
    _autosave_timer.start()

    if FileAccess.file_exists(save_path):
        load_save()
    else:
        _initialize_defaults()

    SignalBus.locale_changed.connect(_on_locale_changed)

func _initialize_defaults() -> void:
    resources = {}
    workers = {}
    metadata = {
        "created_at": Time.get_datetime_dict_from_system(),
    }
    persist()

func mutate_resource(id: String, delta: int) -> void:
    var current := resources.get(id, 0)
    var next := max(0, current + delta)
    resources[id] = next
    if delta >= 0:
        SignalBus.resource_generated.emit(id, delta)
    else:
        SignalBus.resource_spent.emit(id, -delta)
    persist()

func assign_worker(role_id: String, generator_id: String) -> void:
    var assigned := workers.get(role_id, [])
    if generator_id in assigned:
        return
    assigned.append(generator_id)
    workers[role_id] = assigned
    SignalBus.worker_assigned.emit(role_id, generator_id)
    persist()

func unassign_worker(role_id: String, generator_id: String) -> void:
    var assigned := workers.get(role_id, [])
    if generator_id not in assigned:
        return
    assigned.erase(generator_id)
    workers[role_id] = assigned
    SignalBus.worker_unassigned.emit(role_id, generator_id)
    persist()

func set_setting(key: String, value) -> void:
    settings[key] = value
    persist()

func load_save() -> void:
    var file := FileAccess.open(save_path, FileAccess.READ)
    if file == null:
        push_warning("Failed to open save file")
        return
    var content := file.get_as_text()
    var parsed := JSON.parse_string(content)
    if typeof(parsed) == TYPE_DICTIONARY:
        resources = parsed.get("resources", {})
        workers = parsed.get("workers", {})
        settings = parsed.get("settings", settings)
        metadata = parsed.get("metadata", metadata)
    else:
        push_warning("Save file corrupted, reinitializing")
        _initialize_defaults()

func persist() -> void:
    var file := FileAccess.open(save_path, FileAccess.WRITE)
    if file == null:
        push_warning("Failed to open save file for writing")
        return
    var payload := {
        "resources": resources,
        "workers": workers,
        "settings": settings,
        "metadata": metadata,
        "last_saved_at": Time.get_datetime_dict_from_system()
    }
    file.store_string(JSON.stringify(payload))

func _on_autosave_timeout() -> void:
    persist()

func _on_locale_changed(locale_code: String) -> void:
    settings["locale"] = locale_code
    persist()
