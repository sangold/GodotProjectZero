extends Control
class_name InventoryScreen

@onready var inventory_controller: InventoryController = _find_controller()

var _inventory_snapshot: Dictionary = {}


func _ready() -> void:
	GameBus.inventory_changed.connect(_on_inventory_changed)


func _find_controller() -> InventoryController:
	return get_node_or_null("InventoryController")


func _on_inventory_changed(snapshot: Dictionary) -> void:
	_inventory_snapshot = snapshot


func equip_first_item() -> void:
	if inventory_controller == null:
		return
	var new_finds: Array = _inventory_snapshot.get("new_finds", [])
	if new_finds.is_empty():
		return
	var item: Dictionary = new_finds.front()
	inventory_controller.equip(item.get("slot", ""), item.get("item_id", ""))
