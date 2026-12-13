extends RefCounted
class_name CharacterPairValidator
## Small content check for the approved two-character foundation.
## Reports issues without changing character resources or silently correcting them.

const LUNA_PROFILE_PATH := "res://game/characters/presets/luna/luna_visual_profile.tres"
const KAI_PROFILE_PATH := "res://game/characters/presets/kai/kai_visual_profile.tres"


static func validate_pair() -> PackedStringArray:
	var issues := PackedStringArray()
	var luna := load(LUNA_PROFILE_PATH) as CharacterVisualProfile
	var kai := load(KAI_PROFILE_PATH) as CharacterVisualProfile
	if luna == null:
		issues.append("Luna visual profile could not be loaded.")
	if kai == null:
		issues.append("Kai visual profile could not be loaded.")
	if luna == null or kai == null:
		return issues

	if luna.appearance == null or luna.appearance.body == null:
		issues.append("Luna body profile or appearance is missing.")
	if kai.appearance == null or kai.appearance.body == null:
		issues.append("Kai body profile or appearance is missing.")
	if luna.appearance == null or kai.appearance == null:
		return issues

	if luna.appearance.body != null and kai.appearance.body != null:
		if kai.appearance.body.height_m <= luna.appearance.body.height_m:
			issues.append("Kai must be taller than Luna; increase Kai's height_m above Luna's.")
	if luna.adult_age < 18 or kai.adult_age < 18:
		issues.append("Both character profiles must remain adult profiles.")
	if luna.appearance.skin_detail != null and luna.appearance.skin_detail.freckles_enabled:
		issues.append("Luna's approved appearance is freckle-free.")
	return issues
