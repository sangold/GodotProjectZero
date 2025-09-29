extends Node
class_name ProgressionManager

@export var base_wave_xp: int = 5


func _ready() -> void:
	GameBus.enemy_wave_resolved.connect(_on_enemy_wave_resolved)
	GameBus.skill_upgrade_requested.connect(_on_skill_upgrade_requested)
	GameBus.ascend_requested.connect(_on_ascend_requested)
	GameBus.emit_progression(ProfileService.progression_state.duplicate(true))


func _on_enemy_wave_resolved(result: Dictionary) -> void:
	var xp_reward: int = int(result.get("xp", base_wave_xp))
	if xp_reward <= 0:
		return
	var new_total: int = ProfileService.progression_state.get("xp", 0) + xp_reward
	ProfileService.apply_progression_change({"xp": new_total})
	GameBus.emit_progression(ProfileService.progression_state.duplicate(true))


func _on_skill_upgrade_requested(skill_id: StringName) -> void:
	var progression := ProfileService.progression_state.duplicate(true)
	var skill_ranks: Dictionary = progression.get("skill_ranks", {})
	skill_ranks[skill_id] = skill_ranks.get(skill_id, 0) + 1
	progression["skill_ranks"] = skill_ranks
	ProfileService.progression_state = progression
	GameBus.emit_progression(progression)


func _on_ascend_requested() -> void:
	var progression := ProfileService.progression_state.duplicate(true)
	progression["ascensions"] = progression.get("ascensions", 0) + 1
	progression["xp"] = 0
	ProfileService.progression_state = progression
	ProfileService.reset_to_defaults()
	GameBus.emit_progression(progression)
	GameBus.audio_fx_requested.emit("ascend", {})
