extends Resource
class_name LootTable

@export var loot_table_id: StringName
@export var rarity_weights: Dictionary = {}
@export var drop_groups: Dictionary = {}
@export var guaranteed_rolls: int = 0
@export var bonus_rolls_by_tag: Dictionary = {}


func get_weight(rarity: StringName) -> float:
	return float(rarity_weights.get(rarity, 0.0))


func get_entries(group_id: StringName) -> Array:
	return drop_groups.get(group_id, [])

