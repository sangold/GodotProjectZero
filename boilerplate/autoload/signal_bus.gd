extends Node

signal main_ready
signal generator_activated(id: String)
signal resource_generated(id: String, amount: int)
signal resource_spent(id: String, amount: int)
signal worker_assigned(role_id: String, generator_id: String)
signal worker_unassigned(role_id: String, generator_id: String)
signal locale_changed(locale_code: String)
signal resources_reloaded

var _signal_names := {}

func _ready() -> void:
    for name in get_signal_list():
        _signal_names[name.name] = true

func has_signal(name: String) -> bool:
    return _signal_names.has(name)

func get_signal_list() -> Array:
    return super.get_signal_list()
