extends Resource
class_name SkillDefinition

@export var skill_id: StringName
@export var display_name: String = ""
@export var description: String = ""
@export_enum("auto", "active", "passive") var skill_kind: String = "auto"
@export var cooldown_seconds: float = 0.0
@export var resource_costs: Dictionary = {}
@export var tags: Array[StringName] = []
@export var base_multiplier: float = 1.0


func is_active() -> bool:
        return skill_kind == "active"


func is_auto() -> bool:
        return skill_kind == "auto"
