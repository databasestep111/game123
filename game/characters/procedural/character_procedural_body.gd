extends RefCounted
class_name CharacterProceduralBody
## Creates the first proportioned adult body blockout for Luna and Kai.
## Clothing is layered by CharacterProceduralOutfit; facial geometry is separate.

static func build(parent: Node3D, height_m: float, masculine: bool, skin: Material) -> void:
	var h := maxf(height_m, 1.2)
	var shoulder_width := 0.34 if masculine else 0.31
	var torso_width := 0.31 if masculine else 0.285
	var pelvis_width := 0.245 if masculine else 0.255

	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Pelvis_Base", Vector3(0.0, h * 0.495, 0.0),
		Vector3(pelvis_width, h * 0.15, 0.145), skin, "character_skin"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Lower_Torso", Vector3(0.0, h * 0.585, 0.0),
		Vector3(torso_width * 0.78, h * 0.19, 0.145), skin, "character_skin"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Ribcage", Vector3(0.0, h * 0.695, 0.0),
		Vector3(torso_width, h * 0.205, 0.165), skin, "character_skin"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Neck", Vector3(0.0, h * 0.815, 0.0),
		Vector3(0.074, h * 0.082, 0.078), skin, "character_skin"
	)

	for side in [-1.0, 1.0]:
		_build_arm(parent, h, side, shoulder_width, skin)
		_build_leg(parent, h, side, skin)


static func _build_arm(parent: Node3D, h: float, side: float, shoulder_width: float, skin: Material) -> void:
	var shoulder := Vector3(side * shoulder_width * 0.46, h * 0.765, 0.0)
	var elbow := Vector3(side * shoulder_width * 0.67, h * 0.625, 0.005)
	var wrist := Vector3(side * shoulder_width * 0.77, h * 0.495, -0.005)
	var palm := Vector3(side * shoulder_width * 0.79, h * 0.462, -0.012)

	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Shoulder_%s" % side, shoulder,
		Vector3(0.091, 0.105, 0.098), skin, "character_skin"
	)
	CharacterProceduralGeometry.add_segment(
		parent, "UpperArm_%s" % side, shoulder, elbow, 0.039, skin, "character_skin"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Elbow_%s" % side, elbow,
		Vector3(0.067, 0.066, 0.067), skin, "character_skin"
	)
	CharacterProceduralGeometry.add_segment(
		parent, "Forearm_%s" % side, elbow, wrist, 0.031, skin, "character_skin"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Palm_%s" % side, palm,
		Vector3(0.049, 0.068, 0.025), skin, "character_skin"
	)

	# Four separated fingers and a thumb make the hand silhouette readable.
	for finger in range(4):
		var spread := (float(finger) - 1.5) * 0.019
		var finger_start := Vector3(palm.x + spread, h * 0.444, -0.018)
		var finger_end := Vector3(palm.x + spread * 1.12, h * (0.414 - float(finger % 2) * 0.004), -0.021)
		CharacterProceduralGeometry.add_segment(
			parent, "Finger_%s_%d" % [side, finger], finger_start, finger_end,
			0.008, skin, "character_skin"
		)
	var thumb_start := Vector3(palm.x - side * 0.034, h * 0.466, -0.012)
	var thumb_end := Vector3(palm.x - side * 0.057, h * 0.438, -0.024)
	CharacterProceduralGeometry.add_segment(
		parent, "Thumb_%s" % side, thumb_start, thumb_end, 0.011, skin, "character_skin"
	)


static func _build_leg(parent: Node3D, h: float, side: float, skin: Material) -> void:
	var hip := Vector3(side * 0.078, h * 0.475, 0.0)
	var knee := Vector3(side * 0.083, h * 0.272, 0.004)
	var ankle := Vector3(side * 0.084, h * 0.078, 0.0)
	var foot := Vector3(side * 0.084, h * 0.035, -0.045)

	CharacterProceduralGeometry.add_ellipsoid(
		parent, "HipJoint_%s" % side, hip,
		Vector3(0.092, 0.11, 0.09), skin, "character_skin"
	)
	CharacterProceduralGeometry.add_segment(
		parent, "Thigh_%s" % side, hip, knee, 0.060, skin, "character_skin"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Knee_%s" % side, knee,
		Vector3(0.073, 0.075, 0.074), skin, "character_skin"
	)
	CharacterProceduralGeometry.add_segment(
		parent, "Shin_%s" % side, knee, ankle, 0.043, skin, "character_skin"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Ankle_%s" % side, ankle,
		Vector3(0.049, 0.054, 0.052), skin, "character_skin"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Foot_Base_%s" % side, foot,
		Vector3(0.061, 0.045, 0.115), skin, "character_skin"
	)
