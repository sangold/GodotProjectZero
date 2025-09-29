extends Node
class_name LootManager

func _ready() -> void:
	GameBus.enemy_wave_resolved.connect(_on_enemy_wave_resolved)
	GameBus.loot_action_requested.connect(_on_loot_action_requested)
	GameBus.filter_rule_updated.connect(_on_filter_rule_updated)
	_refresh_from_profile()


func _refresh_from_profile() -> void:
	var tray: Array = ProfileService.inventory_state.get("new_finds", []).duplicate()
	GameBus.loot_tray_updated.emit(tray)
	GameBus.emit_inventory(ProfileService.inventory_state.duplicate(true))


func _on_enemy_wave_resolved(result: Dictionary) -> void:
	var drops: Array = result.get("loot", [])
	if drops.is_empty():
		return
	var inventory_patch := {"new_finds": drops}
	ProfileService.apply_inventory_change(inventory_patch)
	GameBus.loot_drop_generated.emit({"drops": drops, "area_id": result.get("area_id", "")})


func _on_loot_action_requested(action: StringName, context: Dictionary) -> void:
	var loot_patch := {}
	match action:
		"equip":
			loot_patch = {"equipment": {context.get("slot", ""): context.get("item_id", "")}}
		"salvage":
			loot_patch = {"materials": context.get("materials", {})}
		"stash":
			loot_patch = {"stash": context.get("items", [])}
		_:
			return
	ProfileService.apply_inventory_change(loot_patch)
	var tray: Array = ProfileService.inventory_state.get("new_finds", []).duplicate()
	GameBus.loot_tray_updated.emit(tray)


func _on_filter_rule_updated(rule: Dictionary) -> void:
	var filters := ProfileService.loot_filter_state.duplicate(true)
	filters["last_rule"] = rule
	ProfileService.loot_filter_state = filters
	GameBus.filter_state_changed.emit(filters)
