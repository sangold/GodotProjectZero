extends Control
class_name SettingsOverlay

@onready var settings_controller: SettingsController = get_node_or_null("SettingsController")

var _settings_snapshot: Dictionary = {}


func _ready() -> void:
	GameBus.settings_state_applied.connect(_on_settings_state_applied)
	_on_settings_state_applied(ProfileService.settings_state)


func _on_settings_state_applied(snapshot: Dictionary) -> void:
	_settings_snapshot = snapshot


func update_category(category: StringName, payload: Dictionary) -> void:
	if settings_controller:
		settings_controller.update_settings(category, payload)
