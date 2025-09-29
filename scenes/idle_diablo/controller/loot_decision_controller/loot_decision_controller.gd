extends Node
class_name LootDecisionController

func equip(item_id: StringName, slot_id: StringName) -> void:
	GameBus.loot_action_requested.emit("equip", {"item_id": item_id, "slot": slot_id})


func salvage(item_id: StringName, materials: Dictionary) -> void:
	GameBus.loot_action_requested.emit("salvage", {"item_id": item_id, "materials": materials})


func send_to_stash(items: Array) -> void:
	GameBus.loot_action_requested.emit("stash", {"items": items})
