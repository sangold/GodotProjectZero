extends Node
class_name ProgressionController

func upgrade_skill(skill_id: StringName) -> void:
	GameBus.skill_upgrade_requested.emit(skill_id)


func request_ascension() -> void:
	GameBus.ascend_requested.emit()
