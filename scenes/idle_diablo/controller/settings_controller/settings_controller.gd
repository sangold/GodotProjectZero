extends Node
class_name SettingsController

func update_settings(category: StringName, payload: Dictionary) -> void:
	GameBus.settings_update_requested.emit(category, payload)
