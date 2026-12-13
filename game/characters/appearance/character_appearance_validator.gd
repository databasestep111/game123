extends RefCounted
class_name CharacterAppearanceValidator
## Reports incomplete appearance data without changing the resource.

static func validate(profile: CharacterVisualProfile) -> PackedStringArray:
	var issues := PackedStringArray()
	if profile == null:
		issues.append("Visual profile is null.")
		return issues

	if profile.content_id.strip_edges().is_empty():
		issues.append("Visual profile needs a stable content_id.")
	if profile.display_name.strip_edges().is_empty():
		issues.append("Visual profile needs a display_name.")
	if profile.adult_age < 18:
		issues.append("Character profiles in this project must describe adult characters.")
	if profile.appearance == null:
		issues.append("Appearance resource is missing.")
		return issues

	var appearance := profile.appearance
	if appearance.face == null:
		issues.append("Face profile is missing.")
	else:
		if appearance.face.eyes == null:
			issues.append("Eye feature resource is missing.")
		if appearance.face.nose == null:
			issues.append("Nose feature resource is missing.")
		if appearance.face.lips == null:
			issues.append("Lips feature resource is missing.")
		if appearance.face.brows == null:
			issues.append("Brow feature resource is missing.")
		if appearance.face.ears == null:
			issues.append("Ear feature resource is missing.")
		if appearance.face.jawline == null:
			issues.append("Jawline feature resource is missing.")
	if appearance.hair == null:
		issues.append("Hair profile is missing.")
	if appearance.body == null:
		issues.append("Body profile is missing.")
	if appearance.surfaces == null:
		issues.append("Surface/material profile is missing.")
	if profile.outfit == null:
		issues.append("Outfit profile is missing.")
	if appearance.model_assets == null or not appearance.model_assets.has_renderable_character():
		issues.append("No finished 3D character scene is assigned yet; this is an appearance profile, not a rendered model.")

	return issues
