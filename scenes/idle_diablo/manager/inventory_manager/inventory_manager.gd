extends Node
class_name InventoryManager

func _ready() -> void:
	GameBus.equip_slot_changed.connect(_on_equip_slot_changed)
	GameBus.stash_transfer_requested.connect(_on_stash_transfer_requested)
	GameBus.loot_tray_updated.emit(ProfileService.inventory_state.get("new_finds", []).duplicate())
	GameBus.emit_inventory(ProfileService.inventory_state.duplicate(true))


func _on_equip_slot_changed(slot_id: StringName, item_id: StringName) -> void:
	var patch := {"equipment": {slot_id: item_id}}
	ProfileService.apply_inventory_change(patch)
	GameBus.equipment_stats_updated.emit(_build_equipment_stats())


func _on_stash_transfer_requested(item_id: StringName, destination: StringName) -> void:
	var stash: Array = ProfileService.inventory_state.get("stash", [])
	stash.append({"item_id": item_id, "destination": destination})
	ProfileService.apply_inventory_change({"stash": stash})


func _build_equipment_stats() -> Dictionary:
	var equipment: Dictionary = ProfileService.inventory_state.get("equipment", {})
	return {"equipment_slots": equipment}
