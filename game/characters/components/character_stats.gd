extends Resource
class_name CharacterStats
## Base attributes are authored separately from temporary combat modifiers.

@export var max_health: float = 100.0
@export var max_stamina: float = 100.0
@export var strength: float = 10.0
@export var agility: float = 10.0
@export var intelligence: float = 10.0

func is_valid_stats() -> bool:
	return max_health > 0.0 and max_stamina >= 0.0 and strength >= 0.0 and agility >= 0.0 and intelligence >= 0.0
