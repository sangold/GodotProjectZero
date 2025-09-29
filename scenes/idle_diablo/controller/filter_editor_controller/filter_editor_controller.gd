extends Node
class_name FilterEditorController

func submit_rule(rule: Dictionary) -> void:
	GameBus.filter_rule_updated.emit(rule)


func select_profile(profile_id: StringName) -> void:
	GameBus.filter_profile_selected.emit(profile_id)
