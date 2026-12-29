extends RefCounted
class_name CharacterProceduralOutfit
## Character-specific garment blockout. The outfit meshes are independent from skin
## so later tailored meshes and PBR fabric maps can replace these primitives cleanly.

static func build(
	parent: Node3D,
	height_m: float,
	masculine: bool,
	outfit: CharacterOutfit
) -> void:
	var h := maxf(height_m, 1.2)
	if masculine:
		_build_kai_outfit(parent, h, outfit)
	else:
		_build_luna_outfit(parent, h, outfit)


static func _build_luna_outfit(parent: Node3D, h: float, outfit: CharacterOutfit) -> void:
	var top_color := Color(0.72, 0.055, 0.075)
	var pants_color := Color(0.025, 0.026, 0.032)
	var shoe_color := Color(0.035, 0.035, 0.04)
	if outfit != null:
		top_color = outfit.upper_color
		pants_color = outfit.lower_color
		shoe_color = outfit.footwear_color

	var top := CharacterProceduralGeometry.make_material(top_color, 0.78)
	var pants := CharacterProceduralGeometry.make_material(pants_color, 0.88)
	var shoes := CharacterProceduralGeometry.make_material(shoe_color, 0.72)
	var sole := CharacterProceduralGeometry.make_material(Color(0.12, 0.12, 0.13), 0.92)
	var seam := CharacterProceduralGeometry.make_material(top_color.lightened(0.12), 0.82)

	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Luna_Crop_Top", Vector3(0.0, h * 0.686, -0.002),
		Vector3(0.302, h * 0.105, 0.176), top, "character_clothing_upper"
	)
	for side in [-1.0, 1.0]:
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Luna_Top_Sleeve_%s" % side,
			Vector3(side * 0.145, h * 0.755, 0.0),
			Vector3(0.087, h * 0.061, 0.115), top, "character_clothing_upper"
		)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Luna_Crop_Top_Hem", Vector3(0.0, h * 0.625, -0.003),
		Vector3(0.294, h * 0.008, 0.173), seam, "character_clothing_upper"
	)
	var hem_points:=PackedVector3Array([
		Vector3(-0.145,h*0.625,-0.090),Vector3(-0.075,h*0.622,-0.145),
		Vector3(0.0,h*0.621,-0.169),Vector3(0.075,h*0.622,-0.145),Vector3(0.145,h*0.625,-0.090)
	])
	CharacterProceduralDetail.add_seam(parent,"Luna_Hem_Stitching",hem_points,seam,0.0017)
	for side in [-1.0,1.0]:
		CharacterProceduralDetail.add_fold(
			parent,"Luna_Top_Fold_%s" % side,
			Vector3(side*0.128,h*0.720,-0.108),Vector3(side*0.139,h*0.690,-0.126),
			Vector3(side*0.131,h*0.656,-0.130),Vector3(side*0.142,h*0.635,-0.112),seam
		)

	# High waistband and separate upper/lower leg pieces give the leggings a clean silhouette.
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Luna_Legging_Waistband", Vector3(0.0, h * 0.535, 0.0),
		Vector3(0.257, h * 0.052, 0.157), pants, "character_clothing_lower"
	)
	for side in [-1.0, 1.0]:
		var hip := Vector3(side * 0.078, h * 0.492, 0.0)
		var knee := Vector3(side * 0.083, h * 0.272, 0.004)
		var ankle := Vector3(side * 0.084, h * 0.078, 0.0)
		CharacterProceduralGeometry.add_segment(
			parent, "Luna_Legging_Thigh_%s" % side, hip, knee,
			0.066, pants, "character_clothing_lower"
		)
		CharacterProceduralGeometry.add_segment(
			parent, "Luna_Legging_Calf_%s" % side, knee, ankle,
			0.047, pants, "character_clothing_lower"
		)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Luna_Legging_Cuff_%s" % side,
			Vector3(side * 0.084, h * 0.078, 0.0),
			Vector3(0.092, h * 0.012, 0.096), pants, "character_clothing_lower"
		)
		_add_trainer(parent, "Luna_Trainer_%s" % side, side, h, shoes, sole)


static func _build_kai_outfit(parent: Node3D, h: float, outfit: CharacterOutfit) -> void:
	var shirt_color := Color(0.82, 0.79, 0.72)
	var jogger_color := Color(0.12, 0.125, 0.14)
	var shoe_color := Color(0.085, 0.085, 0.095)
	if outfit != null:
		shirt_color = outfit.upper_color
		jogger_color = outfit.lower_color
		shoe_color = outfit.footwear_color

	var shirt := CharacterProceduralGeometry.make_material(shirt_color, 0.84)
	var joggers := CharacterProceduralGeometry.make_material(jogger_color, 0.89)
	var shoe := CharacterProceduralGeometry.make_material(shoe_color, 0.76)
	var sole := CharacterProceduralGeometry.make_material(Color(0.66, 0.66, 0.65), 0.91)
	var detail := CharacterProceduralGeometry.make_material(shirt_color.darkened(0.10), 0.86)

	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Kai_OffWhite_TShirt", Vector3(0.0, h * 0.685, -0.001),
		Vector3(0.337, h * 0.139, 0.188), shirt, "character_clothing_upper"
	)
	for side in [-1.0, 1.0]:
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Kai_TShirt_Sleeve_%s" % side,
			Vector3(side * 0.153, h * 0.755, 0.0),
			Vector3(0.091, h * 0.066, 0.121), shirt, "character_clothing_upper"
		)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Kai_Collar_Band", Vector3(0.0, h * 0.786, -0.006),
		Vector3(0.076, h * 0.014, 0.081), detail, "character_clothing_upper"
	)
	var collar_points:=PackedVector3Array([
		Vector3(-0.071,h*0.785,-0.078),Vector3(-0.040,h*0.777,-0.094),
		Vector3(0.0,h*0.773,-0.101),Vector3(0.040,h*0.777,-0.094),Vector3(0.071,h*0.785,-0.078)
	])
	CharacterProceduralDetail.add_seam(parent,"Kai_Collar_Stitching",collar_points,detail,0.0017)
	for side in [-1.0,1.0]:
		CharacterProceduralDetail.add_fold(
			parent,"Kai_Shirt_Drape_%s" % side,
			Vector3(side*0.105,h*0.744,-0.140),Vector3(side*0.118,h*0.711,-0.156),
			Vector3(side*0.110,h*0.679,-0.157),Vector3(side*0.121,h*0.651,-0.140),detail
		)

	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Kai_Jogger_Waistband", Vector3(0.0, h * 0.535, 0.0),
		Vector3(0.258, h * 0.045, 0.157), joggers, "character_clothing_lower"
	)
	# Two subtle drawstrings and front pocket panels are separate mesh details.
	for side in [-1.0, 1.0]:
		CharacterProceduralGeometry.add_segment(
			parent, "Kai_Drawstring_%s" % side,
			Vector3(side * 0.012, h * 0.548, -0.082),
			Vector3(side * 0.018, h * 0.505, -0.084),
			0.0035, detail, "character_clothing_lower"
		)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Kai_Pocket_%s" % side,
			Vector3(side * 0.105, h * 0.505, -0.073),
			Vector3(0.043, h * 0.035, 0.008), detail, "character_clothing_lower"
		)

	for side in [-1.0, 1.0]:
		var hip := Vector3(side * 0.078, h * 0.492, 0.0)
		var knee := Vector3(side * 0.083, h * 0.272, 0.004)
		var ankle := Vector3(side * 0.084, h * 0.078, 0.0)
		CharacterProceduralGeometry.add_segment(
			parent, "Kai_Jogger_Thigh_%s" % side, hip, knee,
			0.067, joggers, "character_clothing_lower"
		)
		CharacterProceduralGeometry.add_segment(
			parent, "Kai_Jogger_Calf_%s" % side, knee, ankle,
			0.049, joggers, "character_clothing_lower"
		)
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Kai_Jogger_Cuff_%s" % side,
			Vector3(side * 0.084, h * 0.078, 0.0),
			Vector3(0.096, h * 0.014, 0.097), joggers, "character_clothing_lower"
		)
		_add_trainer(parent, "Kai_Trainer_%s" % side, side, h, shoe, sole)


static func _add_trainer(
	parent: Node3D,
	prefix: String,
	side: float,
	h: float,
	upper_material: Material,
	sole_material: Material
) -> void:
	var x := side * 0.084
	CharacterProceduralGeometry.add_ellipsoid(
		parent, prefix + "_Upper", Vector3(x, h * 0.034, -0.049),
		Vector3(0.068, h * 0.031, 0.132), upper_material, "character_footwear"
	)
	CharacterProceduralGeometry.add_ellipsoid(
		parent, prefix + "_Sole", Vector3(x, h * 0.014, -0.046),
		Vector3(0.072, h * 0.012, 0.137), sole_material, "character_footwear"
	)
	# Three small lace bars make the top surface read as a trainer at close range.
	for lace in range(3):
		var z := -0.077 + float(lace) * 0.025
		CharacterProceduralGeometry.add_segment(
			parent, prefix + "_Lace_%d" % lace,
			Vector3(x - 0.016, h * 0.052, z),
			Vector3(x + 0.016, h * 0.052, z - 0.006),
			0.0025, sole_material, "character_footwear"
		)
