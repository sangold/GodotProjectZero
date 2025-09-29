extends Control
class_name ChallengeBoard

var _challenges: Array[Dictionary] = []


func _ready() -> void:
	GameBus.challenge_progress_updated.connect(_on_challenge_progress_updated)


func _on_challenge_progress_updated(snapshot: Dictionary) -> void:
	_challenges = snapshot.get("challenges", [])


func claim_rewards() -> void:
	var reward_ids: Array[StringName] = []
	for challenge in _challenges:
		if challenge.get("progress", 0) >= challenge.get("target", 0):
			reward_ids.append(challenge.get("reward", ""))
	if reward_ids.is_empty():
		return
	GameBus.challenge_rewards_claimed.emit(reward_ids)
