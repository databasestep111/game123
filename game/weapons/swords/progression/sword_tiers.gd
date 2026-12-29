extends RefCounted
class_name SwordTiers
## Canonical tier order. Awakening and forms are separate progression axes.

enum Tier {
	COMMON,
	UNCOMMON,
	RARE,
	EPIC,
	LEGENDARY,
	MYTHICAL,
	S_TIER,
	S_PLUS_TIER,
	DIVINE,
	CELESTIAL,
	WORLDBREAKER,
	MASAMUSE
}

const TIER_NAMES: PackedStringArray = [
	"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical",
	"S-tier", "S+-tier", "Divine", "Celestial", "Worldbreaker", "Masamuse"
]

static func get_tier_name(tier: int) -> String:
	if tier < 0 or tier >= TIER_NAMES.size():
		return "Unknown"
	return TIER_NAMES[tier]
