extends Control
class_name SkillsPanel

@onready var skill_controller: SkillActivationController = get_node_or_null("SkillActivationController")
@onready var progression_controller: ProgressionController = get_node_or_null("ProgressionController")

var _skill_snapshot: Dictionary = {}


func _ready() -> void:
	GameBus.progression_state_updated.connect(_on_progression_state_updated)


func _on_progression_state_updated(snapshot: Dictionary) -> void:
	_skill_snapshot = snapshot.get("skill_ranks", {})


func trigger_skill(skill_id: StringName) -> void:
	if skill_controller:
		skill_controller.trigger_skill(skill_id)


func upgrade_skill(skill_id: StringName) -> void:
	if progression_controller:
		progression_controller.upgrade_skill(skill_id)
