extends Node
class_name SkillActivationController

var _cooldowns: Dictionary = {}


func _ready() -> void:
	set_process(true)
	for skill_id in GameResources.list_skill_ids():
		_cooldowns[skill_id] = 0.0


func _process(delta: float) -> void:
	for skill_id in _cooldowns.keys():
		var remaining: float = max(0.0, _cooldowns[skill_id] - delta)
		_cooldowns[skill_id] = remaining
		if remaining <= 0.0:
			GameBus.skill_cooldown_updated.emit(skill_id, 0.0)


func trigger_skill(skill_id: StringName) -> void:
	var skill_def: SkillDefinition = GameResources.get_skill(skill_id)
	if skill_def == null:
		push_warning("Unknown skill: %s" % skill_id)
		return
	if _cooldowns.get(skill_id, 0.0) > 0.0:
		return
	_cooldowns[skill_id] = skill_def.cooldown_seconds
	GameBus.active_skill_triggered.emit(skill_id)
	GameBus.skill_cooldown_updated.emit(skill_id, skill_def.cooldown_seconds)
