extends Node
class_name AreaSelectController

func request_area(area_id: StringName) -> void:
	GameBus.area_selected.emit(area_id)


func request_return_to_town() -> void:
	GameBus.return_to_town_requested.emit()
