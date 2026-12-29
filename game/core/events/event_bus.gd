extends Node
## Process-wide notification hub. Prefer direct calls for known dependencies.

signal player_level_changed(new_level: int)
signal inventory_changed(owner_id: String)
signal quest_state_changed(quest_id: String, new_state: int)
signal world_region_loaded(region_id: String)
signal world_region_unloaded(region_id: String)
signal game_paused_changed(is_paused: bool)
