extends Node
class_name GameResources

const HERO_DATA_PATH: String = "idle_diablo/game_data/heroes"
const SKILL_DATA_PATH: String = "idle_diablo/game_data/skills"
const AREA_DATA_PATH: String = "idle_diablo/game_data/areas"
const LOOT_TABLE_DATA_PATH: String = "idle_diablo/game_data/loot_tables"
const FILTER_PROFILE_DATA_PATH: String = "idle_diablo/game_data/filter_presets"

var heroes: Dictionary = {}
var skills: Dictionary = {}
var areas: Dictionary = {}
var loot_tables: Dictionary = {}
var filter_profiles: Dictionary = {}


func _ready() -> void:
	reload_all()
	if Game.PARAMS["debug_logs"]:
		print("_AUTOLOAD _READY: " + self.get_name())


func reload_all() -> void:
	heroes = FileSystemUtils.get_resources(HERO_DATA_PATH, false)
	skills = FileSystemUtils.get_resources(SKILL_DATA_PATH, false)
	areas = FileSystemUtils.get_resources(AREA_DATA_PATH, false)
	loot_tables = FileSystemUtils.get_resources(LOOT_TABLE_DATA_PATH, false)
	filter_profiles = FileSystemUtils.get_resources(FILTER_PROFILE_DATA_PATH, false)


func get_hero(hero_id: StringName) -> HeroDefinition:
	return heroes.get(String(hero_id), null)


func get_skill(skill_id: StringName) -> SkillDefinition:
	return skills.get(String(skill_id), null)


func get_area(area_id: StringName) -> AreaDefinition:
	return areas.get(String(area_id), null)


func get_loot_table(table_id: StringName) -> LootTable:
	return loot_tables.get(String(table_id), null)


func get_filter_profile(profile_id: StringName) -> FilterProfile:
	return filter_profiles.get(String(profile_id), null)


func list_area_ids() -> PackedStringArray:
	return PackedStringArray(areas.keys())


func list_skill_ids() -> PackedStringArray:
	return PackedStringArray(skills.keys())

