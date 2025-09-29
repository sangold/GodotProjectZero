extends Control
class_name FilterEditorPanel

@onready var filter_controller: FilterEditorController = get_node_or_null("FilterEditorController")

var _filter_snapshot: Dictionary = {}


func _ready() -> void:
	GameBus.filter_state_changed.connect(_on_filter_state_changed)
	_on_filter_state_changed(ProfileService.loot_filter_state)


func _on_filter_state_changed(snapshot: Dictionary) -> void:
	_filter_snapshot = snapshot


func add_rule(rule: Dictionary) -> void:
	if filter_controller:
		filter_controller.submit_rule(rule)


func select_profile(profile_id: StringName) -> void:
	if filter_controller:
		filter_controller.select_profile(profile_id)
