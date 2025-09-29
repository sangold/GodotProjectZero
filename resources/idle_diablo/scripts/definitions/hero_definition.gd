extends Resource
class_name HeroDefinition

@export var hero_id: StringName
@export var display_name: String = ""
@export var description: String = ""
@export var base_stats: Dictionary = {}
@export var starting_skills: Array[StringName] = []
@export var starting_area: StringName = ""


func get_stat(stat_id: StringName, default_value: float = 0.0) -> float:
	return float(base_stats.get(stat_id, default_value))


func has_skill(skill_id: StringName) -> bool:
	return skill_id in starting_skills
