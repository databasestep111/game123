extends RefCounted
class_name CharacterProceduralAnatomy
## Connected torso and limb profiles used to reduce the stacked-primitive look.

static func build_torso(parent: Node3D, h: float, masculine: bool, material: Material) -> void:
	var factor := 1.04 if masculine else 0.97
	var heights := PackedFloat32Array([h*0.485,h*0.515,h*0.555,h*0.600,h*0.650,h*0.700,h*0.745,h*0.775])
	var radii := PackedVector2Array([
		Vector2(0.115,0.105),Vector2(0.137,0.122),Vector2(0.133,0.126),
		Vector2(0.139,0.132),Vector2(0.155,0.143),Vector2(0.169,0.148),
		Vector2(0.154,0.132),Vector2(0.105,0.091)
	])
	for i in range(radii.size()):
		radii[i] *= factor
	CharacterProceduralMesh.add_loft(parent,"Torso_Continuous_Surface",heights,radii,material,"character_skin")


static func build_neck(parent: Node3D, h: float, material: Material) -> void:
	var heights := PackedFloat32Array([h*0.775,h*0.795,h*0.820,h*0.845,h*0.862])
	var radii := PackedVector2Array([Vector2(0.074,0.074),Vector2(0.070,0.070),Vector2(0.064,0.064),Vector2(0.062,0.062),Vector2(0.068,0.066)])
	CharacterProceduralMesh.add_loft(parent,"Neck_Continuous_Surface",heights,radii,material,"character_skin")


static func build_limb(parent: Node3D, label: String, points: PackedVector3Array,
		radii: PackedFloat32Array, material: Material) -> void:
	CharacterProceduralMesh.add_tube(parent,label,points,radii,material,"character_skin")


static func build_clavicle(parent: Node3D, side: float, h: float, material: Material) -> void:
	CharacterProceduralMesh.add_curve(
		parent,"Clavicle_%s" % side,
		Vector3(0,h*0.770,-0.112),Vector3(side*0.035,h*0.786,-0.128),
		Vector3(side*0.105,h*0.778,-0.110),Vector3(side*0.160,h*0.758,-0.085),
		0.010,material,"character_skin"
	)
