extends Node
class_name InventoryController

func equip(slot_id: StringName, item_id: StringName) -> void:
	GameBus.equip_slot_changed.emit(slot_id, item_id)


func move_to_stash(item_id: StringName) -> void:
	GameBus.stash_transfer_requested.emit(item_id, "stash")
