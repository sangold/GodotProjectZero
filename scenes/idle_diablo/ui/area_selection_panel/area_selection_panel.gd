extends Control
class_name AreaSelectionPanel

@onready var area_controller: AreaSelectController = _find_controller()

var _options: Array[Dictionary] = []


func _ready() -> void:
	GameBus.area_options_updated.connect(_on_area_options_updated)


func _find_controller() -> AreaSelectController:
	return get_node_or_null("AreaSelectController")


func _on_area_options_updated(options: Array[Dictionary]) -> void:
	_options = options


func select_area_by_index(index: int) -> void:
	if area_controller == null or index < 0 or index >= _options.size():
		return
	var option: Dictionary = _options[index]
	area_controller.request_area(option.get("id", ""))
