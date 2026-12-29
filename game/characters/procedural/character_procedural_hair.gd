extends RefCounted
class_name CharacterProceduralHair
## First-pass separate hair masses and tapered clumps.
## These are a mobile-friendly geometry blockout, not a strand groom.

static func build(
	parent: Node3D,
	height_m: float,
	masculine: bool,
	hair_profile: CharacterHairProfile
) -> void:
	var h := maxf(height_m, 1.2)
	var base_color := Color(0.12, 0.075, 0.045)
	var highlight_color := Color(0.25, 0.16, 0.09)
	var roughness := 0.48
	if hair_profile != null:
		base_color = hair_profile.base_color
		highlight_color = hair_profile.highlight_color
	var base := CharacterProceduralGeometry.make_material(base_color, roughness)
	var highlight := CharacterProceduralGeometry.make_material(base_color.lerp(highlight_color, 0.34), roughness)

	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Hair_Cap", Vector3(0.0, h * 0.947, 0.006),
		Vector3(0.165, h * 0.064, 0.151), base, "character_hair"
	)

	if masculine:
		_build_kai_hair(parent, h, base, highlight)
	else:
		_build_luna_hair(parent, h, base, highlight)


static func _build_luna_hair(parent: Node3D, h: float, base: Material, highlight: Material) -> void:
	# Full rear volume reaches below the shoulder line, matching the long-wave reference.
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Hair_Back_Volume", Vector3(0.0, h * 0.775, 0.067),
		Vector3(0.178, h * 0.205, 0.105), base, "character_hair"
	)
	for side in [-1.0, 1.0]:
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Hair_Side_Mass_%s" % side,
			Vector3(side * 0.078, h * 0.815, 0.018),
			Vector3(0.064, h * 0.158, 0.071), base, "character_hair"
		)
		# Layered S-shaped clumps break up the silhouette on both sides.
		for strand in range(6):
			var index := float(strand)
			var top_y := h * (0.895 - index * 0.027)
			var mid_y := h * (0.785 - index * 0.026)
			var end_y := h * (0.685 - index * 0.020)
			var wave := sin(index * 1.35) * 0.012
			var x_top := side * (0.073 + wave)
			var x_mid := side * (0.092 - wave)
			var x_end := side * (0.080 + wave * 0.75)
			CharacterProceduralGeometry.add_segment(
				parent, "Hair_Wave_A_%s_%d" % [side, strand],
				Vector3(x_top, top_y, -0.006),
				Vector3(x_mid, mid_y, 0.025),
				0.019, base, "character_hair"
			)
			CharacterProceduralGeometry.add_segment(
				parent, "Hair_Wave_B_%s_%d" % [side, strand],
				Vector3(x_mid, mid_y, 0.025),
				Vector3(x_end, end_y, 0.052),
				0.016, highlight if strand % 3 == 0 else base, "character_hair"
			)
	# Fine flyaways soften the outer silhouette at close camera distances.
	var flyaway := CharacterProceduralGeometry.make_material(Color(0.30,0.20,0.12),0.43)
	for index in range(8):
		var side := -1.0 if index % 2 == 0 else 1.0
		var offset := float(index / 2) * 0.014
		CharacterProceduralDetail.add_flyaway(
			parent,"Luna_Flyaway_%d" % index,
			Vector3(side*(0.025+offset),h*0.958,0.025),
			Vector3(side*(0.065+offset),h*0.985,0.010),
			Vector3(side*(0.105+offset),h*0.951,0.018),
			Vector3(side*(0.116+offset),h*0.922,0.024),flyaway
		)
	# A few broad crown locks keep the centre part readable without covering the eyes.
	for side in [-1.0, 1.0]:
		CharacterProceduralGeometry.add_segment(
			parent, "Hair_Front_Frame_%s" % side,
			Vector3(side * 0.018, h * 0.982, -0.025),
			Vector3(side * 0.062, h * 0.865, -0.068),
			0.018, highlight, "character_hair"
		)


static func _build_kai_hair(parent: Node3D, h: float, base: Material, highlight: Material) -> void:
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Hair_Back_Taper", Vector3(0.0, h * 0.915, 0.054),
		Vector3(0.142, h * 0.080, 0.097), base, "character_hair"
	)
	for side in [-1.0, 1.0]:
		CharacterProceduralGeometry.add_ellipsoid(
			parent, "Hair_Tapered_Side_%s" % side,
			Vector3(side * 0.071, h * 0.922, 0.012),
			Vector3(0.034, h * 0.070, 0.070), base, "character_hair"
		)
	# Short swept clumps give the top a textured silhouette.
	for clump in range(9):
		var i := float(clump)
		var x := (i - 4.0) * 0.025
		var start := Vector3(x * 0.66, h * (0.973 + sin(i) * 0.006), -0.014)
		var finish := Vector3(x + 0.025, h * (0.945 + sin(i * 1.7) * 0.009), -0.078)
		CharacterProceduralGeometry.add_segment(
			parent, "Hair_Swept_Clump_%d" % clump, start, finish,
			0.014, highlight if clump % 3 == 0 else base, "character_hair"
		)
	# Separate fine locks add texture to the swept front silhouette.
	var fringe_detail := CharacterProceduralGeometry.make_material(Color(0.22,0.15,0.09),0.43)
	for index in range(5):
		var x := (float(index)-2.0)*0.032
		CharacterProceduralDetail.add_flyaway(
			parent,"Kai_Front_Lock_%d" % index,
			Vector3(x,h*0.973,-0.066),Vector3(x+0.018,h*0.989,-0.084),
			Vector3(x+0.028,h*0.958,-0.091),Vector3(x+0.020,h*0.944,-0.088),fringe_detail
		)
	# A small fringe section creates the loose, natural front edge.
	CharacterProceduralGeometry.add_ellipsoid(
		parent, "Hair_Front_Fringe", Vector3(0.006, h * 0.935, -0.075),
		Vector3(0.104, h * 0.025, 0.035), base, "character_hair"
	)
