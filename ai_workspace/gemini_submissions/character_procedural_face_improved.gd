extends RefCounted
class_name CharacterProceduralFaceImproved

## Procedural 3D facial construction system for Godot 4 using SurfaceTool & ArrayMesh.
##
## Coordinate convention:
##   X = left/right (-X is character's right, +X is character's left)
##   Y = vertical (up)
##   Negative Z = front of face (forward)
##
## Notes on realism & architecture:
##   - Builds smooth lofted tubes and multi-segment ellipsoids via SurfaceTool/ArrayMesh
##     with generated normals and UVs, avoiding heavy per-segment MeshInstance3D spam.
##   - Tuned for Luna's proportions while preserving compatibility with generic
##     masculine/feminine parameters and existing CharacterProceduralGeometry helpers.
##   - True photorealism in a shipped 3D RPG still benefits from sculpted base meshes,
##     authored normal/roughness/SSS textures, custom eye shaders, and hair cards/groom.

const FEATURE_GROUP := "character_face_detail"
const SKIN_GROUP := "character_skin"
const EYE_GROUP := "character_face_eyes"
const BROW_GROUP := "character_face_brows"
const MOUTH_GROUP := "character_face_mouth"
const EAR_GROUP := "character_face_ears"
const NOSE_GROUP := "character_face_nose"

const EYE_SIDES := [-1.0, 1.0]
const DEFAULT_TUBE_RADIAL_SEGMENTS := 10
const DEFAULT_ELLIPSOID_RINGS := 10
const DEFAULT_ELLIPSOID_SECTORS := 14


class LunaProfile:
	var height_m: float = 1.65
	var head_pitch_deg: float = 0.0
	var head_yaw_deg: float = 0.0
	var head_roll_deg: float = 0.0

	# Warm olive palette; build_from_visual_profile overrides these from Luna's preset.
	var skin_color: Color = Color(0.60, 0.43, 0.33)
	var soft_skin_color: Color = Color(0.63, 0.47, 0.36)
	var cheek_blush_color: Color = Color(0.62, 0.42, 0.34)
	var forehead_highlight_color: Color = Color(0.65, 0.48, 0.37)
	var shadow_color: Color = Color(0.48, 0.34, 0.27)
	var deep_crease_color: Color = Color(0.39, 0.27, 0.22)

	# Eye palette
	var sclera_color: Color = Color(0.96, 0.95, 0.93)
	var iris_color: Color = Color(0.37, 0.43, 0.22)
	var iris_inner_ring_color: Color = Color(0.53, 0.35, 0.14)
	var iris_limbal_ring_color: Color = Color(0.18, 0.23, 0.11)
	var pupil_color: Color = Color(0.010, 0.008, 0.007)
	var catchlight_color: Color = Color(1.0, 0.99, 0.97)
	var brow_color: Color = Color(0.21, 0.12, 0.07)
	var lash_color: Color = Color(0.09, 0.05, 0.03)

	# Lip palette
	var lip_color: Color = Color(0.77, 0.45, 0.41)
	var lip_highlight_color: Color = Color(0.86, 0.56, 0.52)
	var lip_border_color: Color = Color(0.66, 0.36, 0.34)
	var lip_shadow_color: Color = Color(0.50, 0.26, 0.24)

	# Proportional shaping parameters for Luna
	var cranium_width_scale: float = 0.94
	var cranium_depth_scale: float = 0.95
	var jaw_width_scale: float = 0.88
	var jaw_taper: float = 0.85
	var chin_softness: float = 1.08
	var chin_projection: float = 0.94
	var cheek_prominence: float = 0.95
	var brow_arch_height: float = 1.04
	var brow_thickness_scale: float = 0.82
	var eye_width_scale: float = 1.03
	var eye_height_scale: float = 1.04
	var eye_outer_lift: float = 1.0
	var nose_bridge_slenderness: float = 0.86
	var nose_tip_refinement: float = 0.88
	var nose_tip_tilt: float = 0.0015
	var lip_fullness: float = 1.06
	var lip_width_scale: float = 0.95

	# Mesh resolution & batching controls
	var merge_into_batched_meshes: bool = true
	var use_external_geometry_helper: bool = false
	var tube_radial_segments: int = DEFAULT_TUBE_RADIAL_SEGMENTS
	var ellipsoid_rings: int = DEFAULT_ELLIPSOID_RINGS
	var ellipsoid_sectors: int = DEFAULT_ELLIPSOID_SECTORS


class _SurfaceBatch:
	var st: SurfaceTool
	var material: Material
	var group_name: String
	var node_name: String

	func _init(p_name: String, p_material: Material, p_group: String) -> void:
		node_name = p_name
		material = p_material
		group_name = p_group
		st = SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)


static func build_luna(
	parent: Node3D,
	height_m: float = 1.65,
	profile: LunaProfile = null,
	clear_existing: bool = true
) -> Node3D:
	var p := profile if profile != null else LunaProfile.new()
	p.height_m = height_m
	var skin_mat := _create_skin_material(p.skin_color, 0.62, 0.14)
	return build(
		parent,
		p.height_m,
		false,
		skin_mat,
		p.iris_color,
		p.lip_color,
		p.brow_color,
		clear_existing,
		p
	)



## Builds a face directly from the project's existing character visual profile.
## This keeps the face palette and proportions tied to the approved character data.
static func build_from_visual_profile(
	parent: Node3D,
	visual_profile: CharacterVisualProfile,
	height_m: float,
	clear_existing: bool = true
) -> Node3D:
	if parent == null:
		push_warning("CharacterProceduralFaceImproved: parent Node3D is null.")
		return null
	if visual_profile == null or visual_profile.appearance == null:
		push_warning("CharacterProceduralFaceImproved: visual profile or appearance is missing.")
		return null

	var surfaces: CharacterSurfaceProfile = visual_profile.appearance.surfaces
	var is_luna := visual_profile.content_id == "character.luna"
	var is_kai := visual_profile.content_id == "character.kai"
	var masculine := is_kai

	var skin_color := Color(0.60, 0.43, 0.33, 1.0) if is_luna else Color(0.52, 0.36, 0.27, 1.0)
	var eye_color := Color(0.37, 0.43, 0.22, 1.0) if is_luna else Color(0.22, 0.13, 0.075, 1.0)
	var lip_color := Color(0.56, 0.30, 0.31, 1.0) if is_luna else Color(0.40, 0.23, 0.19, 1.0)
	var skin_roughness := 0.84 if is_luna else 0.83

	if surfaces != null:
		skin_color = surfaces.skin_albedo
		eye_color = surfaces.eye_color
		lip_color = surfaces.lip_color
		skin_roughness = surfaces.skin_roughness

	var brow_color := Color(0.16, 0.10, 0.065, 1.0)
	if visual_profile.appearance.hair != null:
		brow_color = visual_profile.appearance.hair.base_color.darkened(0.12)

	var skin_material := CharacterProceduralGeometry.make_material(skin_color, skin_roughness)

	if is_luna:
		var luna := LunaProfile.new()
		luna.height_m = height_m
		# Read facial design values from Luna's authored reference profile instead
		# of silently substituting generic face defaults.
		var face_profile: CharacterFaceProfile = visual_profile.appearance.face
		if face_profile != null:
			if face_profile.eyes != null:
				luna.eye_width_scale = clampf(face_profile.eyes.width_to_height_ratio / 2.25, 0.92, 1.12)
				luna.eye_outer_lift = clampf(face_profile.eyes.outer_corner_tilt_degrees / 2.5, 0.75, 1.25)
			if face_profile.nose != null:
				luna.nose_bridge_slenderness = clampf(face_profile.nose.bridge_width_ratio, 0.82, 1.08)
				luna.nose_tip_refinement = clampf(face_profile.nose.alar_width_ratio, 0.84, 1.08)
			if face_profile.lips != null:
				luna.lip_fullness = clampf(
					(face_profile.lips.upper_lip_fullness + face_profile.lips.lower_lip_fullness) * 0.5 + 0.50,
					0.90,
					1.12
				)
		luna.skin_color = skin_color
		luna.soft_skin_color = skin_color.lightened(0.035)
		luna.cheek_blush_color = skin_color.lerp(Color(0.76, 0.34, 0.30, 1.0), 0.10)
		luna.forehead_highlight_color = skin_color.lightened(0.055)
		luna.shadow_color = skin_color.darkened(0.20)
		luna.deep_crease_color = skin_color.darkened(0.34)
		luna.iris_color = eye_color
		luna.iris_limbal_ring_color = eye_color.darkened(0.30)
		luna.iris_inner_ring_color = eye_color.lerp(Color(0.62, 0.38, 0.14, 1.0), 0.42)
		luna.brow_color = brow_color
		luna.lash_color = brow_color.darkened(0.22)
		luna.lip_color = lip_color
		return build(
			parent, height_m, false, skin_material, eye_color, lip_color,
			brow_color, clear_existing, luna
		)

	return build(
		parent, height_m, masculine, skin_material, eye_color, lip_color,
		brow_color, clear_existing, null
	)


static func build(
	parent: Node3D,
	height_m: float,
	masculine: bool,
	skin: Material,
	eye_color: Color,
	lip_color: Color,
	brow_color: Color,
	clear_existing: bool = true,
	luna_profile: LunaProfile = null
) -> Node3D:
	if parent == null:
		push_warning("CharacterProceduralFace.build: parent Node3D is null.")
		return null

	if clear_existing:
		_clear_previous_face_nodes(parent)

	var h := maxf(height_m, 1.2)
	var center_y := h * 0.905
	var is_luna := (not masculine) and (luna_profile != null)
	var lp := luna_profile if luna_profile != null else LunaProfile.new()

	var face_root := Node3D.new()
	face_root.name = "ProceduralFaceRig"
	face_root.position = Vector3(0.0, center_y, 0.0)
	face_root.rotation_degrees = Vector3(lp.head_pitch_deg, lp.head_yaw_deg, lp.head_roll_deg)
	face_root.add_to_group(FEATURE_GROUP)
	parent.add_child(face_root)

	# Local coordinates inside face_root use y_local relative to center_y
	var cy := 0.0

	var skin_material := skin if skin != null else _create_skin_material(
		Color(0.84, 0.65, 0.54) if not masculine else Color(0.74, 0.55, 0.45),
		0.64,
		0.12
	)
	var base_skin_color := skin_material.albedo_color if skin_material is StandardMaterial3D else Color(0.60, 0.43, 0.33)
	var soft_skin := _create_skin_material(
		lp.soft_skin_color if is_luna else base_skin_color.lightened(0.035),
		0.67,
		0.14
	)
	var highlight_skin := _create_skin_material(
		lp.forehead_highlight_color if is_luna else base_skin_color.lightened(0.055),
		0.58,
		0.14
	)
	var cheek_tint := _create_skin_material(
		lp.cheek_blush_color if is_luna else base_skin_color.lerp(Color(0.76, 0.34, 0.30), 0.10),
		0.69,
		0.12
	)
	var dark_skin := _create_skin_material(
		base_skin_color.darkened(0.30),
		0.86,
		0.05
	)
	var shadow_material := _create_skin_material(
		lp.shadow_color if is_luna else base_skin_color.darkened(0.20),
		0.80,
		0.05
	)
	var crease_material := _create_skin_material(
		lp.deep_crease_color if is_luna else base_skin_color.darkened(0.34),
		0.84,
		0.04
	)

	var sclera := _create_eye_material(
		lp.sclera_color if is_luna else Color(0.94, 0.92, 0.87),
		0.18,
		0.35
	)
	var iris_outer := _create_eye_material(
		lp.iris_limbal_ring_color if is_luna else eye_color.darkened(0.34),
		0.22,
		0.25
	)
	var iris_mid := _create_eye_material(
		eye_color,
		0.16,
		0.30
	)
	var iris_inner := _create_eye_material(
		lp.iris_inner_ring_color if is_luna else eye_color.lightened(0.14),
		0.15,
		0.28
	)
	var pupil := _create_eye_material(
		lp.pupil_color,
		0.10,
		0.20
	)
	var catchlight := _create_emissive_eye_material(
		lp.catchlight_color,
		0.05,
		0.85
	)
	var lash_mat := _create_hair_material(
		lp.lash_color if is_luna else brow_color.darkened(0.35),
		0.72
	)

	var brows := _create_hair_material(brow_color, 0.76)
	var lips := _create_lip_material(lip_color, 0.34, 0.28)
	var lip_highlight := _create_lip_material(
		lp.lip_highlight_color if is_luna else lip_color.lightened(0.15),
		0.26,
		0.38
	)
	var lip_border := _create_lip_material(
		lp.lip_border_color if is_luna else lip_color.darkened(0.14),
		0.42,
		0.22
	)
	var lip_shadow := _create_lip_material(
		lp.lip_shadow_color if is_luna else lip_color.darkened(0.28),
		0.56,
		0.14
	)

	var batches := {
		"skin": _SurfaceBatch.new("Face_Skin_Mesh", skin_material, SKIN_GROUP),
		"soft_skin": _SurfaceBatch.new("Face_SoftSkin_Mesh", soft_skin, SKIN_GROUP),
		"highlight_skin": _SurfaceBatch.new("Face_HighlightSkin_Mesh", highlight_skin, SKIN_GROUP),
		"cheek_tint": _SurfaceBatch.new("Face_CheekTint_Mesh", cheek_tint, SKIN_GROUP),
		"shadow": _SurfaceBatch.new("Face_Shadow_Mesh", shadow_material, FEATURE_GROUP),
		"crease": _SurfaceBatch.new("Face_Crease_Mesh", crease_material, FEATURE_GROUP),
		"sclera": _SurfaceBatch.new("Face_Sclera_Mesh", sclera, EYE_GROUP),
		"iris_outer": _SurfaceBatch.new("Face_IrisOuter_Mesh", iris_outer, EYE_GROUP),
		"iris_mid": _SurfaceBatch.new("Face_IrisMid_Mesh", iris_mid, EYE_GROUP),
		"iris_inner": _SurfaceBatch.new("Face_IrisInner_Mesh", iris_inner, EYE_GROUP),
		"pupil": _SurfaceBatch.new("Face_Pupil_Mesh", pupil, EYE_GROUP),
		"catchlight": _SurfaceBatch.new("Face_Catchlight_Mesh", catchlight, EYE_GROUP),
		"lash": _SurfaceBatch.new("Face_Lash_Mesh", lash_mat, EYE_GROUP),
		"brows": _SurfaceBatch.new("Face_Brows_Mesh", brows, BROW_GROUP),
		"lips": _SurfaceBatch.new("Face_Lips_Mesh", lips, MOUTH_GROUP),
		"lip_highlight": _SurfaceBatch.new("Face_LipHighlight_Mesh", lip_highlight, MOUTH_GROUP),
		"lip_border": _SurfaceBatch.new("Face_LipBorder_Mesh", lip_border, MOUTH_GROUP),
		"lip_shadow": _SurfaceBatch.new("Face_LipShadow_Mesh", lip_shadow, MOUTH_GROUP),
		"stubble": _SurfaceBatch.new("Face_Stubble_Mesh", dark_skin, FEATURE_GROUP),
	}

	_build_cranium(face_root, batches, cy, h, masculine, is_luna, lp)
	_build_forehead(face_root, batches, cy, h, masculine, is_luna, lp)
	_build_temples(face_root, batches, cy, h, masculine, is_luna, lp)
	_build_jaw_and_chin(face_root, batches, cy, h, masculine, is_luna, lp)
	_build_cheeks(face_root, batches, cy, h, masculine, is_luna, lp)
	_build_ears(face_root, batches, cy, h, masculine, is_luna, lp)
	_build_eyes(face_root, batches, cy, h, masculine, is_luna, lp)
	_build_eyebrows(face_root, batches, cy, h, masculine, is_luna, lp)
	_build_nose(face_root, batches, cy, h, masculine, is_luna, lp)
	_build_mouth(face_root, batches, cy, h, masculine, is_luna, lp)
	_build_expression_planes(face_root, batches, cy, h, masculine, is_luna, lp)

	if masculine:
		_build_stubble(face_root, batches, cy, h, lp)

	if lp.merge_into_batched_meshes:
		_commit_batches(face_root, batches)

	return face_root


static func _clear_previous_face_nodes(parent: Node3D) -> void:
	for child in parent.get_children():
		if child.name == "ProceduralFaceRig" or child.is_in_group(FEATURE_GROUP) or child.is_in_group(SKIN_GROUP):
			child.queue_free()


# ------------------------------------------------------------
# MATERIAL BUILDERS
# ------------------------------------------------------------

static func _create_skin_material(
	color: Color,
	roughness: float = 0.65,
	sss_strength: float = 0.12
) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = clampf(roughness, 0.05, 1.0)
	mat.specular_mode = BaseMaterial3D.SPECULAR_SCHLICK_GGX
	mat.rim_enabled = true
	mat.rim = 0.18
	mat.rim_tint = 0.55
	# Compatibility and Mobile renderers do not support standard-material SSS.
	# Keep the parameter for call compatibility, but do not enable an unsupported feature.
	return mat


static func _create_lip_material(
	color: Color,
	roughness: float = 0.34,
	clearcoat: float = 0.28
) -> StandardMaterial3D:
	var mat := _create_skin_material(color, roughness, 0.16)
	mat.clearcoat_enabled = true
	mat.clearcoat = clampf(clearcoat, 0.0, 1.0)
	mat.clearcoat_roughness = clampf(roughness * 0.72, 0.05, 0.85)
	return mat


static func _create_eye_material(
	color: Color,
	roughness: float = 0.16,
	clearcoat: float = 0.35
) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = clampf(roughness, 0.02, 0.9)
	mat.metallic = 0.0
	mat.clearcoat_enabled = true
	mat.clearcoat = clampf(clearcoat, 0.0, 1.0)
	mat.clearcoat_roughness = 0.08
	return mat


static func _create_emissive_eye_material(
	color: Color,
	roughness: float = 0.05,
	emission_energy: float = 0.85
) -> StandardMaterial3D:
	var mat := _create_eye_material(color, roughness, 0.5)
	mat.emission_enabled = true
	mat.emission = color
	mat.emission_energy_multiplier = emission_energy
	return mat


static func _create_hair_material(
	color: Color,
	roughness: float = 0.75
) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = clampf(roughness, 0.1, 1.0)
	mat.rim_enabled = true
	mat.rim = 0.22
	mat.rim_tint = 0.4
	return mat


# ------------------------------------------------------------
# CURVE & SURFACE TOOL GEOMETRY HELPERS
# ------------------------------------------------------------

static func _quadratic_bezier(p0: Vector3, p1: Vector3, p2: Vector3, t: float) -> Vector3:
	var u := 1.0 - t
	return u * u * p0 + 2.0 * u * t * p1 + t * t * p2


static func _cubic_bezier(p0: Vector3, p1: Vector3, p2: Vector3, p3: Vector3, t: float) -> Vector3:
	var u := 1.0 - t
	var u2 := u * u
	var t2 := t * t
	return (u2 * u) * p0 + (3.0 * u2 * t) * p1 + (3.0 * u * t2) * p2 + (t2 * t) * p3


static func _sample_quadratic_points(p0: Vector3, p1: Vector3, p2: Vector3, steps: int) -> PackedVector3Array:
	var count := maxi(steps, 2)
	var pts := PackedVector3Array()
	pts.resize(count)
	for i in range(count):
		var t := float(i) / float(count - 1)
		pts[i] = _quadratic_bezier(p0, p1, p2, t)
	return pts


static func _sample_cubic_points(p0: Vector3, p1: Vector3, p2: Vector3, p3: Vector3, steps: int) -> PackedVector3Array:
	var count := maxi(steps, 3)
	var pts := PackedVector3Array()
	pts.resize(count)
	for i in range(count):
		var t := float(i) / float(count - 1)
		pts[i] = _cubic_bezier(p0, p1, p2, p3, t)
	return pts


static func _add_ellipsoid_geom(
	parent: Node3D,
	batches: Dictionary,
	batch_key: String,
	node_name: String,
	center: Vector3,
	radii: Vector3,
	lp: LunaProfile,
	rotation_deg: Vector3 = Vector3.ZERO
) -> void:
	var batch: _SurfaceBatch = batches[batch_key]
	if lp.merge_into_batched_meshes:
		_append_ellipsoid_to_surfacetool(
			batch.st,
			center,
			radii,
			rotation_deg,
			lp.ellipsoid_rings,
			lp.ellipsoid_sectors
		)
		return

	if lp.use_external_geometry_helper:
		var helper_inst: MeshInstance3D = CharacterProceduralGeometry.add_ellipsoid(
			parent,
			node_name,
			center,
			radii,
			batch.material,
			batch.group_name
		)
		if helper_inst != null:
			helper_inst.rotation_degrees = rotation_deg
			helper_inst.add_to_group(FEATURE_GROUP)
		return

	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	_append_ellipsoid_to_surfacetool(
		st,
		center,
		radii,
		rotation_deg,
		lp.ellipsoid_rings,
		lp.ellipsoid_sectors
	)
	st.generate_normals()
	st.generate_tangents()
	var inst := MeshInstance3D.new()
	inst.name = node_name
	inst.mesh = st.commit()
	inst.material_override = batch.material
	inst.add_to_group(batch.group_name)
	inst.add_to_group(FEATURE_GROUP)
	parent.add_child(inst)


static func _add_lofted_tube_geom(
	parent: Node3D,
	batches: Dictionary,
	batch_key: String,
	node_name: String,
	points: PackedVector3Array,
	radii_along_curve: PackedFloat32Array,
	lp: LunaProfile,
	cross_section_aspect_y: float = 1.0
) -> void:
	if points.size() < 2:
		return

	var batch: _SurfaceBatch = batches[batch_key]
	if lp.merge_into_batched_meshes:
		_append_tube_to_surfacetool(
			batch.st,
			points,
			radii_along_curve,
			lp.tube_radial_segments,
			cross_section_aspect_y
		)
		return

	if lp.use_external_geometry_helper and points.size() == 2:
		var r := radii_along_curve[0] if radii_along_curve.size() > 0 else 0.003
		var helper_inst: MeshInstance3D = CharacterProceduralGeometry.add_segment(
			parent,
			node_name,
			points[0],
			points[1],
			r,
			batch.material,
			batch.group_name
		)
		if helper_inst != null:
			helper_inst.add_to_group(FEATURE_GROUP)
		return

	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	_append_tube_to_surfacetool(
		st,
		points,
		radii_along_curve,
		lp.tube_radial_segments,
		cross_section_aspect_y
	)
	st.generate_normals()
	st.generate_tangents()
	var inst := MeshInstance3D.new()
	inst.name = node_name
	inst.mesh = st.commit()
	inst.material_override = batch.material
	inst.add_to_group(batch.group_name)
	inst.add_to_group(FEATURE_GROUP)
	parent.add_child(inst)


static func _append_ellipsoid_to_surfacetool(
	st: SurfaceTool,
	center: Vector3,
	radii: Vector3,
	rotation_deg: Vector3,
	rings: int,
	sectors: int
) -> void:
	var r_count := maxi(rings, 4)
	var s_count := maxi(sectors, 6)
	var basis := Basis.from_euler(Vector3(
		deg_to_rad(rotation_deg.x),
		deg_to_rad(rotation_deg.y),
		deg_to_rad(rotation_deg.z)
	))

	var grid: Array = []
	for i in range(r_count + 1):
		var v := float(i) / float(r_count)
		var phi := v * PI
		var sin_phi := sin(phi)
		var cos_phi := cos(phi)
		var row: PackedVector3Array = PackedVector3Array()
		row.resize(s_count + 1)

		for j in range(s_count + 1):
			var u := float(j) / float(s_count)
			var theta := u * TAU
			var local_pt := Vector3(
				sin_phi * cos(theta) * radii.x,
				cos_phi * radii.y,
				sin_phi * sin(theta) * radii.z
			)
			row[j] = center + (basis * local_pt)
		grid.append(row)

	for i in range(r_count):
		var v0 := float(i) / float(r_count)
		var v1 := float(i + 1) / float(r_count)
		for j in range(s_count):
			var u0 := float(j) / float(s_count)
			var u1 := float(j + 1) / float(s_count)

			var p00: Vector3 = grid[i][j]
			var p10: Vector3 = grid[i + 1][j]
			var p11: Vector3 = grid[i + 1][j + 1]
			var p01: Vector3 = grid[i][j + 1]

			var n00 := (p00 - center).normalized()
			var n10 := (p10 - center).normalized()
			var n11 := (p11 - center).normalized()
			var n01 := (p01 - center).normalized()

			# Counter-clockwise outward winding
			st.set_normal(n00)
			st.set_uv(Vector2(u0, v0))
			st.add_vertex(p00)

			st.set_normal(n01)
			st.set_uv(Vector2(u1, v0))
			st.add_vertex(p01)

			st.set_normal(n11)
			st.set_uv(Vector2(u1, v1))
			st.add_vertex(p11)

			st.set_normal(n00)
			st.set_uv(Vector2(u0, v0))
			st.add_vertex(p00)

			st.set_normal(n11)
			st.set_uv(Vector2(u1, v1))
			st.add_vertex(p11)

			st.set_normal(n10)
			st.set_uv(Vector2(u0, v1))
			st.add_vertex(p10)


static func _append_tube_to_surfacetool(
	st: SurfaceTool,
	points: PackedVector3Array,
	radii_along_curve: PackedFloat32Array,
	radial_segments: int,
	aspect_y: float = 1.0
) -> void:
	var n_pts := points.size()
	if n_pts < 2:
		return

	var rad_segs := maxi(radial_segments, 5)
	var rings: Array = []
	var ring_normals: Array = []

	var prev_tangent := (points[1] - points[0]).normalized()
	if prev_tangent.length_squared() < 0.00001:
		prev_tangent = Vector3.FORWARD

	var ref_up := Vector3.UP if absf(prev_tangent.dot(Vector3.UP)) < 0.95 else Vector3.RIGHT
	var normal_vec := prev_tangent.cross(ref_up).normalized()
	var binormal_vec := prev_tangent.cross(normal_vec).normalized()

	for i in range(n_pts):
		var tangent: Vector3
		if i == 0:
			tangent = (points[1] - points[0]).normalized()
		elif i == n_pts - 1:
			tangent = (points[n_pts - 1] - points[n_pts - 2]).normalized()
		else:
			tangent = (points[i + 1] - points[i - 1]).normalized()

		if tangent.length_squared() < 0.00001:
			tangent = prev_tangent

		# Parallel transport frame to minimize twisting along 3D curves
		var rot_axis := prev_tangent.cross(tangent)
		if rot_axis.length_squared() > 0.000001:
			rot_axis = rot_axis.normalized()
			var angle := acos(clampf(prev_tangent.dot(tangent), -1.0, 1.0))
			normal_vec = normal_vec.rotated(rot_axis, angle).normalized()
			binormal_vec = tangent.cross(normal_vec).normalized()

		prev_tangent = tangent

		var r := 0.003
		if radii_along_curve.size() == n_pts:
			r = maxf(radii_along_curve[i], 0.0004)
		elif radii_along_curve.size() > 0:
			var t := float(i) / float(n_pts - 1)
			var idx := mini(int(t * float(radii_along_curve.size() - 1)), radii_along_curve.size() - 1)
			r = maxf(radii_along_curve[idx], 0.0004)

		var ring_pts := PackedVector3Array()
		ring_pts.resize(rad_segs + 1)
		var ring_nrms := PackedVector3Array()
		ring_nrms.resize(rad_segs + 1)

		for j in range(rad_segs + 1):
			var u := float(j) / float(rad_segs)
			var ang := u * TAU
			var dir := (normal_vec * cos(ang) + binormal_vec * (sin(ang) * aspect_y)).normalized()
			ring_pts[j] = points[i] + normal_vec * (cos(ang) * r) + binormal_vec * (sin(ang) * r * aspect_y)
			ring_nrms[j] = dir

		rings.append(ring_pts)
		ring_normals.append(ring_nrms)

	for i in range(n_pts - 1):
		var v0 := float(i) / float(n_pts - 1)
		var v1 := float(i + 1) / float(n_pts - 1)
		for j in range(rad_segs):
			var u0 := float(j) / float(rad_segs)
			var u1 := float(j + 1) / float(rad_segs)

			var p00: Vector3 = rings[i][j]
			var p01: Vector3 = rings[i][j + 1]
			var p11: Vector3 = rings[i + 1][j + 1]
			var p10: Vector3 = rings[i + 1][j]

			var n00: Vector3 = ring_normals[i][j]
			var n01: Vector3 = ring_normals[i][j + 1]
			var n11: Vector3 = ring_normals[i + 1][j + 1]
			var n10: Vector3 = ring_normals[i + 1][j]

			st.set_normal(n00)
			st.set_uv(Vector2(u0, v0))
			st.add_vertex(p00)

			st.set_normal(n01)
			st.set_uv(Vector2(u1, v0))
			st.add_vertex(p01)

			st.set_normal(n11)
			st.set_uv(Vector2(u1, v1))
			st.add_vertex(p11)

			st.set_normal(n00)
			st.set_uv(Vector2(u0, v0))
			st.add_vertex(p00)

			st.set_normal(n11)
			st.set_uv(Vector2(u1, v1))
			st.add_vertex(p11)

			st.set_normal(n10)
			st.set_uv(Vector2(u0, v1))
			st.add_vertex(p10)


static func _tapered_radii(
	count: int,
	start_r: float,
	mid_r: float,
	end_r: float
) -> PackedFloat32Array:
	var out := PackedFloat32Array()
	out.resize(count)
	for i in range(count):
		var t := float(i) / float(maxi(count - 1, 1))
		if t < 0.5:
			out[i] = lerpf(start_r, mid_r, t * 2.0)
		else:
			out[i] = lerpf(mid_r, end_r, (t - 0.5) * 2.0)
	return out


static func _commit_batches(face_root: Node3D, batches: Dictionary) -> void:
	for key in batches.keys():
		var batch: _SurfaceBatch = batches[key]
		batch.st.index()
		batch.st.generate_normals()
		batch.st.generate_tangents()
		var committed_mesh := batch.st.commit()
		if committed_mesh != null and committed_mesh.get_surface_count() > 0:
			var mi := MeshInstance3D.new()
			mi.name = batch.node_name
			mi.mesh = committed_mesh
			mi.material_override = batch.material
			mi.add_to_group(batch.group_name)
			mi.add_to_group(FEATURE_GROUP)
			face_root.add_child(mi)


# ------------------------------------------------------------
# CRANIUM & UPPER NECK
# ------------------------------------------------------------

static func _build_cranium(
	parent: Node3D,
	batches: Dictionary,
	cy: float,
	h: float,
	masculine: bool,
	is_luna: bool,
	lp: LunaProfile
) -> void:
	var base_w := 0.153 if masculine else 0.147
	var base_d := 0.137 if masculine else 0.133
	var width := base_w * (lp.cranium_width_scale if is_luna else 1.0)
	var depth := base_d * (lp.cranium_depth_scale if is_luna else 1.0)
	var height_r := h * (0.115 if is_luna else 0.119)

	_add_ellipsoid_geom(
		parent, batches, "skin", "Face_Cranium",
		Vector3(0.0, cy, 0.0),
		Vector3(width, height_r, depth),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "highlight_skin", "Face_Crown_Dome",
		Vector3(0.0, cy + h * 0.047, -0.005),
		Vector3(width * 0.83, h * 0.058, depth * 0.86),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "skin", "Face_Upper_Skull",
		Vector3(0.0, cy + h * 0.032, 0.004),
		Vector3(width * 0.90, h * 0.072, depth * 0.93),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "skin", "Face_Back_Cranium",
		Vector3(0.0, cy + h * 0.010, 0.036),
		Vector3(width * 0.89, h * 0.090, 0.094),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "soft_skin", "Face_Occipital_Curve",
		Vector3(0.0, cy - h * 0.018, 0.044),
		Vector3(width * 0.76, h * 0.062, 0.078),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "soft_skin", "Neck_Column_Upper",
		Vector3(0.0, cy - h * 0.116, 0.009),
		Vector3(width * (0.55 if is_luna else 0.64), h * 0.054, 0.064),
		lp
	)

	for side in EYE_SIDES:
		var scm_pts := _sample_quadratic_points(
			Vector3(side * width * 0.42, cy - h * 0.074, 0.004),
			Vector3(side * width * 0.46, cy - h * 0.105, -0.016),
			Vector3(side * width * 0.40, cy - h * 0.136, -0.028),
			6
		)
		_add_lofted_tube_geom(
			parent, batches, "soft_skin", "Sternocleidomastoid_Contour_%s" % side,
			scm_pts,
			_tapered_radii(6, 0.008, 0.012, 0.014),
			lp,
			0.75
		)


# ------------------------------------------------------------
# FOREHEAD & SUPERCILIARY ARCHES
# ------------------------------------------------------------

static func _build_forehead(
	parent: Node3D,
	batches: Dictionary,
	cy: float,
	h: float,
	masculine: bool,
	is_luna: bool,
	lp: LunaProfile
) -> void:
	var width := (0.124 if masculine else 0.120) * (0.93 if is_luna else 1.0)

	_add_ellipsoid_geom(
		parent, batches, "soft_skin" if is_luna else "skin", "Forehead_Central_Plane",
		Vector3(0.0, cy + h * 0.048, -0.055),
		Vector3(width, h * 0.043, 0.062),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "highlight_skin", "Forehead_Boss_Highlight",
		Vector3(0.0, cy + h * 0.051, -0.064),
		Vector3(width * 0.62, h * 0.022, 0.024),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "soft_skin", "Forehead_Glabella_Bridge",
		Vector3(0.0, cy + h * 0.025, -0.072),
		Vector3(0.021 if is_luna else 0.026, h * 0.020, 0.024),
		lp
	)

	for side in EYE_SIDES:
		_add_ellipsoid_geom(
			parent, batches, "skin", "Forehead_Temporal_Plane_%s" % side,
			Vector3(side * (0.084 if is_luna else 0.093), cy + h * 0.026, -0.032),
			Vector3(0.030 if is_luna else 0.033, h * 0.048, 0.062),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "soft_skin", "Temple_Transition_%s" % side,
			Vector3(side * (0.095 if is_luna else 0.105), cy - h * 0.012, -0.026),
			Vector3(0.023 if is_luna else 0.025, h * 0.048, 0.050),
			lp
		)

		var prominence := 0.0035 if is_luna else (0.011 if masculine else 0.006)
		var arch_pts := _sample_quadratic_points(
			Vector3(side * 0.015, cy + h * 0.026, -0.075),
			Vector3(side * 0.038, cy + h * 0.031, -0.074 - prominence),
			Vector3(side * 0.064, cy + h * 0.024, -0.064),
			7
		)
		_add_lofted_tube_geom(
			parent, batches, "soft_skin", "Superciliary_Arch_%s" % side,
			arch_pts,
			_tapered_radii(7, 0.0045, 0.0075 if not is_luna else 0.0052, 0.0032),
			lp,
			0.70
		)


# ------------------------------------------------------------
# TEMPLES
# ------------------------------------------------------------

static func _build_temples(
	parent: Node3D,
	batches: Dictionary,
	cy: float,
	h: float,
	masculine: bool,
	is_luna: bool,
	lp: LunaProfile
) -> void:
	var x_scale := 0.90 if is_luna else 1.0
	for side in EYE_SIDES:
		_add_ellipsoid_geom(
			parent, batches, "skin", "Temple_Upper_%s" % side,
			Vector3(side * 0.112 * x_scale, cy + h * 0.006, -0.004),
			Vector3(0.024, h * 0.041, 0.048),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "soft_skin", "Temple_Lower_%s" % side,
			Vector3(side * 0.102 * x_scale, cy - h * 0.034, -0.020),
			Vector3(0.024, h * 0.036, 0.046),
			lp
		)


# ------------------------------------------------------------
# JAWLINE & CHIN
# ------------------------------------------------------------

static func _build_jaw_and_chin(
	parent: Node3D,
	batches: Dictionary,
	cy: float,
	h: float,
	masculine: bool,
	is_luna: bool,
	lp: LunaProfile
) -> void:
	var jaw_width := (0.136 if masculine else 0.119) * (lp.jaw_width_scale if is_luna else 1.0)
	var chin_width := (0.061 if masculine else 0.055) * (0.80 * lp.chin_softness if is_luna else 1.0)
	var taper := lp.jaw_taper if is_luna else 1.0
	var chin_proj := lp.chin_projection if is_luna else 1.0

	_add_ellipsoid_geom(
		parent, batches, "skin", "Jaw_Main",
		Vector3(0.0, cy - h * 0.056, -0.008),
		Vector3(jaw_width, h * 0.056, 0.118),
		lp
	)

	for side in EYE_SIDES:
		var angle_x := side * jaw_width * (0.72 if is_luna else 0.79)
		var angle_y := cy - h * (0.062 if is_luna else 0.065)
		var angle_z := 0.004 if is_luna else 0.007

		_add_ellipsoid_geom(
			parent, batches, "soft_skin" if is_luna else "skin", "Jaw_Angle_%s" % side,
			Vector3(angle_x, angle_y, angle_z),
			Vector3(0.023 if is_luna else 0.031, h * 0.030, 0.038),
			lp
		)

		# Smooth 4-point cubic spline from gonial angle to chin apex
		var jaw_curve := _sample_cubic_points(
			Vector3(angle_x, angle_y, angle_z - 0.012),
			Vector3(side * jaw_width * 0.68 * taper, cy - h * 0.078, -0.034),
			Vector3(side * jaw_width * 0.44 * taper, cy - h * 0.090, -0.062),
			Vector3(side * chin_width * 0.36, cy - h * 0.094, -0.079 * chin_proj),
			9
		)
		_add_lofted_tube_geom(
			parent, batches, "soft_skin" if is_luna else "skin", "Jawline_Spline_%s" % side,
			jaw_curve,
			_tapered_radii(9, 0.009 if is_luna else 0.012, 0.0075 if is_luna else 0.010, 0.0055 if is_luna else 0.008),
			lp,
			0.85
		)

		_add_ellipsoid_geom(
			parent, batches, "shadow", "Submental_Shadow_%s" % side,
			Vector3(side * chin_width * 0.55, cy - h * 0.098, -0.055),
			Vector3(0.018, h * 0.010, 0.026),
			lp
		)

	_add_ellipsoid_geom(
		parent, batches, "soft_skin" if is_luna else "skin", "Chin_Main",
		Vector3(0.0, cy - h * 0.090, -0.044 if is_luna else -0.027),
		Vector3(chin_width, h * 0.025, 0.056 if is_luna else 0.080),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "highlight_skin" if is_luna else "soft_skin", "Chin_Tip_Highlight",
		Vector3(0.0, cy - h * 0.093, -0.080 * chin_proj),
		Vector3(chin_width * 0.48, h * 0.014, 0.016),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "soft_skin", "Chin_Lower_Transition",
		Vector3(0.0, cy - h * 0.102, -0.026),
		Vector3(chin_width * 0.82, h * 0.013, 0.048),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "shadow", "Labiomental_Crease_Pad",
		Vector3(0.0, cy - h * 0.081, -0.082 * chin_proj),
		Vector3(chin_width * 0.65, h * 0.006, 0.010),
		lp
	)


# ------------------------------------------------------------
# CHEEKS & MALAR CONTOURS
# ------------------------------------------------------------

static func _build_cheeks(
	parent: Node3D,
	batches: Dictionary,
	cy: float,
	h: float,
	masculine: bool,
	is_luna: bool,
	lp: LunaProfile
) -> void:
	var cheek_width := (0.046 if masculine else 0.042) * (0.93 * lp.cheek_prominence if is_luna else 1.0)
	var cheek_height := h * (0.024 if is_luna else 0.025)

	for side in EYE_SIDES:
		_add_ellipsoid_geom(
			parent, batches, "soft_skin" if is_luna else "skin", "Cheekbone_Upper_%s" % side,
			Vector3(side * (0.056 if is_luna else 0.062), cy - h * 0.025, -0.058),
			Vector3(cheek_width, cheek_height, 0.034),
			lp,
			Vector3(0.0, side * -12.0, side * 8.0)
		)

		_add_ellipsoid_geom(
			parent, batches, "cheek_tint" if is_luna else "soft_skin", "Cheek_Apple_%s" % side,
			Vector3(side * (0.048 if is_luna else 0.054), cy - h * 0.038, -0.064),
			Vector3(0.030, h * 0.022, 0.026),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "soft_skin" if is_luna else "skin", "Cheek_Midface_%s" % side,
			Vector3(side * (0.050 if is_luna else 0.056), cy - h * 0.045, -0.048),
			Vector3(0.036 if is_luna else 0.040, h * 0.030, 0.040),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "soft_skin", "Cheek_Lower_Transition_%s" % side,
			Vector3(side * (0.045 if is_luna else 0.050), cy - h * 0.065, -0.036),
			Vector3(0.030 if is_luna else 0.034, h * 0.023, 0.034),
			lp
		)


# ------------------------------------------------------------
# EARS
# ------------------------------------------------------------

static func _build_ears(
	parent: Node3D,
	batches: Dictionary,
	cy: float,
	h: float,
	masculine: bool,
	is_luna: bool,
	lp: LunaProfile
) -> void:
	var ear_x := 0.132 if is_luna else 0.142
	var ear_scale := 0.90 if is_luna else 1.0

	for side in EYE_SIDES:
		_add_ellipsoid_geom(
			parent, batches, "soft_skin" if is_luna else "skin", "Ear_Base_%s" % side,
			Vector3(side * ear_x, cy - h * 0.007, 0.001),
			Vector3(0.024 * ear_scale, h * 0.034 * ear_scale, 0.025),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "crease", "Ear_Concha_%s" % side,
			Vector3(side * (ear_x + 0.012), cy - h * 0.006, -0.013),
			Vector3(0.009, h * 0.019 * ear_scale, 0.009),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "skin", "Ear_Antihelix_%s" % side,
			Vector3(side * (ear_x + 0.010), cy - h * 0.004, -0.006),
			Vector3(0.008, h * 0.022 * ear_scale, 0.008),
			lp
		)

		var helix_pts := _sample_cubic_points(
			Vector3(side * (ear_x + 0.002), cy + h * 0.008, -0.015),
			Vector3(side * (ear_x + 0.015), cy + h * 0.021, -0.012),
			Vector3(side * (ear_x + 0.017), cy - h * 0.003, -0.007),
			Vector3(side * (ear_x + 0.012), cy - h * 0.020, -0.006),
			9
		)
		_add_lofted_tube_geom(
			parent, batches, "skin", "Ear_Helix_Rim_%s" % side,
			helix_pts,
			_tapered_radii(9, 0.0032, 0.0044, 0.0030),
			lp,
			1.0
		)

		_add_ellipsoid_geom(
			parent, batches, "skin", "Ear_Tragus_%s" % side,
			Vector3(side * (ear_x + 0.002), cy - h * 0.009, -0.017),
			Vector3(0.0055, h * 0.0085, 0.0065),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "shadow", "Ear_Antitragus_%s" % side,
			Vector3(side * (ear_x + 0.004), cy - h * 0.017, -0.013),
			Vector3(0.005, h * 0.006, 0.006),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "soft_skin", "Ear_Lobule_%s" % side,
			Vector3(side * (ear_x + 0.003), cy - h * 0.026, -0.001),
			Vector3(0.011 * ear_scale, h * 0.011 * ear_scale, 0.014),
			lp
		)


# ------------------------------------------------------------
# EYES, EYELIDS & LASHES
# ------------------------------------------------------------

static func _build_eyes(
	parent: Node3D,
	batches: Dictionary,
	cy: float,
	h: float,
	masculine: bool,
	is_luna: bool,
	lp: LunaProfile
) -> void:
	var eye_width := 0.034 * (lp.eye_width_scale if is_luna else 1.0)
	var eye_height := h * 0.012 * (lp.eye_height_scale if is_luna else 1.0)
	var eye_x_spacing := 0.0355 if is_luna else 0.036

	for side in EYE_SIDES:
		var center := Vector3(
			side * eye_x_spacing,
			cy + h * 0.008,
			-0.071
		)

		_add_ellipsoid_geom(
			parent, batches, "shadow", "Eye_Orbital_Shadow_%s" % side,
			center + Vector3(0.0, h * 0.002, 0.006),
			Vector3(0.041, h * 0.020, 0.018),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "sclera", "Eye_Sclera_%s" % side,
			center,
			Vector3(eye_width, eye_height, 0.014),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "iris_outer", "Eye_Iris_Outer_%s" % side,
			center + Vector3(0.0, 0.0, -0.012),
			Vector3(0.0145, h * 0.0105, 0.005),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "iris_mid", "Eye_Iris_Mid_%s" % side,
			center + Vector3(0.0, 0.0, -0.0145),
			Vector3(0.0122, h * 0.0092, 0.004),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "iris_inner", "Eye_Iris_Inner_%s" % side,
			center + Vector3(0.0, 0.0, -0.0165),
			Vector3(0.0085, h * 0.0072, 0.003),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "pupil", "Eye_Pupil_%s" % side,
			center + Vector3(0.0, 0.0, -0.019),
			Vector3(0.0062, h * 0.0062, 0.0025),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "catchlight", "Eye_Catchlight_Main_%s" % side,
			center + Vector3(-0.0038, h * 0.0032, -0.022),
			Vector3(0.0034, h * 0.0034, 0.0015),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "catchlight", "Eye_Catchlight_Secondary_%s" % side,
			center + Vector3(0.0038, -h * 0.0022, -0.021),
			Vector3(0.0016, h * 0.0016, 0.001),
			lp
		)

		_build_eyelids_and_lashes(parent, batches, center, h, side, masculine, is_luna, lp)
		_build_eye_corners(parent, batches, center, h, side, is_luna, lp)


static func _build_eyelids_and_lashes(
	parent: Node3D,
	batches: Dictionary,
	center: Vector3,
	h: float,
	side: float,
	masculine: bool,
	is_luna: bool,
	lp: LunaProfile
) -> void:
	var upper_raise := h * (0.0105 if is_luna else 0.010)
	var lower_drop := h * (0.0085 if is_luna else 0.009)
	var outer_tilt := h * (0.0024 * lp.eye_outer_lift if is_luna else 0.0)

	var up_pts := _sample_cubic_points(
		center + Vector3(-0.031, 0.0, -0.003),
		center + Vector3(-0.011, upper_raise * 0.88, -0.005),
		center + Vector3(side * 0.008, upper_raise, -0.005),
		center + Vector3(0.031, outer_tilt, -0.003),
		8
	)
	_add_lofted_tube_geom(
		parent, batches, "soft_skin" if is_luna else "skin", "Upper_Eyelid_Curve_%s" % side,
		up_pts,
		_tapered_radii(8, 0.0026, 0.0042, 0.0024),
		lp,
		0.85
	)

	var lash_pts := _sample_cubic_points(
		center + Vector3(-0.029, h * 0.0008, -0.005),
		center + Vector3(-0.009, upper_raise + h * 0.0016, -0.007),
		center + Vector3(side * 0.011, upper_raise * 0.96 + h * 0.0020, -0.007),
		center + Vector3(0.033, outer_tilt + h * 0.0028, -0.005),
		8
	)
	_add_lofted_tube_geom(
		parent, batches, "lash", "Upper_Lash_Line_%s" % side,
		lash_pts,
		_tapered_radii(8, 0.0012, 0.0022 if is_luna else 0.0018, 0.0026 if is_luna else 0.0015),
		lp,
		0.75
	)

	var lo_pts := _sample_quadratic_points(
		center + Vector3(-0.030, 0.0, -0.002),
		center + Vector3(side * 0.002, -lower_drop, -0.004),
		center + Vector3(0.030, outer_tilt * 0.6, -0.002),
		6
	)
	_add_lofted_tube_geom(
		parent, batches, "soft_skin" if is_luna else "skin", "Lower_Eyelid_Curve_%s" % side,
		lo_pts,
		_tapered_radii(6, 0.0020, 0.0030, 0.0018),
		lp,
		0.85
	)

	if is_luna:
		_add_ellipsoid_geom(
			parent, batches, "soft_skin", "Lower_Lid_Fullness_%s" % side,
			center + Vector3(0.0, -h * 0.0075, -0.003),
			Vector3(0.025, h * 0.0045, 0.005),
			lp
		)

	if not masculine and not is_luna:
		var fold_y := h * 0.014
		var fold_pts := _sample_quadratic_points(
			center + Vector3(-0.023, fold_y, 0.001),
			center + Vector3(side * 0.002, fold_y + h * 0.0015, 0.0005),
			center + Vector3(0.023, fold_y + outer_tilt * 0.7, 0.001),
			6
		)
		_add_lofted_tube_geom(
			parent, batches, "crease" if is_luna else "soft_skin", "Soft_Upper_Fold_%s" % side,
			fold_pts,
			_tapered_radii(6, 0.0012, 0.0018 if is_luna else 0.0015, 0.0011),
			lp,
			0.80
		)
	else:
		var male_fold_pts := _sample_quadratic_points(
			center + Vector3(-0.022, h * 0.016, 0.001),
			center + Vector3(0.0, h * 0.0175, 0.0005),
			center + Vector3(0.022, h * 0.016, 0.001),
			5
		)
		_add_lofted_tube_geom(
			parent, batches, "shadow", "Male_Upper_Fold_%s" % side,
			male_fold_pts,
			_tapered_radii(5, 0.0018, 0.0024, 0.0018),
			lp,
			0.80
		)


static func _build_eye_corners(
	parent: Node3D,
	batches: Dictionary,
	center: Vector3,
	h: float,
	side: float,
	is_luna: bool,
	lp: LunaProfile
) -> void:
	_add_ellipsoid_geom(
		parent, batches, "soft_skin", "Eye_Inner_Canthus_%s" % side,
		center + Vector3(-0.032, 0.0, -0.002),
		Vector3(0.004, h * 0.0035, 0.003),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "crease" if is_luna else "soft_skin", "Eye_Outer_Canthus_%s" % side,
		center + Vector3(0.032, h * (0.002 * lp.eye_outer_lift if is_luna else 0.0), -0.002),
		Vector3(0.004, h * 0.0035, 0.003),
		lp
	)


# ------------------------------------------------------------
# EYEBROWS
# ------------------------------------------------------------

static func _build_eyebrows(
	parent: Node3D,
	batches: Dictionary,
	cy: float,
	h: float,
	masculine: bool,
	is_luna: bool,
	lp: LunaProfile
) -> void:
	var arch_scale := lp.brow_arch_height if is_luna else 1.0
	var thick_scale := lp.brow_thickness_scale if is_luna else 1.0

	for side in EYE_SIDES:
		var thickness := (0.006 if masculine else 0.0044) * thick_scale

		var brow_pts := _sample_cubic_points(
			Vector3(side * 0.016, cy + h * (0.033 if is_luna else 0.034), -0.077),
			Vector3(side * 0.029, cy + h * (0.039 * arch_scale), -0.076),
			Vector3(side * 0.044, cy + h * (0.041 * arch_scale), -0.074),
			Vector3(side * (0.064 if is_luna else 0.066), cy + h * (0.035 if is_luna else 0.034), -0.066),
			10
		)
		_add_lofted_tube_geom(
			parent, batches, "brows", "Eyebrow_Arch_%s" % side,
			brow_pts,
			_tapered_radii(10, thickness * 0.80, thickness, thickness * 0.36 if is_luna else thickness * 0.62),
			lp,
			0.65
		)

		_add_ellipsoid_geom(
			parent, batches, "brows", "Brow_Head_%s" % side,
			Vector3(side * 0.016, cy + h * (0.033 if is_luna else 0.034), -0.077),
			Vector3(0.008 if is_luna else 0.009, h * 0.0045, 0.004),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "brows", "Brow_Tail_%s" % side,
			Vector3(side * (0.064 if is_luna else 0.066), cy + h * (0.035 if is_luna else 0.034), -0.066),
			Vector3(0.0055 if is_luna else 0.007, h * 0.0025, 0.003),
			lp
		)

		if is_luna:
			_add_ellipsoid_geom(
				parent, batches, "highlight_skin", "Brow_Bone_Highlight_%s" % side,
				Vector3(side * 0.039, cy + h * (0.036 * arch_scale), -0.076),
				Vector3(0.018, h * 0.004, 0.006),
				lp
			)


# ------------------------------------------------------------
# NOSE
# ------------------------------------------------------------

static func _build_nose(
	parent: Node3D,
	batches: Dictionary,
	cy: float,
	h: float,
	masculine: bool,
	is_luna: bool,
	lp: LunaProfile
) -> void:
	var bridge_scale := lp.nose_bridge_slenderness if is_luna else 1.0
	var tip_scale := lp.nose_tip_refinement if is_luna else 1.0
	var tip_lift := lp.nose_tip_tilt if is_luna else 0.0

	var bridge_width := (0.018 if masculine else 0.016) * bridge_scale
	var tip_width := (0.027 if masculine else 0.024) * tip_scale

	_add_ellipsoid_geom(
		parent, batches, "soft_skin" if is_luna else "skin", "Nose_Radix",
		Vector3(0.0, cy - h * 0.012, -0.075),
		Vector3(0.013 if is_luna else 0.015, h * 0.011, 0.019),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "soft_skin" if is_luna else "skin", "Nose_Bridge_Upper",
		Vector3(0.0, cy - h * 0.028, -0.083),
		Vector3(bridge_width, h * 0.024, 0.023),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "soft_skin" if is_luna else "skin", "Nose_Bridge_Lower",
		Vector3(0.0, cy - h * 0.045, -0.092),
		Vector3(bridge_width * 1.08, h * 0.019, 0.021),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "highlight_skin", "Nose_Dorsal_Highlight",
		Vector3(0.0, cy - h * 0.038, -0.095),
		Vector3(bridge_width * 0.45, h * 0.024, 0.006),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "soft_skin" if is_luna else "skin", "Nose_Tip",
		Vector3(0.0, cy - h * 0.056 + tip_lift, -0.104 if is_luna else -0.105),
		Vector3(tip_width, h * 0.014, 0.020),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "highlight_skin", "Nose_Tip_Highlight",
		Vector3(0.0, cy - h * 0.054 + tip_lift, -0.111),
		Vector3(tip_width * 0.48, h * 0.007, 0.006),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "soft_skin" if is_luna else "skin", "Nose_Columella",
		Vector3(0.0, cy - h * 0.064, -0.099),
		Vector3(0.008, h * 0.0085, 0.012),
		lp
	)

	for side in EYE_SIDES:
		_add_ellipsoid_geom(
			parent, batches, "soft_skin" if is_luna else "skin", "Nose_Alar_Wing_%s" % side,
			Vector3(side * (0.018 if is_luna else 0.020), cy - h * 0.059, -0.096),
			Vector3(0.0115 if is_luna else 0.013, h * 0.0095, 0.014),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "crease", "Nose_Alar_Crease_%s" % side,
			Vector3(side * (0.022 if is_luna else 0.025), cy - h * 0.060, -0.093),
			Vector3(0.004, h * 0.007, 0.008),
			lp
		)

		_add_ellipsoid_geom(
			parent, batches, "crease" if is_luna else "shadow", "Nose_Nostril_Shadow_%s" % side,
			Vector3(side * (0.0115 if is_luna else 0.013), cy - h * 0.064, -0.106),
			Vector3(0.0052, h * 0.0028, 0.003),
			lp
		)

		var sidewall_pts := _sample_quadratic_points(
			Vector3(side * 0.013, cy - h * 0.027, -0.089),
			Vector3(side * 0.018, cy - h * 0.044, -0.094),
			Vector3(side * 0.021, cy - h * 0.057, -0.095),
			6
		)
		_add_lofted_tube_geom(
			parent, batches, "soft_skin" if is_luna else "skin", "Nose_Sidewall_%s" % side,
			sidewall_pts,
			_tapered_radii(6, 0.0020, 0.0026, 0.0020),
			lp,
			0.90
		)


# ------------------------------------------------------------
# MOUTH, PHILTRUM & LIPS
# ------------------------------------------------------------

static func _build_mouth(
	parent: Node3D,
	batches: Dictionary,
	cy: float,
	h: float,
	masculine: bool,
	is_luna: bool,
	lp: LunaProfile
) -> void:
	var fullness := lp.lip_fullness if is_luna else 1.0
	var width_mult := lp.lip_width_scale if is_luna else 1.0
	var width := (0.031 if masculine else 0.030) * width_mult
	var upper_height := h * 0.0062 * fullness
	var lower_height := h * 0.0085 * fullness

	for side in EYE_SIDES:
		var philtrum_pts := _sample_quadratic_points(
			Vector3(side * 0.0065, cy - h * 0.064, -0.093),
			Vector3(side * 0.0068, cy - h * 0.070, -0.091),
			Vector3(side * 0.0075, cy - h * 0.075, -0.093),
			5
		)
		_add_lofted_tube_geom(
			parent, batches, "soft_skin" if is_luna else "skin", "Philtrum_Ridge_%s" % side,
			philtrum_pts,
			_tapered_radii(5, 0.0020, 0.0025, 0.0019),
			lp,
			0.85
		)

	_add_ellipsoid_geom(
		parent, batches, "lips", "Upper_Lip_Central",
		Vector3(0.0, cy - h * 0.078, -0.094),
		Vector3(width, upper_height, 0.008),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "lips", "Lower_Lip_Central",
		Vector3(0.0, cy - h * 0.088, -0.093),
		Vector3(width * 0.88, lower_height, 0.0085),
		lp
	)

	_add_ellipsoid_geom(
		parent, batches, "lip_highlight", "Lower_Lip_Highlight",
		Vector3(0.0, cy - h * 0.089, -0.097),
		Vector3(width * 0.62, lower_height * 0.45, 0.004),
		lp
	)

	for side in EYE_SIDES:
		_add_ellipsoid_geom(
			parent, batches, "lips", "Upper_Lip_Cupid_Bow_%s" % side,
			Vector3(side * 0.0085, cy - h * 0.076, -0.096),
			Vector3(0.0105, h * 0.0042 * fullness, 0.005),
			lp
		)

		var upper_lip_pts := _sample_cubic_points(
			Vector3(0.0, cy - h * 0.078, -0.096),
			Vector3(side * 0.0085, cy - h * 0.076, -0.096),
			Vector3(side * width * 0.62, cy - h * 0.0775, -0.094),
			Vector3(side * width, cy - h * 0.081, -0.091),
			8
		)
		_add_lofted_tube_geom(
			parent, batches, "lips", "Upper_Lip_Contour_%s" % side,
			upper_lip_pts,
			_tapered_radii(8, upper_height * 0.72, upper_height * 0.88, upper_height * 0.42),
			lp,
			0.90
		)

		var upper_border_pts := _sample_cubic_points(
			Vector3(0.0, cy - h * 0.0755, -0.0965),
			Vector3(side * 0.0088, cy - h * 0.074, -0.0965),
			Vector3(side * width * 0.62, cy - h * 0.076, -0.0945),
			Vector3(side * width, cy - h * 0.0805, -0.0912),
			8
		)
		_add_lofted_tube_geom(
			parent, batches, "lip_border", "Upper_Lip_Vermilion_Border_%s" % side,
			upper_border_pts,
			_tapered_radii(8, 0.0010, 0.0013, 0.0008),
			lp,
			0.80
		)

		var lower_lip_pts := _sample_cubic_points(
			Vector3(0.0, cy - h * 0.088, -0.096),
			Vector3(side * width * 0.32, cy - h * 0.0885, -0.0955),
			Vector3(side * width * 0.68, cy - h * 0.0865, -0.0935),
			Vector3(side * width * 0.92, cy - h * 0.083, -0.091),
			8
		)
		_add_lofted_tube_geom(
			parent, batches, "lips", "Lower_Lip_Contour_%s" % side,
			lower_lip_pts,
			_tapered_radii(8, lower_height * 0.85, lower_height * 0.72, lower_height * 0.34),
			lp,
			0.90
		)

		_add_ellipsoid_geom(
			parent, batches, "lip_shadow", "Mouth_Corner_%s" % side,
			Vector3(side * width, cy - h * 0.082, -0.091),
			Vector3(0.0035, h * 0.003, 0.003),
			lp
		)

	var seam_pts := _sample_quadratic_points(
		Vector3(-width * 0.96, cy - h * 0.082, -0.093),
		Vector3(0.0, cy - h * 0.083, -0.099),
		Vector3(width * 0.96, cy - h * 0.082, -0.093),
		9
	)
	_add_lofted_tube_geom(
		parent, batches, "lip_shadow", "Mouth_Separation_Line",
		seam_pts,
		_tapered_radii(9, 0.0010, 0.0016, 0.0010),
		lp,
		0.75
	)


# ------------------------------------------------------------
# EXPRESSION & TRANSITION PLANES
# ------------------------------------------------------------

static func _build_expression_planes(
	parent: Node3D,
	batches: Dictionary,
	cy: float,
	h: float,
	masculine: bool,
	is_luna: bool,
	lp: LunaProfile
) -> void:
	for side in EYE_SIDES:
		_add_ellipsoid_geom(
			parent, batches, "soft_skin" if is_luna else "skin", "Under_Eye_Transition_%s" % side,
			Vector3(side * 0.036, cy - h * 0.014, -0.068),
			Vector3(0.029, h * 0.0085, 0.014),
			lp
		)

		var nasolabial_pts := _sample_quadratic_points(
			Vector3(side * 0.022, cy - h * 0.060, -0.088),
			Vector3(side * 0.030, cy - h * 0.068, -0.078),
			Vector3(side * 0.036, cy - h * 0.078, -0.068),
			6
		)
		_add_lofted_tube_geom(
			parent, batches, "soft_skin" if is_luna else "shadow", "Nasolabial_Soft_Transition_%s" % side,
			nasolabial_pts,
			_tapered_radii(6, 0.0018 if is_luna else 0.0028, 0.0026 if is_luna else 0.0038, 0.0016 if is_luna else 0.0024),
			lp,
			0.80
		)

		_add_ellipsoid_geom(
			parent, batches, "soft_skin" if is_luna else "skin", "Jaw_Cheek_Transition_%s" % side,
			Vector3(side * (0.070 if is_luna else 0.078), cy - h * 0.066, -0.032),
			Vector3(0.016, h * 0.019, 0.019),
			lp
		)

		if is_luna:
			_add_ellipsoid_geom(
				parent, batches, "cheek_tint", "Malar_Highlight_%s" % side,
				Vector3(side * 0.052, cy - h * 0.028, -0.066),
				Vector3(0.022, h * 0.011, 0.012),
				lp
			)


# ------------------------------------------------------------
# MASCULINE STUBBLE BLOCKOUT
# ------------------------------------------------------------

static func _build_stubble(
	parent: Node3D,
	batches: Dictionary,
	cy: float,
	h: float,
	lp: LunaProfile
) -> void:
	for side in EYE_SIDES:
		for row in range(4):
			for column in range(5):
				var x := side * (0.025 + float(column) * 0.009)
				var y := cy - h * (0.075 + float(row) * 0.006)
				var z := -0.105 + float(row) * 0.001

				var fibre_pts := PackedVector3Array([
					Vector3(x, y, z),
					Vector3(x + side * 0.001, y + h * 0.002, z - 0.002)
				])
				_add_lofted_tube_geom(
					parent, batches, "stubble", "Stubble_%s_%d_%d" % [side, row, column],
					fibre_pts,
					_tapered_radii(2, 0.0008, 0.0007, 0.0005),
					lp,
					1.0
				)

	for index in range(7):
		var x := (float(index) - 3.0) * 0.008
		var stache_pts := PackedVector3Array([
			Vector3(x, cy - h * 0.068, -0.098),
			Vector3(x + 0.001, cy - h * 0.065, -0.101)
		])
		_add_lofted_tube_geom(
			parent, batches, "stubble", "Stubble_Moustache_%d" % index,
			stache_pts,
			_tapered_radii(2, 0.0008, 0.0007, 0.0005),
			lp,
			1.0
		)
