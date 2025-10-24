extends Resource
class_name ResourceGenerator

@export var id := ""
@export var display_name := ""
@export var cost := 10
@export var production := 1
@export var cooldown := 1.0

func get_display_text() -> String:
    return "%s (cost: %s, production: %s)" % [display_name, cost, production]

func is_unique() -> bool:
    return false
