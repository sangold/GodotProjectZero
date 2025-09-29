extends Control
class_name LootTrayPanel

@onready var loot_controller: LootDecisionController = _find_controller()

var _current_tray: Array = []


func _ready() -> void:
	GameBus.loot_tray_updated.connect(_on_loot_tray_updated)


func _find_controller() -> LootDecisionController:
	return get_node_or_null("LootDecisionController")


func _on_loot_tray_updated(snapshot: Array) -> void:
	_current_tray = snapshot


func salvage_all_commons() -> void:
	if loot_controller == null:
		return
	for item_data in _current_tray:
		if item_data.get("rarity", "") == "common":
			loot_controller.salvage(item_data.get("item_id", ""), {"common_essence": 1})
