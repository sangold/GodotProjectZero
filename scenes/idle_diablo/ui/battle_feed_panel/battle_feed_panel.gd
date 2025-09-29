extends Control
class_name BattleFeedPanel

var _combat_history: Array[Dictionary] = []
var _current_state: Dictionary = {}


func _ready() -> void:
	GameBus.combat_state_updated.connect(_on_combat_state_updated)
	GameBus.enemy_wave_resolved.connect(_on_enemy_wave_resolved)


func _on_combat_state_updated(snapshot: Dictionary) -> void:
	_current_state = snapshot


func _on_enemy_wave_resolved(result: Dictionary) -> void:
	_combat_history.append(result)
	if _combat_history.size() > 50:
		_combat_history.pop_front()
