extends Resource
class_name AreaDefinition

@export var area_id: StringName
@export var display_name: String = ""
@export var description: String = ""
@export var recommended_power: int = 0
@export var enemy_scaling: Dictionary = {}
@export var loot_table_id: StringName = ""
@export var environment_tags: Array[StringName] = []
@export var automation_unlock: StringName = ""


func get_scaling(stat_id: StringName, default_value: float = 1.0) -> float:
	return float(enemy_scaling.get(stat_id, default_value))

