extends Node
class_name GameBus

## Controller -> Manager intents
signal area_selected(area_id: StringName)
signal return_to_town_requested
signal click_damage_requested(strength: float)
signal active_skill_triggered(skill_id: StringName)
signal loot_action_requested(action: StringName, context: Dictionary)
signal filter_rule_updated(rule: Dictionary)
signal filter_profile_selected(profile_id: StringName)
signal equip_slot_changed(slot_id: StringName, item_id: StringName)
signal stash_transfer_requested(item_id: StringName, destination: StringName)
signal skill_upgrade_requested(skill_id: StringName)
signal ascend_requested
signal challenge_rewards_claimed(reward_ids: Array[StringName])
signal settings_update_requested(category: StringName, payload: Dictionary)

## Manager -> UI updates
signal combat_state_updated(snapshot: Dictionary)
signal enemy_wave_resolved(result: Dictionary)
signal loot_drop_generated(drop_info: Dictionary)
signal loot_tray_updated(snapshot: Dictionary)
signal inventory_changed(snapshot: Dictionary)
signal equipment_stats_updated(stats: Dictionary)
signal progression_state_updated(snapshot: Dictionary)
signal skill_cooldown_updated(skill_id: StringName, cooldown_remaining: float)
signal filter_state_changed(snapshot: Dictionary)
signal area_options_updated(options: Array[Dictionary])
signal automation_tick_processed(snapshot: Dictionary)
signal challenge_progress_updated(snapshot: Dictionary)
signal settings_state_applied(settings: Dictionary)
signal hero_metrics_updated(metrics: Dictionary)
signal audio_fx_requested(effect_id: StringName, context: Dictionary)

## Automation and timing
signal combat_tick(delta: float)
signal loot_tick(delta: float)
signal offline_progress_restored(payload: Dictionary)

func _ready() -> void:
	if Game.PARAMS["debug_logs"]:
		print("_AUTOLOAD _READY: " + self.get_name())


func emit_combat_update(snapshot: Dictionary) -> void:
	combat_state_updated.emit(snapshot)


func emit_inventory(snapshot: Dictionary) -> void:
	inventory_changed.emit(snapshot)


func emit_progression(snapshot: Dictionary) -> void:
	progression_state_updated.emit(snapshot)

