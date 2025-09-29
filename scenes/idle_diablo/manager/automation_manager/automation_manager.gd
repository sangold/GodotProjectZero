extends Node
class_name AutomationManager

@export var combat_tick_rate: float = 1.0
@export var loot_tick_rate: float = 2.0

var _combat_elapsed := 0.0
var _loot_elapsed := 0.0


func _ready() -> void:
	set_process(true)


func _process(delta: float) -> void:
	_combat_elapsed += delta
	_loot_elapsed += delta
	if _combat_elapsed >= combat_tick_rate:
		_combat_elapsed -= combat_tick_rate
		GameBus.combat_tick.emit(combat_tick_rate)
		GameBus.automation_tick_processed.emit({"type": "combat", "delta": combat_tick_rate})
	if _loot_elapsed >= loot_tick_rate:
		_loot_elapsed -= loot_tick_rate
		GameBus.loot_tick.emit(loot_tick_rate)
		GameBus.automation_tick_processed.emit({"type": "loot", "delta": loot_tick_rate})
