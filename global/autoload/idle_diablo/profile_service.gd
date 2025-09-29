extends Node
class_name ProfileService

signal profile_loaded(profile_id: StringName)
signal hero_state_changed(hero_state: Dictionary)
signal inventory_state_changed(inventory_state: Dictionary)
signal progression_state_changed(progression_state: Dictionary)
signal area_state_changed(area_state: Dictionary)
signal settings_state_changed(settings_state: Dictionary)

var active_profile_id: StringName = "default"
var hero_state: Dictionary = {}
var combat_state: Dictionary = {}
var inventory_state: Dictionary = {}
var loot_filter_state: Dictionary = {}
var progression_state: Dictionary = {}
var automation_state: Dictionary = {}
var settings_state: Dictionary = {}


func _ready() -> void:
	reset_to_defaults()
	GameBus.settings_update_requested.connect(_on_settings_update_requested)
	GameBus.filter_profile_selected.connect(_on_filter_profile_selected)
	if Game.PARAMS["debug_logs"]:
		print("_AUTOLOAD _READY: " + self.get_name())


func reset_to_defaults() -> void:
	active_profile_id = "default"
	hero_state = {
		"hero_id": "nephalem",
		"level": 1,
		"xp": 0,
		"equipped_items": {},
		"stats": {}
	}
	combat_state = {
		"area_id": "cathedral",
		"enemy_wave": 1,
		"is_active": true
	}
	inventory_state = {
		"equipment": {},
		"materials": {},
		"new_finds": []
	}
	loot_filter_state = {
		"active_profile": "fresh_blood",
		"unlocked_profiles": ["fresh_blood"]
	}
	progression_state = {
		"paragon_points": 0,
		"ascensions": 0,
		"skill_ranks": {}
	}
	automation_state = {
		"idle_multiplier": 1.0,
		"unlocked_routines": []
	}
	settings_state = {
		"audio": {},
		"video": {},
		"preferences": {}
	}
	_emit_state_signals()
	profile_loaded.emit(active_profile_id)


func snapshot() -> Dictionary:
	return {
		"profile_id": active_profile_id,
		"hero": hero_state.duplicate(true),
		"combat": combat_state.duplicate(true),
		"inventory": inventory_state.duplicate(true),
		"filters": loot_filter_state.duplicate(true),
		"progression": progression_state.duplicate(true),
		"automation": automation_state.duplicate(true),
		"settings": settings_state.duplicate(true)
	}


func apply_inventory_change(patch: Dictionary) -> void:
	inventory_state.merge(patch, true)
	var snapshot: Dictionary = inventory_state.duplicate(true)
	inventory_state_changed.emit(snapshot)
	GameBus.emit_inventory(snapshot)


func apply_progression_change(patch: Dictionary) -> void:
	progression_state.merge(patch, true)
	var snapshot: Dictionary = progression_state.duplicate(true)
	progression_state_changed.emit(snapshot)
	GameBus.emit_progression(snapshot)


func update_area(area_id: StringName, wave: int) -> void:
	combat_state["area_id"] = String(area_id)
	combat_state["enemy_wave"] = wave
	var snapshot: Dictionary = combat_state.duplicate(true)
	area_state_changed.emit(snapshot)
	GameBus.emit_combat_update(snapshot)


func update_hero_stats(stats: Dictionary) -> void:
	hero_state["stats"] = stats.duplicate(true)
	hero_state_changed.emit(hero_state.duplicate(true))


func set_settings(settings: Dictionary) -> void:
	settings_state = settings.duplicate(true)
	settings_state_changed.emit(settings_state.duplicate(true))
	GameBus.settings_state_applied.emit(settings_state.duplicate(true))


func _emit_state_signals() -> void:
	hero_state_changed.emit(hero_state.duplicate(true))
	inventory_state_changed.emit(inventory_state.duplicate(true))
	progression_state_changed.emit(progression_state.duplicate(true))
	area_state_changed.emit(combat_state.duplicate(true))
	settings_state_changed.emit(settings_state.duplicate(true))
	GameBus.emit_combat_update(combat_state.duplicate(true))
	GameBus.emit_inventory(inventory_state.duplicate(true))
	GameBus.emit_progression(progression_state.duplicate(true))
	GameBus.filter_state_changed.emit(loot_filter_state.duplicate(true))
	GameBus.settings_state_applied.emit(settings_state.duplicate(true))


func _on_settings_update_requested(category: StringName, payload: Dictionary) -> void:
	var settings := settings_state.duplicate(true)
	settings[category] = payload
	set_settings(settings)


func _on_filter_profile_selected(profile_id: StringName) -> void:
	loot_filter_state["active_profile"] = profile_id
	GameBus.filter_state_changed.emit(loot_filter_state.duplicate(true))
