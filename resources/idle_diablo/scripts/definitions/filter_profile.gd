extends Resource
class_name FilterProfile

@export var profile_id: StringName
@export var display_name: String = ""
@export var description: String = ""
@export var rules: Array[Dictionary] = []
@export var automation_flags: Dictionary = {}


func get_rule(index: int) -> Dictionary:
	if index < 0 or index >= rules.size():
		return {}
	return rules[index]

