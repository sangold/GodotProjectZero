extends Node
class_name AreaManager

func _ready() -> void:
	_publish_area_options()
	GameBus.area_selected.connect(_on_area_selected)
	ProfileService.profile_loaded.connect(_on_profile_loaded)


func _publish_area_options() -> void:
	var options: Array[Dictionary] = []
	for area_id in GameResources.list_area_ids():
		var area_def: AreaDefinition = GameResources.get_area(area_id)
		if area_def == null:
			continue
		options.append({
			"id": area_id,
			"display_name": area_def.display_name,
			"recommended_power": area_def.recommended_power,
			"tags": area_def.environment_tags
		})
	GameBus.area_options_updated.emit(options)


func _on_area_selected(area_id: StringName) -> void:
	ProfileService.update_area(area_id, 1)


func _on_profile_loaded(_profile_id: StringName) -> void:
	_publish_area_options()
