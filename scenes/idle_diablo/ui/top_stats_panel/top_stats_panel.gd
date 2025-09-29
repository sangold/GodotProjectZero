extends Control
class_name TopStatsPanel

@export var debug_output: bool = false

var _last_combat_snapshot: Dictionary = {}
var _last_progression_snapshot: Dictionary = {}
var _last_inventory_snapshot: Dictionary = {}


func _ready() -> void:
	GameBus.combat_state_updated.connect(_on_combat_state_updated)
	GameBus.progression_state_updated.connect(_on_progression_state_updated)
	GameBus.inventory_changed.connect(_on_inventory_changed)
	_apply_initial_state()


func _apply_initial_state() -> void:
	_on_combat_state_updated(ProfileService.combat_state)
	_on_progression_state_updated(ProfileService.progression_state)
	_on_inventory_changed(ProfileService.inventory_state)


func _on_combat_state_updated(snapshot: Dictionary) -> void:
	_last_combat_snapshot = snapshot
	if debug_output:
		print("Combat:", snapshot)


func _on_progression_state_updated(snapshot: Dictionary) -> void:
	_last_progression_snapshot = snapshot
	if debug_output:
		print("Progression:", snapshot)


func _on_inventory_changed(snapshot: Dictionary) -> void:
	_last_inventory_snapshot = snapshot
	if debug_output:
		print("Inventory:", snapshot)
