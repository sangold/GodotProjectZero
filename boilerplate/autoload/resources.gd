extends Node

## Resources.gd
## Minimal content loader that mirrors the production project's data-driven layer.

@export var resources_root := "res://resources"

var resource_generators: Dictionary = {}
var worker_roles: Dictionary = {}
var tabs: Dictionary = {}
var events: Dictionary = {}

func _ready() -> void:
    _cache_resources()

func _cache_resources() -> void:
    resource_generators.clear()
    worker_roles.clear()
    tabs.clear()
    events.clear()

    if not DirAccess.dir_exists_absolute(resources_root):
        push_warning("Resources root %s not found; skipping cache" % resources_root)
        return

    _cache_directory(resources_root)

func _cache_directory(path: String) -> void:
    var dir := DirAccess.open(path)
    if dir == null:
        push_warning("Failed to open directory %s" % path)
        return

    dir.list_dir_begin()
    var file_name := dir.get_next()
    while file_name != "":
        if dir.current_is_dir():
            _cache_directory(path.path_join(file_name))
        elif file_name.ends_with(".tres"):
            _register_resource(path.path_join(file_name))
        file_name = dir.get_next()

func _register_resource(path: String) -> void:
    var resource := load(path)
    if resource == null:
        push_warning("Failed to load resource at %s" % path)
        return

    if resource is ResourceGenerator:
        resource_generators[resource.id] = resource
    elif resource is WorkerRole:
        worker_roles[resource.id] = resource
    elif resource is TabDefinition:
        tabs[resource.id] = resource
    elif resource is GameEvent:
        events[resource.id] = resource
    else:
        push_warning("Unhandled resource type for %s" % path)

func get_definition(collection: Dictionary, id: String) -> Resource:
    return collection.get(id)

func reload() -> void:
    _cache_resources()
    SignalBus.resources_reloaded.emit()
