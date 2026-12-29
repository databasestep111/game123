extends RefCounted
class_name CharacterProceduralFace
## Separated first-pass facial geometry: skull, jaw, ears, eyes, brows, nose and lips.
## This establishes the face layout for later sculpted meshes and texture maps.

static func build(
	parent: Node3D,
	height_m: float,
	masculine: bool,
	skin: Material,
	eye_color: Color,
	lip_color: Color,
	brow_color: Color
) -> void:
	var h := maxf(height_m, 1.2)
	var center_y := h * 0.905
	var skull_width := 0.157 if masculine else 0.151
	var jaw_width := 0.137 if masculine else 0.119
	var head_material := skin
	var sclera := CharacterProceduralGeometry.make_material(Color(0.91, 0.89, 0.84), 0.30)
	var iris := CharacterProceduralGeometry.make_material(eye_color, 0.27)
	var iris_rim := CharacterProceduralGeometry.make_material(eye_color.darkened(0.28), 0.31)
	var iris_halo := CharacterProceduralGeometry.make_material(Color(0.52, 0.35, 0.15), 0.38)
	var pupil := CharacterProceduralGeometry.make_material(Color(0.018, 0.014, 0.012), 0.18)
	var catchlight := CharacterProceduralGeometry.make_material(Color(1.0, 0.98, 0.91), 0.12)
	var brows := CharacterProceduralGeometry.make_material(brow_color, 0.76)
	var lips := CharacterProceduralGeometry.make_material(lip_color, 0.48)
	var nostril := CharacterProceduralGeometry.make_material(Color(0.19, 0.105, 0.085), 0.88)

	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Head_Skull", Vector3(0.0, center_y, 0.0),
		Vector3(skull_width, h * 0.119, 0.137), head_material, "character_skin"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "LowerFace_Jaw", Vector3(0.0, center_y - h * 0.060, -0.006),
		Vector3(jaw_width, h * 0.062, 0.126), head_material, "character_skin"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Chin", Vector3(0.0, center_y - h * 0.092, -0.027),
		Vector3(0.064 if masculine else 0.055, h * 0.027, 0.083),
		head_material, "character_skin"
	)

	for side in [-1.0, 1.0]:
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Ear_%s" % side, Vector3(side * 0.079, center_y - h * 0.006, 0.004),
			Vector3(0.027, h * 0.033, 0.025), head_material, "character_skin"
		)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Ear_Inner_%s" % side, Vector3(side * 0.088, center_y - h * 0.006, -0.012),
			Vector3(0.009, h * 0.018, 0.009), nostril, "character_face_detail"
		)

	for side in [-1.0, 1.0]:
		var eye_center := Vector3(side * 0.036, center_y + h * 0.008, -0.071)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Cheekbone_%s" % side,
			Vector3(side * 0.060, center_y - h * 0.035, -0.060),
			Vector3(0.043, h * 0.024, 0.032), head_material, "character_skin"
		)
		CharacterProceduralDetail.add_eye_rim(
			parent, "Eye_Socket_Rim_%s" % side,
			eye_center + Vector3(0.0, 0.0, -0.009), 0.034, h * 0.011, brows
		)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Eye_White_%s" % side, eye_center,
			Vector3(0.034, h * 0.0125, 0.014), sclera, "character_face_detail"
		)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Iris_Rim_%s" % side, eye_center + Vector3(0.0, 0.0, -0.012),
			Vector3(0.0155, h * 0.011, 0.0058), iris_rim, "character_face_detail"
		)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Iris_%s" % side, eye_center + Vector3(0.0, 0.0, -0.015),
			Vector3(0.0128, h * 0.0092, 0.0048), iris, "character_face_detail"
		)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Iris_Inner_Halo_%s" % side,
			eye_center + Vector3(0.0, -h * 0.001, -0.018),
			Vector3(0.0078, h * 0.0062, 0.0028), iris_halo, "character_face_detail"
		)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Pupil_%s" % side, eye_center + Vector3(0.0, 0.0, -0.020),
			Vector3(0.0065, h * 0.0065, 0.0025), pupil, "character_face_detail"
		)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Eye_Catchlight_%s" % side,
			eye_center + Vector3(-0.004, h * 0.003, -0.022),
			Vector3(0.0035, h * 0.0035, 0.0015), catchlight, "character_face_detail"
		)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Upper_Eyelid_%s" % side,
			eye_center + Vector3(0.0, h * 0.010, 0.002),
			Vector3(0.039, h * 0.005, 0.006), head_material, "character_face_detail"
		)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Lower_Eyelid_%s" % side,
			eye_center + Vector3(0.0, -h * 0.010, 0.002),
			Vector3(0.036, h * 0.004, 0.005), head_material, "character_face_detail"
		)
		CharacterProceduralGeometry.add_segment(
			parent, "Eyebrow_%s" % side,
			Vector3(side * 0.018, center_y + h * 0.033, -0.073),
			Vector3(side * 0.058, center_y + h * 0.036, -0.069),
			0.006 if masculine else 0.005, brows, "character_face_detail"
		)

	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Nose_Bridge", Vector3(0.0, center_y - h * 0.031, -0.083),
		Vector3(0.018, h * 0.035, 0.026), head_material, "character_face_detail"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Nose_Tip", Vector3(0.0, center_y - h * 0.052, -0.105),
		Vector3(0.025, h * 0.015, 0.025), head_material, "character_face_detail"
	)
	for side in [-1.0, 1.0]:
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Nose_Alar_%s" % side,
			Vector3(side * 0.018, center_y - h * 0.055, -0.096),
			Vector3(0.013, h * 0.010, 0.016), head_material, "character_face_detail"
		)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Nostril_Shadow_%s" % side,
			Vector3(side * 0.012, center_y - h * 0.061, -0.107),
			Vector3(0.006, h * 0.003, 0.003), nostril, "character_face_detail"
		)

	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Upper_Lip", Vector3(0.0, center_y - h * 0.078, -0.091),
		Vector3(0.030, h * 0.0065, 0.008), lips, "character_face_detail"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Lower_Lip", Vector3(0.0, center_y - h * 0.087, -0.091),
		Vector3(0.028, h * 0.0075, 0.008), lips, "character_face_detail"
	)

	if masculine:
		_build_subtle_stubble(parent, center_y, h)


static func _build_subtle_stubble(parent: Node3D, center_y: float, h: float) -> void:
	# Fine low-contrast fibres suggest faint natural stubble. A proper pore/stubble
	# texture map will replace these guide fibres in the final high-resolution face.
	var fibre_material := CharacterProceduralGeometry.make_material(
		Color(0.30, 0.235, 0.19, 1.0), 0.96
	)
	for side in [-1.0, 1.0]:
		for index in range(7):
			var t := float(index) / 6.0
			var x := side * (0.026 + t * 0.039)
			var y := center_y - h * (0.070 + sin(t * PI) * 0.018)
			CharacterProceduralGeometry.add_segment(
				parent, "Stubble_Jaw_%s_%d" % [side, index],
				Vector3(x, y, -0.105),
				Vector3(x + side * 0.002, y + h * 0.004, -0.109),
				0.0016, fibre_material, "character_face_detail"
			)
	for index in range(5):
		var x := (float(index) - 2.0) * 0.011
		CharacterProceduralGeometry.add_segment(
			parent, "Stubble_Moustache_%d" % index,
			Vector3(x, center_y - h * 0.067, -0.098),
			Vector3(x + 0.001, center_y - h * 0.064, -0.102),
			0.0014, fibre_material, "character_face_detail"
		)
