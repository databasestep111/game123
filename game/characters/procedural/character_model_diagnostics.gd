extends RefCounted
class_name CharacterModelDiagnostics
## Read-only checks for the generated character hierarchy.
## Returns actionable warnings; it never mutates the profile or generated meshes.

static func inspect(builder: CharacterModelBuilder) -> PackedStringArray:
	var issues := PackedStringArray()
	if builder == null:
		issues.append("Character model builder reference is null.")
		return issues
	if builder.profile == null:
		issues.append("No visual profile is assigned.")
		return issues
	if builder.generated_root == null or not is_instance_valid(builder.generated_root):
		issues.append("GeneratedCharacterGeometry has not been built.")
		return issues

	var root := builder.generated_root
	var required_branches := [
		"Body_Geometry",
		"Face_Geometry",
		"Hair_Geometry",
		"Outfit_Geometry",
		"Attachment_Points"
	]
	for branch_name in required_branches:
		if root.get_node_or_null(branch_name) == null:
			issues.append("Required model branch is missing: " + branch_name)

	var mesh_count := builder.get_generated_mesh_count()
	if mesh_count < 35:
		issues.append("Generated mesh count is unexpectedly low: %d." % mesh_count)
	if _count_group(root,"character_skin") == 0:
		issues.append("No body geometry is tagged character_skin.")
	if _count_group(root,"character_hair") == 0:
		issues.append("No hair geometry is tagged character_hair.")
	if _count_group(root,"character_clothing_upper") == 0:
		issues.append("No upper clothing geometry is tagged character_clothing_upper.")
	if _count_group(root,"character_clothing_lower") == 0:
		issues.append("No lower clothing geometry is tagged character_clothing_lower.")
	if _count_group(root,"character_footwear") == 0:
		issues.append("No footwear geometry is tagged character_footwear.")

	var height := builder.get_character_height_m()
	if height < 1.2 or height > 2.2:
		issues.append("Character height is outside the expected adult profile range.")
	return issues


static func inspect_pair(luna: CharacterModelBuilder,kai: CharacterModelBuilder) -> PackedStringArray:
	var issues := PackedStringArray()
	issues.append_array(inspect(luna))
	issues.append_array(inspect(kai))
	if luna == null or kai == null:
		return issues
	if kai.get_character_height_m() <= luna.get_character_height_m():
		issues.append("Kai's model profile must be taller than Luna's.")
	return issues


static func _count_group(root: Node,group_name: String) -> int:
	var count := 0
	var meshes := root.find_children("*","MeshInstance3D",true,false)
	for item in meshes:
		if item.is_in_group(group_name):
			count += 1
	return count
