extends Node
class_name CombatManager

@export var tick_interval_seconds: float = 1.0

var _elapsed := 0.0
var _current_area_id: StringName = "cathedral"


func _ready() -> void:
	GameBus.area_selected.connect(_on_area_selected)
	GameBus.combat_tick.connect(_on_combat_tick)
	GameBus.active_skill_triggered.connect(_on_active_skill_triggered)
	GameBus.click_damage_requested.connect(_on_click_damage_requested)
	_load_initial_state()


func _load_initial_state() -> void:
	var combat_snapshot: Dictionary = ProfileService.combat_state
	_current_area_id = combat_snapshot.get("area_id", _current_area_id)
	GameBus.emit_combat_update(combat_snapshot)


func _on_area_selected(area_id: StringName) -> void:
	_current_area_id = area_id
	ProfileService.update_area(area_id, 1)
	GameBus.emit_combat_update(ProfileService.combat_state.duplicate(true))


func _on_combat_tick(delta: float) -> void:
	_elapsed += delta
	if _elapsed < tick_interval_seconds:
		return
	_elapsed = 0.0
	_simulate_tick()


func _simulate_tick() -> void:
	var results := {
		"area_id": _current_area_id,
		"damage": 0.0,
		"loot": []
	}
	GameBus.enemy_wave_resolved.emit(results)
	GameBus.emit_combat_update(ProfileService.combat_state.duplicate(true))


func _on_active_skill_triggered(skill_id: StringName) -> void:
	# Placeholder for burst damage logic.
	GameBus.audio_fx_requested.emit("skill_cast", {"skill_id": skill_id})


func _on_click_damage_requested(strength: float) -> void:
	# Placeholder for click contribution to combat.
	GameBus.audio_fx_requested.emit("click_damage", {"strength": strength})

