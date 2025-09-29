extends Node
class_name AudioFxManager

const LOOT_SFX_ID: String = "loot_drop"
const ASCEND_SFX_ID: String = "ascend"
const WAVE_CLEAR_SFX_ID: String = "wave_clear"


func _ready() -> void:
	GameBus.loot_drop_generated.connect(_on_loot_drop_generated)
	GameBus.enemy_wave_resolved.connect(_on_enemy_wave_resolved)
	GameBus.progression_state_updated.connect(_on_progression_state_updated)


func _on_loot_drop_generated(_drop_info: Dictionary) -> void:
	Audio.play_sfx_id(LOOT_SFX_ID)


func _on_enemy_wave_resolved(_result: Dictionary) -> void:
	Audio.play_sfx_id(WAVE_CLEAR_SFX_ID)


func _on_progression_state_updated(snapshot: Dictionary) -> void:
	if snapshot.get("ascensions", 0) > 0:
		Audio.play_sfx_id(ASCEND_SFX_ID)
