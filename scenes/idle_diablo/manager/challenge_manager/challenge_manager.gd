extends Node
class_name ChallengeManager

var _active_challenges: Array[Dictionary] = [
	{"id": "daily_kills", "progress": 0, "target": 50, "reward": "blood_shard"}
]


func _ready() -> void:
	_emit_state()
	GameBus.enemy_wave_resolved.connect(_on_enemy_wave_resolved)
	GameBus.challenge_rewards_claimed.connect(_on_rewards_claimed)


func _on_enemy_wave_resolved(_result: Dictionary) -> void:
	for challenge in _active_challenges:
		challenge["progress"] = min(challenge.get("target", 0), challenge.get("progress", 0) + 1)
	_emit_state()


func _on_rewards_claimed(reward_ids: Array[StringName]) -> void:
	var remaining: Array[Dictionary] = []
	for challenge in _active_challenges:
		if challenge.get("reward") in reward_ids:
			continue
		remaining.append(challenge)
	_active_challenges = remaining
	_emit_state()


func _emit_state() -> void:
	GameBus.challenge_progress_updated.emit({"challenges": _active_challenges.duplicate(true)})
