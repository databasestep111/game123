extends RefCounted
class_name CharacterProceduralBody
## Proportioned adult anatomy assembled from continuous limb surfaces and landmarks.
## Body, face, hair and clothing remain separate replacement branches.

static func build(parent: Node3D, height_m: float, masculine: bool, skin: Material) -> void:
	var h := maxf(height_m,1.2)
	var shoulder_width := 0.34 if masculine else 0.31
	CharacterProceduralAnatomy.build_torso(parent,h,masculine,skin)
	CharacterProceduralAnatomy.build_neck(parent,h,skin)
	CharacterProceduralGeometry.add_ellipsoid(
		parent,"Pelvis_Landmark",Vector3(0,h*0.495,0),
		Vector3(0.125,h*0.072,0.138),skin,"character_skin"
	)
	for side in [-1.0,1.0]:
		_build_arm(parent,h,side,shoulder_width,skin)
		_build_leg(parent,h,side,skin)
		CharacterProceduralAnatomy.build_clavicle(parent,side,h,skin)


static func _build_arm(parent: Node3D,h: float,side: float,shoulder_width: float,skin: Material) -> void:
	var shoulder:=Vector3(side*shoulder_width*0.46,h*0.755,0.0)
	var elbow:=Vector3(side*shoulder_width*0.67,h*0.625,0.005)
	var wrist:=Vector3(side*shoulder_width*0.77,h*0.495,-0.005)
	var palm:=Vector3(side*shoulder_width*0.79,h*0.462,-0.012)
	var upper:=PackedVector3Array([shoulder,shoulder.lerp(elbow,0.3),shoulder.lerp(elbow,0.68),elbow])
	var upper_r:=PackedFloat32Array([0.040,0.039,0.034,0.030])
	CharacterProceduralMesh.add_tube(parent,"UpperArm_%s" % side,upper,upper_r,skin,"character_skin")
	var lower:=PackedVector3Array([elbow,elbow.lerp(wrist,0.25),elbow.lerp(wrist,0.58),wrist])
	var lower_r:=PackedFloat32Array([0.031,0.030,0.026,0.022])
	CharacterProceduralMesh.add_tube(parent,"Forearm_%s" % side,lower,lower_r,skin,"character_skin")
	CharacterProceduralGeometry.add_ellipsoid(parent,"Palm_%s" % side,palm,Vector3(0.046,0.061,0.025),skin,"character_skin")
	for finger in range(4):
		var spread:=(float(finger)-1.5)*0.019
		var points:=PackedVector3Array([
			Vector3(palm.x+spread,h*0.444,-0.018),
			Vector3(palm.x+spread*1.08,h*0.429,-0.021),
			Vector3(palm.x+spread*1.12,h*(0.414-float(finger%2)*0.004),-0.021)
		])
		CharacterProceduralMesh.add_tube(
			parent,"Finger_%s_%d" % [side,finger],points,
			PackedFloat32Array([0.008,0.007,0.0055]),skin,"character_skin"
		)
	var thumb:=PackedVector3Array([
		Vector3(palm.x-side*0.034,h*0.466,-0.012),
		Vector3(palm.x-side*0.047,h*0.451,-0.019),
		Vector3(palm.x-side*0.057,h*0.438,-0.024)
	])
	CharacterProceduralMesh.add_tube(parent,"Thumb_%s" % side,thumb,PackedFloat32Array([0.011,0.009,0.006]),skin,"character_skin")


static func _build_leg(parent: Node3D,h: float,side: float,skin: Material) -> void:
	var hip:=Vector3(side*0.078,h*0.475,0.0)
	var knee:=Vector3(side*0.083,h*0.272,0.004)
	var ankle:=Vector3(side*0.084,h*0.078,0.0)
	var thigh:=PackedVector3Array([
		hip,hip.lerp(knee,0.22),hip.lerp(knee,0.48),hip.lerp(knee,0.76),knee
	])
	CharacterProceduralMesh.add_tube(
		parent,"Thigh_%s" % side,thigh,
		PackedFloat32Array([0.054,0.060,0.058,0.048,0.040]),skin,"character_skin"
	)
	var calf:=PackedVector3Array([
		knee,knee.lerp(ankle,0.20),knee.lerp(ankle,0.48),knee.lerp(ankle,0.76),ankle
	])
	CharacterProceduralMesh.add_tube(
		parent,"Calf_%s" % side,calf,
		PackedFloat32Array([0.039,0.045,0.043,0.035,0.026]),skin,"character_skin"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent,"Knee_Landmark_%s" % side,knee,Vector3(0.042,0.052,0.040),skin,"character_skin"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent,"Ankle_Landmark_%s" % side,ankle,Vector3(0.030,0.038,0.032),skin,"character_skin"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent,"Foot_Base_%s" % side,Vector3(side*0.084,h*0.035,-0.045),
		Vector3(0.057,0.041,0.108),skin,"character_skin"
	)
