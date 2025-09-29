extends Control
class_name PrestigeAscensionModal

@onready var progression_controller: ProgressionController = get_node_or_null("ProgressionController")

var _pending_snapshot: Dictionary = {}
var is_visible: bool = false


func _ready() -> void:
	GameBus.progression_state_updated.connect(_on_progression_state_updated)


func open() -> void:
	is_visible = true


func close() -> void:
	is_visible = false


func confirm_ascension() -> void:
	if progression_controller:
		progression_controller.request_ascension()
	close()


func _on_progression_state_updated(snapshot: Dictionary) -> void:
	_pending_snapshot = snapshot
