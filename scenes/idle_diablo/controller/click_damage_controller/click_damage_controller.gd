extends Node
class_name ClickDamageController

@export var click_strength: float = 1.0
@export var cooldown_seconds: float = 0.2

var _cooldown_timer := 0.0


func _ready() -> void:
	set_process(true)


func _process(delta: float) -> void:
	if _cooldown_timer > 0.0:
		_cooldown_timer = max(0.0, _cooldown_timer - delta)


func register_click() -> void:
	if _cooldown_timer > 0.0:
		return
	_cooldown_timer = cooldown_seconds
	GameBus.click_damage_requested.emit(click_strength)
	GameBus.audio_fx_requested.emit("click", {})
