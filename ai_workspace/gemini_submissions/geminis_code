extends RefCounted
class_name ElderwildStage2PrimaryMaterials

## Biome 001 (The Elderwild) — Stage 2: Primary Materials (Single-File Module)
##
## Evaluates, blends, bakes, analyzes, and renders the three primary ground
## surfaces for Biome 001 in Godot 4:
##   1. Natural grass     (muted natural green with sunlit, main, and shaded tones,
##                         patch variation, and organic breaks; no neon green)
##   2. Dark fertile soil  (earthy dark brown in thin grass, slopes, dips, and wear)
##   3. Exposed stone    (weathered grey-brown rock along slopes, crests, and veins)
##
## Scope:
##   Base elevation/derivatives + Stage 2 primary materials only.

const PRIMARY_MATERIAL_KEYS := [
	"grass",
	"fertile_soil",
	"exposed_stone",
]

const SUBAREA_MEADOW := &"elderwild_meadow"
const SUBAREA_WOODLAND_GLADE := &"elderwild_woodland_glade"
const SUBAREA_ROCKY_RIDGE := &"elderwild_rocky_ridge"
const SUBAREA_WORN_BANK := &"elderwild_worn_bank"
const SUBAREA_SUNLIT_DOWNS := &"elderwild_sunlit_downs"
const SUBAREA_SHADED_HOLLOWS := &"elderwild_shaded_hollows"
const SUBAREA_MOSSY_TERRACES := &"elderwild_mossy_terraces"
const SUBAREA_BASIN_FLOOR := &"elderwild_basin_floor"

const GRASS_VARIANT_SHADED := &"grass_shaded"
const GRASS_VARIANT_MAIN := &"grass_main"
const GRASS_VARIANT_SUNLIT := &"grass_sunlit"

const SOIL_VARIANT_DEEP := &"soil_deep"
const SOIL_VARIANT_MAIN := &"soil_main"
const SOIL_VARIANT_WARM := &"soil_warm"

const STONE_VARIANT_DARK := &"stone_dark"
const STONE_VARIANT_MAIN := &"stone_main"
const STONE_VARIANT_LIGHT := &"stone_light"

const DOMINANT_GRASS := &"grass"
const DOMINANT_FERTILE_SOIL := &"fertile_soil"
const DOMINANT_EXPOSED_STONE := &"exposed_stone"

const STAGE2_CHUNK_NAME_PREFIX := "Elderwild_Stage2_Chunk"
const STAGE2_GRID_NAME_PREFIX := "Elderwild_Stage2_Grid"

const MIN_CHUNK_SIZE_M := 4.0
const MAX_CHUNK_SIZE_M := 512.0
const MIN_SUBDIVISIONS := 4
const MAX_SUBDIVISIONS := 256
const MIN_HEIGHT_SCALE := 0.1
const MAX_HEIGHT_SCALE := 120.0

const DEFAULT_GRASS_MAIN := Color(0.23, 0.36, 0.17, 1.0)
const DEFAULT_GRASS_SUNLIT := Color(0.32, 0.41, 0.19, 1.0)
const DEFAULT_GRASS_SHADED := Color(0.14, 0.24, 0.12, 1.0)

const DEFAULT_FERTILE_SOIL := Color(0.22, 0.15, 0.10, 1.0)
const DEFAULT_SOIL_DEEP := Color(0.155, 0.105, 0.072, 1.0)
const DEFAULT_SOIL_WARM := Color(0.275, 0.195, 0.130, 1.0)

const DEFAULT_STONE_MAIN := Color(0.35, 0.34, 0.32, 1.0)
const DEFAULT_STONE_DARK := Color(0.235, 0.220, 0.200, 1.0)
const DEFAULT_STONE_LIGHT := Color(0.425, 0.408, 0.382, 1.0)


class ElevationProfileSpec:
	var world_seed: int = 1001

	var base_height_scale: float = 5.2
	var hill_layer_scale: float = 1.75
	var undulation_layer_scale: float = 0.65
	var ridge_cap_height: float = 9.5
	var basin_floor_depth: float = -4.5

	var domain_warp_amplitude_m: float = 14.0
	var domain_warp_frequency: float = 0.0042
	var domain_warp_octaves: int = 2

	var macro_frequency: float = 0.0052
	var hill_frequency: float = 0.0135
	var undulation_frequency: float = 0.0280
	var micro_frequency: float = 0.0550

	var macro_octaves: int = 3
	var hill_octaves: int = 2
	var undulation_octaves: int = 2
	var micro_octaves: int = 2
	var fractal_lacunarity: float = 2.02
	var fractal_gain: float = 0.48

	var macro_power: float = 1.18
	var hill_power: float = 1.08
	var undulation_power: float = 1.0
	var micro_amplitude: float = 0.14

	var dip_depth_m: float = 0.68
	var dip_threshold: float = -0.30
	var dip_softness: float = 0.36
	var gentle_rise_m: float = 0.85
	var rise_threshold_low: float = 0.22
	var rise_threshold_high: float = 0.78

	var terrace_strength: float = 0.0
	var terrace_step_m: float = 2.0

	var flat_pocket_strength: float = 0.35
	var flat_pocket_frequency: float = 0.0085
	var flat_pocket_threshold: float = 0.64
	var flat_pocket_span: float = 0.22

	var default_chunk_size_m: float = 32.0
	var default_subdivisions: int = 32
	# Keep neighboring chunks on matching topology until edge stitching is implemented.
	var enable_distance_lod: bool = false
	var lod_near_distance_m: float = 48.0
	var lod_far_distance_m: float = 192.0
	var lod_min_subdivisions: int = 12
	var generate_collision: bool = false
	var collision_layer: int = 1
	var collision_mask: int = 1

	func duplicate_spec() -> ElevationProfileSpec:
		var c := ElevationProfileSpec.new()
		c.world_seed = world_seed
		c.base_height_scale = base_height_scale
		c.hill_layer_scale = hill_layer_scale
		c.undulation_layer_scale = undulation_layer_scale
		c.ridge_cap_height = ridge_cap_height
		c.basin_floor_depth = basin_floor_depth
		c.domain_warp_amplitude_m = domain_warp_amplitude_m
		c.domain_warp_frequency = domain_warp_frequency
		c.domain_warp_octaves = domain_warp_octaves
		c.macro_frequency = macro_frequency
		c.hill_frequency = hill_frequency
		c.undulation_frequency = undulation_frequency
		c.micro_frequency = micro_frequency
		c.macro_octaves = macro_octaves
		c.hill_octaves = hill_octaves
		c.undulation_octaves = undulation_octaves
		c.micro_octaves = micro_octaves
		c.fractal_lacunarity = fractal_lacunarity
		c.fractal_gain = fractal_gain
		c.macro_power = macro_power
		c.hill_power = hill_power
		c.undulation_power = undulation_power
		c.micro_amplitude = micro_amplitude
		c.dip_depth_m = dip_depth_m
		c.dip_threshold = dip_threshold
		c.dip_softness = dip_softness
		c.gentle_rise_m = gentle_rise_m
		c.rise_threshold_low = rise_threshold_low
		c.rise_threshold_high = rise_threshold_high
		c.terrace_strength = terrace_strength
		c.terrace_step_m = terrace_step_m
		c.flat_pocket_strength = flat_pocket_strength
		c.flat_pocket_frequency = flat_pocket_frequency
		c.flat_pocket_threshold = flat_pocket_threshold
		c.flat_pocket_span = flat_pocket_span
		c.default_chunk_size_m = default_chunk_size_m
		c.default_subdivisions = default_subdivisions
		c.enable_distance_lod = enable_distance_lod
		c.lod_near_distance_m = lod_near_distance_m
		c.lod_far_distance_m = lod_far_distance_m
		c.lod_min_subdivisions = lod_min_subdivisions
		c.generate_collision = generate_collision
		c.collision_layer = collision_layer
		c.collision_mask = collision_mask
		return c

	func sanitize() -> void:
		base_height_scale = clampf(base_height_scale, MIN_HEIGHT_SCALE, MAX_HEIGHT_SCALE)
		hill_layer_scale = clampf(hill_layer_scale, 0.0, MAX_HEIGHT_SCALE)
		undulation_layer_scale = clampf(undulation_layer_scale, 0.0, MAX_HEIGHT_SCALE)

		if basin_floor_depth > ridge_cap_height - 0.5:
			var mid := (basin_floor_depth + ridge_cap_height) * 0.5
			basin_floor_depth = mid - 0.5
			ridge_cap_height = mid + 0.5

		domain_warp_amplitude_m = clampf(domain_warp_amplitude_m, 0.0, 120.0)
		domain_warp_frequency = clampf(domain_warp_frequency, 0.00005, 0.5)
		domain_warp_octaves = clampi(domain_warp_octaves, 1, 5)

		macro_frequency = clampf(macro_frequency, 0.00005, 1.0)
		hill_frequency = clampf(hill_frequency, 0.00005, 1.0)
		undulation_frequency = clampf(undulation_frequency, 0.00005, 2.0)
		micro_frequency = clampf(micro_frequency, 0.0001, 5.0)

		macro_octaves = clampi(macro_octaves, 1, 8)
		hill_octaves = clampi(hill_octaves, 1, 8)
		undulation_octaves = clampi(undulation_octaves, 1, 8)
		micro_octaves = clampi(micro_octaves, 1, 6)

		fractal_lacunarity = clampf(fractal_lacunarity, 1.1, 4.0)
		fractal_gain = clampf(fractal_gain, 0.05, 0.95)

		macro_power = clampf(macro_power, 0.1, 4.0)
		hill_power = clampf(hill_power, 0.1, 4.0)
		undulation_power = clampf(undulation_power, 0.1, 4.0)
		micro_amplitude = clampf(micro_amplitude, 0.0, 2.5)

		dip_depth_m = clampf(dip_depth_m, 0.0, 12.0)
		dip_threshold = clampf(dip_threshold, -0.95, 0.5)
		dip_softness = clampf(dip_softness, 0.02, 0.90)

		gentle_rise_m = clampf(gentle_rise_m, 0.0, 12.0)
		rise_threshold_low = clampf(rise_threshold_low, -0.8, 0.85)
		rise_threshold_high = clampf(rise_threshold_high, rise_threshold_low + 0.05, 0.99)

		terrace_strength = clampf(terrace_strength, 0.0, 1.0)
		terrace_step_m = clampf(terrace_step_m, 0.25, 20.0)

		flat_pocket_strength = clampf(flat_pocket_strength, 0.0, 0.95)
		flat_pocket_frequency = clampf(flat_pocket_frequency, 0.0001, 1.0)
		flat_pocket_threshold = clampf(flat_pocket_threshold, 0.05, 0.95)
		flat_pocket_span = clampf(flat_pocket_span, 0.02, 0.60)

		default_chunk_size_m = clampf(default_chunk_size_m, MIN_CHUNK_SIZE_M, MAX_CHUNK_SIZE_M)
		default_subdivisions = clampi(default_subdivisions, MIN_SUBDIVISIONS, MAX_SUBDIVISIONS)
		lod_near_distance_m = maxf(lod_near_distance_m, 1.0)
		lod_far_distance_m = maxf(lod_far_distance_m, lod_near_distance_m + 1.0)
		lod_min_subdivisions = clampi(lod_min_subdivisions, MIN_SUBDIVISIONS, default_subdivisions)


class Stage2MaterialSpec:
	var biome_id: StringName = &"elderwild_stage2"
	var subarea_id: StringName = SUBAREA_MEADOW
	var world_seed: int = 1001

	var elevation_spec: ElevationProfileSpec = null

	# Primary 1: Natural grass
	var grass_main_color: Color = DEFAULT_GRASS_MAIN
	var grass_sunlit_color: Color = DEFAULT_GRASS_SUNLIT
	var grass_shaded_color: Color = DEFAULT_GRASS_SHADED
	var grass_base_coverage: float = 0.82
	var grass_patch_noise_freq: float = 0.026
	var grass_patch_octaves: int = 3
	var grass_patch_contrast: float = 0.34
	var grass_micro_contrast: float = 0.14
	var grass_thin_on_steep_slope: float = 0.72
	var grass_min_floor_weight: float = 0.02
	var grass_sun_threshold: float = 0.22
	var grass_shade_threshold: float = -0.22
	var grass_sun_blend_gain: float = 0.85
	var grass_shade_blend_gain: float = 0.85
	var grass_tuft_low_mult: float = 0.88
	var grass_tuft_high_mult: float = 1.10

	# Primary 2: Dark fertile soil
	var fertile_soil_color: Color = DEFAULT_FERTILE_SOIL
	var soil_deep_color: Color = DEFAULT_SOIL_DEEP
	var soil_warm_color: Color = DEFAULT_SOIL_WARM
	var soil_exposure_threshold: float = 0.56
	var soil_exposure_band: float = 0.24
	var soil_slope_weight: float = 0.34
	var soil_patch_weight: float = 0.52
	var soil_hollow_weight: float = 0.20
	var soil_pocket_dampen: float = 0.25
	var soil_noise_freq: float = 0.034
	var soil_noise_octaves: int = 3
	var soil_warm_blend_gain: float = 0.45
	var soil_grain_low_mult: float = 0.84
	var soil_grain_high_mult: float = 1.14

	# Primary 3: Exposed stone
	var stone_main_color: Color = DEFAULT_STONE_MAIN
	var stone_dark_color: Color = DEFAULT_STONE_DARK
	var stone_light_color: Color = DEFAULT_STONE_LIGHT
	var stone_slope_threshold: float = 0.40
	var stone_slope_band: float = 0.22
	var stone_vein_frequency: float = 0.022
	var stone_vein_octaves: int = 2
	var stone_vein_weight: float = 0.34
	var stone_crest_weight: float = 0.16
	var stone_elevation_bias: float = 0.08
	var stone_light_blend_gain: float = 0.65
	var stone_vein_low_edge: float = 0.56
	var stone_vein_high_edge: float = 0.95
	var stone_grain_low_mult: float = 0.80
	var stone_grain_high_mult: float = 1.18

	# Directional sun/shade, organic warps & surface parameters
	var sun_direction_xz: Vector2 = Vector2(0.55, 0.83).normalized()
	var sun_slope_gain: float = 2.20
	var hollow_shade_gain: float = 0.25
	var patch_shade_gain: float = 0.45
	var transition_warp_freq: float = 0.048
	var transition_warp_dist_m: float = 4.5
	var transition_warp_amp: float = 0.16
	var micro_warp_amp: float = 0.075
	var boundary_sharpness: float = 0.14
	var macro_noise_scale_mult: float = 1.65
	var medium_noise_scale_mult: float = 4.80
	var micro_grain_scale: float = 2.60
	var grass_roughness: float = 0.90
	var soil_roughness: float = 0.92
	var stone_roughness: float = 0.78
	var normal_micro_strength: float = 0.18

	func ensure_elevation_spec() -> ElevationProfileSpec:
		if elevation_spec == null:
			elevation_spec = ElevationProfileSpec.new()
			elevation_spec.world_seed = world_seed
		else:
			elevation_spec.world_seed = world_seed
		elevation_spec.sanitize()
		return elevation_spec

	func duplicate_spec() -> Stage2MaterialSpec:
		var c := Stage2MaterialSpec.new()
		c.biome_id = biome_id
		c.subarea_id = subarea_id
		c.world_seed = world_seed
		if elevation_spec != null:
			c.elevation_spec = elevation_spec.duplicate_spec()
		c.grass_main_color = grass_main_color
		c.grass_sunlit_color = grass_sunlit_color
		c.grass_shaded_color = grass_shaded_color
		c.grass_base_coverage = grass_base_coverage
		c.grass_patch_noise_freq = grass_patch_noise_freq
		c.grass_patch_octaves = grass_patch_octaves
		c.grass_patch_contrast = grass_patch_contrast
		c.grass_micro_contrast = grass_micro_contrast
		c.grass_thin_on_steep_slope = grass_thin_on_steep_slope
		c.grass_min_floor_weight = grass_min_floor_weight
		c.grass_sun_threshold = grass_sun_threshold
		c.grass_shade_threshold = grass_shade_threshold
		c.grass_sun_blend_gain = grass_sun_blend_gain
		c.grass_shade_blend_gain = grass_shade_blend_gain
		c.grass_tuft_low_mult = grass_tuft_low_mult
		c.grass_tuft_high_mult = grass_tuft_high_mult
		c.fertile_soil_color = fertile_soil_color
		c.soil_deep_color = soil_deep_color
		c.soil_warm_color = soil_warm_color
		c.soil_exposure_threshold = soil_exposure_threshold
		c.soil_exposure_band = soil_exposure_band
		c.soil_slope_weight = soil_slope_weight
		c.soil_patch_weight = soil_patch_weight
		c.soil_hollow_weight = soil_hollow_weight
		c.soil_pocket_dampen = soil_pocket_dampen
		c.soil_noise_freq = soil_noise_freq
		c.soil_noise_octaves = soil_noise_octaves
		c.soil_warm_blend_gain = soil_warm_blend_gain
		c.soil_grain_low_mult = soil_grain_low_mult
		c.soil_grain_high_mult = soil_grain_high_mult
		c.stone_main_color = stone_main_color
		c.stone_dark_color = stone_dark_color
		c.stone_light_color = stone_light_color
		c.stone_slope_threshold = stone_slope_threshold
		c.stone_slope_band = stone_slope_band
		c.stone_vein_frequency = stone_vein_frequency
		c.stone_vein_octaves = stone_vein_octaves
		c.stone_vein_weight = stone_vein_weight
		c.stone_crest_weight = stone_crest_weight
		c.stone_elevation_bias = stone_elevation_bias
		c.stone_light_blend_gain = stone_light_blend_gain
		c.stone_vein_low_edge = stone_vein_low_edge
		c.stone_vein_high_edge = stone_vein_high_edge
		c.stone_grain_low_mult = stone_grain_low_mult
		c.stone_grain_high_mult = stone_grain_high_mult
		c.sun_direction_xz = sun_direction_xz
		c.sun_slope_gain = sun_slope_gain
		c.hollow_shade_gain = hollow_shade_gain
		c.patch_shade_gain = patch_shade_gain
		c.transition_warp_freq = transition_warp_freq
		c.transition_warp_dist_m = transition_warp_dist_m
		c.transition_warp_amp = transition_warp_amp
		c.micro_warp_amp = micro_warp_amp
		c.boundary_sharpness = boundary_sharpness
		c.macro_noise_scale_mult = macro_noise_scale_mult
		c.medium_noise_scale_mult = medium_noise_scale_mult
		c.micro_grain_scale = micro_grain_scale
		c.grass_roughness = grass_roughness
		c.soil_roughness = soil_roughness
		c.stone_roughness = stone_roughness
		c.normal_micro_strength = normal_micro_strength
		return c

	func sanitize() -> void:
		ensure_elevation_spec()

		grass_base_coverage = clampf(grass_base_coverage, 0.05, 1.0)
		grass_patch_noise_freq = clampf(grass_patch_noise_freq, 0.0005, 0.5)
		grass_patch_octaves = clampi(grass_patch_octaves, 1, 6)
		grass_patch_contrast = clampf(grass_patch_contrast, 0.0, 0.95)
		grass_micro_contrast = clampf(grass_micro_contrast, 0.0, 0.60)
		grass_thin_on_steep_slope = clampf(grass_thin_on_steep_slope, 0.0, 1.0)
		grass_min_floor_weight = clampf(grass_min_floor_weight, 0.0, 0.25)
		grass_sun_threshold = clampf(grass_sun_threshold, 0.0, 0.90)
		grass_shade_threshold = clampf(grass_shade_threshold, -0.90, 0.0)
		grass_sun_blend_gain = clampf(grass_sun_blend_gain, 0.0, 1.0)
		grass_shade_blend_gain = clampf(grass_shade_blend_gain, 0.0, 1.0)
		grass_tuft_low_mult = clampf(grass_tuft_low_mult, 0.40, 1.20)
		grass_tuft_high_mult = clampf(grass_tuft_high_mult, grass_tuft_low_mult, 1.60)

		soil_exposure_threshold = clampf(soil_exposure_threshold, 0.05, 0.95)
		soil_exposure_band = clampf(soil_exposure_band, 0.02, 0.65)
		soil_slope_weight = clampf(soil_slope_weight, 0.0, 1.5)
		soil_patch_weight = clampf(soil_patch_weight, 0.0, 1.5)
		soil_hollow_weight = clampf(soil_hollow_weight, 0.0, 1.5)
		soil_pocket_dampen = clampf(soil_pocket_dampen, 0.0, 0.90)
		soil_noise_freq = clampf(soil_noise_freq, 0.0005, 0.8)
		soil_noise_octaves = clampi(soil_noise_octaves, 1, 6)
		soil_warm_blend_gain = clampf(soil_warm_blend_gain, 0.0, 1.0)
		soil_grain_low_mult = clampf(soil_grain_low_mult, 0.40, 1.20)
		soil_grain_high_mult = clampf(soil_grain_high_mult, soil_grain_low_mult, 1.60)

		stone_slope_threshold = clampf(stone_slope_threshold, 0.05, 0.95)
		stone_slope_band = clampf(stone_slope_band, 0.02, 0.65)
		stone_vein_frequency = clampf(stone_vein_frequency, 0.0005, 0.8)
		stone_vein_octaves = clampi(stone_vein_octaves, 1, 5)
		stone_vein_weight = clampf(stone_vein_weight, 0.0, 1.5)
		stone_crest_weight = clampf(stone_crest_weight, 0.0, 1.5)
		stone_elevation_bias = clampf(stone_elevation_bias, -0.5, 0.5)
		stone_light_blend_gain = clampf(stone_light_blend_gain, 0.0, 1.0)
		stone_vein_low_edge = clampf(stone_vein_low_edge, 0.05, 0.90)
		stone_vein_high_edge = clampf(stone_vein_high_edge, stone_vein_low_edge + 0.05, 0.99)
		stone_grain_low_mult = clampf(stone_grain_low_mult, 0.40, 1.20)
		stone_grain_high_mult = clampf(stone_grain_high_mult, stone_grain_low_mult, 1.60)

		if sun_direction_xz.length_squared() < 0.0001:
			sun_direction_xz = Vector2(0.55, 0.83).normalized()
		else:
			sun_direction_xz = sun_direction_xz.normalized()

		sun_slope_gain = clampf(sun_slope_gain, 0.0, 5.0)
		hollow_shade_gain = clampf(hollow_shade_gain, 0.0, 2.0)
		patch_shade_gain = clampf(patch_shade_gain, 0.0, 2.0)

		transition_warp_freq = clampf(transition_warp_freq, 0.001, 0.5)
		transition_warp_dist_m = clampf(transition_warp_dist_m, 0.0, 24.0)
		transition_warp_amp = clampf(transition_warp_amp, 0.0, 0.50)
		micro_warp_amp = clampf(micro_warp_amp, 0.0, 0.35)
		boundary_sharpness = clampf(boundary_sharpness, 0.01, 0.60)
		macro_noise_scale_mult = clampf(macro_noise_scale_mult, 0.1, 10.0)
		medium_noise_scale_mult = clampf(medium_noise_scale_mult, 0.1, 20.0)
		micro_grain_scale = clampf(micro_grain_scale, 0.25, 25.0)

		grass_roughness = clampf(grass_roughness, 0.10, 1.0)
		soil_roughness = clampf(soil_roughness, 0.10, 1.0)
		stone_roughness = clampf(stone_roughness, 0.10, 1.0)
		normal_micro_strength = clampf(normal_micro_strength, 0.0, 0.80)


class ElevationSample:
	var world_pos: Vector3 = Vector3.ZERO
	var height: float = 0.0
	var normal: Vector3 = Vector3.UP
	var gradient_xz: Vector2 = Vector2.ZERO
	var slope: float = 0.0
	var slope_degrees: float = 0.0
	var curvature: float = 0.0
	var aspect_rad: float = 0.0
	var flat_pocket_weight: float = 0.0
	var clearing_score: float = 0.0

	func is_gentle_slope(max_degrees: float = 18.0) -> bool:
		return slope_degrees <= max_degrees

	func is_depression(min_negative_curvature: float = -0.05) -> bool:
		return curvature <= min_negative_curvature

	func is_crest(min_positive_curvature: float = 0.05) -> bool:
		return curvature >= min_positive_curvature


class PrimarySurfaceSample:
	var elevation: ElevationSample = null
	var grass_weight: float = 1.0
	var fertile_soil_weight: float = 0.0
	var exposed_stone_weight: float = 0.0
	var grass_coverage_hint: float = 0.85
	var sun_shade_factor: float = 0.0
	var soil_wear_factor: float = 0.0
	var rock_vein_factor: float = 0.0
	var grass_shade_variant: StringName = GRASS_VARIANT_MAIN
	var soil_tone_variant: StringName = SOIL_VARIANT_MAIN
	var stone_tone_variant: StringName = STONE_VARIANT_MAIN

	func get_weight(key: String) -> float:
		match key:
			"grass":
				return grass_weight
			"fertile_soil":
				return fertile_soil_weight
			"exposed_stone":
				return exposed_stone_weight
			_:
				return 0.0

	func dominant_primary_material() -> String:
		if exposed_stone_weight >= grass_weight and exposed_stone_weight >= fertile_soil_weight:
			return "exposed_stone"
		if fertile_soil_weight >= grass_weight and fertile_soil_weight >= exposed_stone_weight:
			return "fertile_soil"
		return "grass"

	func dominant_primary_id() -> StringName:
		if exposed_stone_weight >= grass_weight and exposed_stone_weight >= fertile_soil_weight:
			return DOMINANT_EXPOSED_STONE
		if fertile_soil_weight >= grass_weight and fertile_soil_weight >= exposed_stone_weight:
			return DOMINANT_FERTILE_SOIL
		return DOMINANT_GRASS

	func is_transition_zone(min_secondary_weight: float = 0.15) -> bool:
		var count_above := 0
		if grass_weight >= min_secondary_weight:
			count_above += 1
		if fertile_soil_weight >= min_secondary_weight:
			count_above += 1
		if exposed_stone_weight >= min_secondary_weight:
			count_above += 1
		return count_above >= 2

	func max_weight() -> float:
		return maxf(grass_weight, maxf(fertile_soil_weight, exposed_stone_weight))

	func blended_roughness(spec: Stage2MaterialSpec) -> float:
		var s := spec if spec != null else create_elderwild_stage2_spec()
		return clampf(
			grass_weight * s.grass_roughness
			+ fertile_soil_weight * s.soil_roughness
			+ exposed_stone_weight * s.stone_roughness,
			0.10,
			1.0
		)

	func preview_albedo_color(spec: Stage2MaterialSpec = null) -> Color:
		var s := spec if spec != null else create_elderwild_stage2_spec()
		var g_col := s.grass_main_color
		match grass_shade_variant:
			GRASS_VARIANT_SUNLIT:
				g_col = g_col.lerp(s.grass_sunlit_color, s.grass_sun_blend_gain)
			GRASS_VARIANT_SHADED:
				g_col = g_col.lerp(s.grass_shaded_color, s.grass_shade_blend_gain)

		var s_col := s.fertile_soil_color
		match soil_tone_variant:
			SOIL_VARIANT_DEEP:
				s_col = s_col.lerp(s.soil_deep_color, 0.70)
			SOIL_VARIANT_WARM:
				s_col = s_col.lerp(s.soil_warm_color, s.soil_warm_blend_gain)

		var r_col := s.stone_main_color
		match stone_tone_variant:
			STONE_VARIANT_DARK:
				r_col = r_col.lerp(s.stone_dark_color, 0.70)
			STONE_VARIANT_LIGHT:
				r_col = r_col.lerp(s.stone_light_color, s.stone_light_blend_gain)

		return Color(
			g_col.r * grass_weight + s_col.r * fertile_soil_weight + r_col.r * exposed_stone_weight,
			g_col.g * grass_weight + s_col.g * fertile_soil_weight + r_col.g * exposed_stone_weight,
			g_col.b * grass_weight + s_col.b * fertile_soil_weight + r_col.b * exposed_stone_weight,
			1.0
		)


class ChunkPrimaryStats:
	var chunk_coord: Vector2i = Vector2i.ZERO
	var world_bounds_min: Vector3 = Vector3.ZERO
	var world_bounds_max: Vector3 = Vector3.ZERO
	var min_height: float = 0.0
	var max_height: float = 0.0
	var avg_height: float = 0.0
	var max_slope_degrees: float = 0.0
	var avg_grass_weight: float = 0.0
	var avg_soil_weight: float = 0.0
	var avg_stone_weight: float = 0.0
	var max_grass_weight: float = 0.0
	var max_soil_weight: float = 0.0
	var max_stone_weight: float = 0.0
	var avg_grass_coverage: float = 0.0
	var avg_soil_wear: float = 0.0
	var avg_rock_vein: float = 0.0
	var transition_cell_ratio: float = 0.0
	var sunlit_ratio: float = 0.0
	var shaded_ratio: float = 0.0
	var neutral_grass_ratio: float = 0.0
	var grass_dominant_ratio: float = 0.0
	var soil_dominant_ratio: float = 0.0
	var stone_dominant_ratio: float = 0.0
	var sample_count: int = 0


class SeamCheckReport:
	var chunk_a: Vector2i = Vector2i.ZERO
	var chunk_b: Vector2i = Vector2i.ZERO
	var are_adjacent: bool = false
	var samples_checked: int = 0
	var max_height_delta_m: float = -1.0
	var max_grass_weight_delta: float = -1.0
	var max_soil_weight_delta: float = -1.0
	var max_stone_weight_delta: float = -1.0
	var max_normal_angle_deg: float = -1.0

	func is_seamless(
		max_height_err_m: float = 0.0001,
		max_weight_err: float = 0.0001,
		max_normal_angle_err_deg: float = 0.5
	) -> bool:
		if not are_adjacent or samples_checked <= 0:
			return false
		var max_w_err := maxf(max_grass_weight_delta, maxf(max_soil_weight_delta, max_stone_weight_delta))
		return (
			max_height_delta_m <= max_height_err_m
			and max_w_err <= max_weight_err
			and max_normal_angle_deg >= 0.0
			and max_normal_angle_deg <= max_normal_angle_err_deg
		)


class Stage2FieldBank:
	var warp_x_field := FastNoiseLite.new()
	var warp_z_field := FastNoiseLite.new()
	var macro_field := FastNoiseLite.new()
	var hill_field := FastNoiseLite.new()
	var undulation_field := FastNoiseLite.new()
	var micro_field := FastNoiseLite.new()
	var flat_pocket_field := FastNoiseLite.new()

	var grass_patch_noise := FastNoiseLite.new()
	var grass_micro_noise := FastNoiseLite.new()
	var soil_patch_noise := FastNoiseLite.new()
	var soil_detail_noise := FastNoiseLite.new()
	var rock_vein_noise := FastNoiseLite.new()
	var transition_warp_noise := FastNoiseLite.new()

	func _init(spec: Stage2MaterialSpec) -> void:
		var s := spec.duplicate_spec() if spec != null else Stage2MaterialSpec.new()
		s.sanitize()
		var e := s.ensure_elevation_spec()

		_setup_noise(
			warp_x_field,
			e.world_seed + 41,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			e.domain_warp_frequency,
			e.domain_warp_octaves,
			e.fractal_lacunarity,
			e.fractal_gain
		)
		_setup_noise(
			warp_z_field,
			e.world_seed + 67,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			e.domain_warp_frequency,
			e.domain_warp_octaves,
			e.fractal_lacunarity,
			e.fractal_gain
		)
		_setup_noise(
			macro_field,
			e.world_seed + 101,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			e.macro_frequency,
			e.macro_octaves,
			e.fractal_lacunarity,
			e.fractal_gain
		)
		_setup_noise(
			hill_field,
			e.world_seed + 211,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			e.hill_frequency,
			e.hill_octaves,
			e.fractal_lacunarity,
			e.fractal_gain
		)
		_setup_noise(
			undulation_field,
			e.world_seed + 307,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			e.undulation_frequency,
			e.undulation_octaves,
			e.fractal_lacunarity,
			e.fractal_gain
		)
		_setup_noise(
			micro_field,
			e.world_seed + 409,
			FastNoiseLite.TYPE_PERLIN,
			e.micro_frequency,
			e.micro_octaves,
			e.fractal_lacunarity * 1.03,
			e.fractal_gain * 0.95
		)
		_setup_noise(
			flat_pocket_field,
			e.world_seed + 521,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			e.flat_pocket_frequency,
			2,
			2.0,
			0.5
		)

		_setup_noise(
			grass_patch_noise,
			s.world_seed + 701,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			s.grass_patch_noise_freq,
			s.grass_patch_octaves,
			2.02,
			0.50
		)
		_setup_noise(
			grass_micro_noise,
			s.world_seed + 719,
			FastNoiseLite.TYPE_PERLIN,
			s.grass_patch_noise_freq * 3.4,
			2,
			2.05,
			0.48
		)
		_setup_noise(
			soil_patch_noise,
			s.world_seed + 733,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			s.soil_noise_freq,
			s.soil_noise_octaves,
			2.02,
			0.50
		)
		_setup_noise(
			soil_detail_noise,
			s.world_seed + 743,
			FastNoiseLite.TYPE_PERLIN,
			s.soil_noise_freq * 3.1,
			2,
			2.06,
			0.48
		)

		rock_vein_noise.seed = s.world_seed + 751
		rock_vein_noise.noise_type = FastNoiseLite.TYPE_CELLULAR
		rock_vein_noise.frequency = s.stone_vein_frequency
		rock_vein_noise.fractal_octaves = s.stone_vein_octaves
		rock_vein_noise.fractal_lacunarity = 2.02
		rock_vein_noise.fractal_gain = 0.50
		rock_vein_noise.cellular_distance_function = FastNoiseLite.DISTANCE_EUCLIDEAN
		rock_vein_noise.cellular_return_type = FastNoiseLite.RETURN_DISTANCE

		_setup_noise(
			transition_warp_noise,
			s.world_seed + 769,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			s.transition_warp_freq,
			2,
			2.0,
			0.50
		)

	static func _setup_noise(
		noise: FastNoiseLite,
		p_seed: int,
		p_type: FastNoiseLite.NoiseType,
		p_freq: float,
		p_octaves: int,
		p_lacunarity: float,
		p_gain: float
	) -> void:
		noise.seed = p_seed
		noise.noise_type = p_type
		noise.frequency = maxf(p_freq, 0.00005)
		noise.fractal_octaves = clampi(p_octaves, 1, 8)
		noise.fractal_lacunarity = p_lacunarity
		noise.fractal_gain = p_gain


const STAGE2_PRIMARY_SHADER := """
shader_type spatial;
render_mode blend_mix, depth_draw_opaque, cull_back, diffuse_burley, specular_schlick_ggx;

uniform vec3 grass_main_col   : source_color = vec3(0.23, 0.36, 0.17);
uniform vec3 grass_sun_col    : source_color = vec3(0.32, 0.41, 0.19);
uniform vec3 grass_shade_col  : source_color = vec3(0.14, 0.24, 0.12);

uniform vec3 fertile_soil_col : source_color = vec3(0.22, 0.15, 0.10);
uniform vec3 soil_deep_col    : source_color = vec3(0.155, 0.105, 0.072);
uniform vec3 soil_warm_col    : source_color = vec3(0.275, 0.195, 0.130);

uniform vec3 stone_main_col   : source_color = vec3(0.35, 0.34, 0.32);
uniform vec3 stone_dark_col   : source_color = vec3(0.235, 0.220, 0.200);
uniform vec3 stone_light_col  : source_color = vec3(0.425, 0.408, 0.382);

uniform float macro_noise_scale     = 0.043;
uniform float medium_noise_scale    = 0.163;
uniform float micro_grain_scale     = 2.600;
uniform float transition_warp_amp   = 0.160;
uniform float micro_warp_amp        = 0.075;
uniform float boundary_sharpness    = 0.140;

uniform float grass_sun_gain        = 0.850;
uniform float grass_shade_gain      = 0.850;
uniform float soil_warm_gain        = 0.450;
uniform float stone_light_gain      = 0.650;

uniform float grass_tuft_low_mult   = 0.880;
uniform float grass_tuft_high_mult  = 1.100;
uniform float soil_grain_low_mult   = 0.840;
uniform float soil_grain_high_mult  = 1.140;
uniform float stone_grain_low_mult  = 0.800;
uniform float stone_grain_high_mult = 1.180;

uniform float grass_roughness       = 0.900;
uniform float soil_roughness        = 0.920;
uniform float stone_roughness       = 0.780;
uniform float normal_micro_strength = 0.180;

varying vec3 v_world_pos;
varying vec3 v_world_normal;
varying vec4 v_primary_weights;
varying vec4 v_env_signals;

float hash21(vec2 p) {
	p = fract(p * vec2(127.1, 311.7));
	p += dot(p, p + 34.23);
	return fract(p.x * p.y);
}

float value_noise_2d(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	vec2 u = f * f * (3.0 - 2.0 * f);

	float a = hash21(i);
	float b = hash21(i + vec2(1.0, 0.0));
	float c = hash21(i + vec2(0.0, 1.0));
	float d = hash21(i + vec2(1.0, 1.0));

	return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

float fbm_3oct(vec2 p) {
	float sum = 0.0;
	float amp = 0.5;
	mat2 rot = mat2(vec2(0.80, 0.60), vec2(-0.60, 0.80));
	for (int i = 0; i < 3; i++) {
		sum += amp * value_noise_2d(p);
		p = rot * p * 2.05 + vec2(19.3, 41.7);
		amp *= 0.5;
	}
	return sum;
}

void vertex() {
	vec4 wp = MODEL_MATRIX * vec4(VERTEX, 1.0);
	v_world_pos = wp.xyz;
	v_world_normal = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
	v_primary_weights = COLOR;
	// UV2 stores sun/shade and rock-vein signals; tangent data is generated by SurfaceTool.
	v_env_signals = vec4(UV2.x, UV2.y, COLOR.a, 0.0);
}

void fragment() {
	vec2 xz = v_world_pos.xz;

	float n_macro = fbm_3oct(xz * macro_noise_scale);
	float n_med   = fbm_3oct(xz * medium_noise_scale + vec2(73.1, 29.7));
	float n_grain = value_noise_2d(xz * micro_grain_scale);
	float n_fine  = value_noise_2d(xz * (micro_grain_scale * 2.7) + vec2(11.3, 53.9));

	float warp_a = (n_med - 0.5) * transition_warp_amp;
	float warp_b = (n_grain - 0.5) * micro_warp_amp;

	float w_grass = max(0.0, v_primary_weights.r + warp_a * (0.35 + 0.65 * v_primary_weights.r));
	float w_soil  = max(0.0, v_primary_weights.g + warp_a * 0.70 + warp_b * 0.45);
	float w_stone = max(0.0, v_primary_weights.b + warp_a * 0.65 + warp_b * 0.65);

	float edge_span = max(0.02, boundary_sharpness);
	w_grass = smoothstep(0.0, edge_span * 2.2, w_grass) * (0.25 + 0.75 * w_grass);
	w_soil  = smoothstep(0.0, edge_span * 2.0, w_soil)  * (0.25 + 0.75 * w_soil);
	w_stone = smoothstep(0.0, edge_span * 1.8, w_stone) * (0.25 + 0.75 * w_stone);

	float w_sum = max(0.0001, w_grass + w_soil + w_stone);
	w_grass /= w_sum;
	w_soil  /= w_sum;
	w_stone /= w_sum;

	float sun_shade = clamp(v_env_signals.x + (n_macro - 0.5) * 0.28, -1.0, 1.0);
	float sunlit_amt = smoothstep(0.08, 0.72, sun_shade) * (0.55 + 0.45 * n_med);
	float shaded_amt = smoothstep(-0.75, -0.08, -sun_shade) * (0.55 + 0.45 * (1.0 - n_med));

	vec3 grass_col = grass_main_col;
	grass_col = mix(grass_col, grass_sun_col, sunlit_amt * grass_sun_gain);
	grass_col = mix(grass_col, grass_shade_col, shaded_amt * grass_shade_gain);
	float tuft_t = clamp(n_grain * 0.6 + n_fine * 0.4, 0.0, 1.0);
	grass_col *= mix(grass_tuft_low_mult, grass_tuft_high_mult, tuft_t);

	float soil_tone_mix = clamp(n_med * 0.65 + n_grain * 0.35, 0.0, 1.0);
	vec3 soil_col = mix(soil_deep_col, fertile_soil_col, smoothstep(0.15, 0.65, soil_tone_mix));
	soil_col = mix(soil_col, soil_warm_col, smoothstep(0.65, 0.95, n_med) * soil_warm_gain);
	soil_col *= mix(soil_grain_low_mult, soil_grain_high_mult, n_grain);

	float rock_mix = clamp(v_env_signals.y * 0.55 + n_med * 0.45, 0.0, 1.0);
	vec3 stone_col = mix(stone_dark_col, stone_main_col, smoothstep(0.18, 0.62, rock_mix));
	stone_col = mix(stone_col, stone_light_col, smoothstep(0.62, 0.92, n_med) * stone_light_gain);
	float stone_t = clamp(n_grain * 0.7 + n_fine * 0.3, 0.0, 1.0);
	stone_col *= mix(stone_grain_low_mult, stone_grain_high_mult, stone_t);

	vec3 blended_albedo =
		grass_col * w_grass +
		soil_col  * w_soil +
		stone_col * w_stone;

	float rough_base =
		grass_roughness * w_grass +
		soil_roughness  * w_soil +
		stone_roughness * w_stone;
	float rough_var = (n_grain - 0.5) * 0.08 + (n_fine - 0.5) * 0.04;
	float final_roughness = clamp(rough_base + rough_var, 0.25, 0.98);

	float dx_bump = (value_noise_2d(xz * micro_grain_scale + vec2(0.1, 0.0)) - n_grain) * normal_micro_strength;
	float dz_bump = (value_noise_2d(xz * micro_grain_scale + vec2(0.0, 0.1)) - n_grain) * normal_micro_strength;
	NORMAL = normalize(NORMAL + vec3(dx_bump, 0.0, dz_bump));

	ALBEDO = blended_albedo;
	ROUGHNESS = final_roughness;
	METALLIC = 0.0;
}
"""


# ---------------------------------------------------------------------------
# MATH, COLOR & SUB-AREA PRESET HELPERS
# ---------------------------------------------------------------------------

static func _norm01(signed_val: float) -> float:
	return clampf((signed_val + 1.0) * 0.5, 0.0, 1.0)


static func _smoothstep(edge0: float, edge1: float, x: float) -> float:
	if absf(edge1 - edge0) < 0.000001:
		return 1.0 if x >= edge1 else 0.0
	var t := clampf((x - edge0) / (edge1 - edge0), 0.0, 1.0)
	return t * t * (3.0 - 2.0 * t)


static func _smootherstep(edge0: float, edge1: float, x: float) -> float:
	if absf(edge1 - edge0) < 0.000001:
		return 1.0 if x >= edge1 else 0.0
	var t := clampf((x - edge0) / (edge1 - edge0), 0.0, 1.0)
	return t * t * t * (t * (t * 6.0 - 15.0) + 10.0)


static func _power_curve(signed_val: float, exponent: float) -> float:
	var p := maxf(exponent, 0.05)
	return signf(signed_val) * pow(absf(signed_val), p)


static func _apply_subtle_terrace(height_m: float, strength: float, step_m: float) -> float:
	var s := clampf(strength, 0.0, 1.0)
	if s <= 0.0001:
		return height_m
	var step := maxf(step_m, 0.25)
	var cell_index := floorf(height_m / step)
	var frac := (height_m / step) - cell_index
	var smooth_frac := _smootherstep(0.15, 0.85, frac)
	var terraced_height := (cell_index + smooth_frac) * step
	return lerpf(height_m, terraced_height, s)


static func _rgb_vec3(c: Color) -> Vector3:
	return Vector3(c.r, c.g, c.b)


static func list_subarea_presets() -> Array[StringName]:
	return [
		SUBAREA_MEADOW,
		SUBAREA_WOODLAND_GLADE,
		SUBAREA_ROCKY_RIDGE,
		SUBAREA_WORN_BANK,
		SUBAREA_SUNLIT_DOWNS,
		SUBAREA_SHADED_HOLLOWS,
		SUBAREA_MOSSY_TERRACES,
		SUBAREA_BASIN_FLOOR,
	]


static func create_default_elevation_spec(custom_seed: int = 1001) -> ElevationProfileSpec:
	var e := ElevationProfileSpec.new()
	e.world_seed = custom_seed
	e.sanitize()
	return e


static func create_elderwild_stage2_spec(
	custom_seed: int = 1001,
	subarea: StringName = SUBAREA_MEADOW
) -> Stage2MaterialSpec:
	var spec := Stage2MaterialSpec.new()
	spec.biome_id = &"elderwild_stage2"
	spec.subarea_id = subarea
	spec.world_seed = custom_seed
	spec.elevation_spec = create_default_elevation_spec(custom_seed)

	match subarea:
		SUBAREA_WOODLAND_GLADE:
			spec.grass_base_coverage = 0.74
			spec.grass_patch_contrast = 0.38
			spec.grass_sun_blend_gain = 0.65
			spec.grass_shade_blend_gain = 0.92
			spec.soil_exposure_threshold = 0.50
			spec.soil_patch_weight = 0.62
			spec.soil_hollow_weight = 0.28
			spec.stone_slope_threshold = 0.44
			spec.stone_vein_weight = 0.28
		SUBAREA_ROCKY_RIDGE:
			spec.elevation_spec.base_height_scale = 6.2
			spec.elevation_spec.hill_layer_scale = 2.2
			spec.grass_base_coverage = 0.64
			spec.grass_thin_on_steep_slope = 0.85
			spec.soil_exposure_threshold = 0.54
			spec.stone_slope_threshold = 0.30
			spec.stone_slope_band = 0.20
			spec.stone_vein_weight = 0.48
			spec.stone_crest_weight = 0.26
			spec.stone_elevation_bias = 0.14
		SUBAREA_WORN_BANK:
			spec.grass_base_coverage = 0.70
			spec.soil_exposure_threshold = 0.46
			spec.soil_slope_weight = 0.44
			spec.soil_patch_weight = 0.58
			spec.stone_slope_threshold = 0.38
		SUBAREA_SUNLIT_DOWNS:
			spec.grass_base_coverage = 0.86
			spec.grass_patch_contrast = 0.30
			spec.grass_sun_blend_gain = 0.95
			spec.soil_exposure_threshold = 0.60
			spec.stone_slope_threshold = 0.43
			spec.sun_direction_xz = Vector2(0.75, 0.66).normalized()
		SUBAREA_SHADED_HOLLOWS:
			spec.grass_base_coverage = 0.72
			spec.grass_shade_blend_gain = 0.95
			spec.soil_exposure_threshold = 0.48
			spec.soil_hollow_weight = 0.36
			spec.soil_warm_blend_gain = 0.30
			spec.hollow_shade_gain = 0.45
			spec.sun_direction_xz = Vector2(-0.65, -0.76).normalized()
		SUBAREA_MOSSY_TERRACES:
			spec.elevation_spec.terrace_strength = 0.38
			spec.elevation_spec.terrace_step_m = 1.6
			spec.grass_base_coverage = 0.80
			spec.soil_exposure_threshold = 0.52
			spec.stone_slope_threshold = 0.35
			spec.stone_crest_weight = 0.22
		SUBAREA_BASIN_FLOOR:
			spec.elevation_spec.dip_depth_m = 1.15
			spec.elevation_spec.flat_pocket_strength = 0.52
			spec.grass_base_coverage = 0.78
			spec.soil_exposure_threshold = 0.49
			spec.soil_hollow_weight = 0.38
			spec.soil_pocket_dampen = 0.18
			spec.stone_slope_threshold = 0.48
		_:
			spec.subarea_id = SUBAREA_MEADOW

	spec.sanitize()
	return spec


static func apply_subarea_preset(spec: Stage2MaterialSpec, subarea: StringName) -> Stage2MaterialSpec:
	var current_seed := spec.world_seed if spec != null else 1001
	var updated := create_elderwild_stage2_spec(current_seed, subarea)
	if spec != null and spec.elevation_spec != null:
		var e_copy := spec.elevation_spec.duplicate_spec()
		e_copy.world_seed = current_seed
		if subarea == SUBAREA_ROCKY_RIDGE:
			e_copy.base_height_scale = maxf(e_copy.base_height_scale, 6.2)
			e_copy.hill_layer_scale = maxf(e_copy.hill_layer_scale, 2.2)
		elif subarea == SUBAREA_MOSSY_TERRACES:
			e_copy.terrace_strength = maxf(e_copy.terrace_strength, 0.38)
		elif subarea == SUBAREA_BASIN_FLOOR:
			e_copy.dip_depth_m = maxf(e_copy.dip_depth_m, 1.15)
			e_copy.flat_pocket_strength = maxf(e_copy.flat_pocket_strength, 0.52)
		updated.elevation_spec = e_copy
	updated.sanitize()
	return updated


# ---------------------------------------------------------------------------
# BASE ELEVATION, DERIVATIVES & LOD HELPERS
# ---------------------------------------------------------------------------

static func _warped_coords_xz(
	world_x: float,
	world_z: float,
	e_spec: ElevationProfileSpec,
	bank: Stage2FieldBank
) -> Vector2:
	if e_spec.domain_warp_amplitude_m <= 0.0001:
		return Vector2(world_x, world_z)
	var wx_offset := bank.warp_x_field.get_noise_2d(world_x, world_z) * e_spec.domain_warp_amplitude_m
	var wz_offset := bank.warp_z_field.get_noise_2d(world_x + 137.0, world_z - 89.0) * e_spec.domain_warp_amplitude_m
	return Vector2(world_x + wx_offset, world_z + wz_offset)


static func compute_flat_pocket_weight(
	world_x: float,
	world_z: float,
	e_spec: ElevationProfileSpec,
	bank: Stage2FieldBank
) -> float:
	if e_spec == null or bank == null:
		return 0.0
	var raw_n := _norm01(bank.flat_pocket_field.get_noise_2d(world_x, world_z))
	var high_edge := minf(e_spec.flat_pocket_threshold + e_spec.flat_pocket_span, 0.99)
	return _smootherstep(e_spec.flat_pocket_threshold, high_edge, raw_n)


static func sample_elevation_height(
	world_x: float,
	world_z: float,
	e_spec: ElevationProfileSpec,
	bank: Stage2FieldBank
) -> float:
	if e_spec == null or bank == null:
		return 0.0

	var warped := _warped_coords_xz(world_x, world_z, e_spec, bank)
	var qx := warped.x
	var qz := warped.y

	var n_macro := bank.macro_field.get_noise_2d(qx, qz)
	var n_hill := bank.hill_field.get_noise_2d(qx, qz)
	var n_undul := bank.undulation_field.get_noise_2d(qx, qz)
	var n_micro := bank.micro_field.get_noise_2d(world_x, world_z)

	var shaped_macro := _power_curve(n_macro, e_spec.macro_power)
	var shaped_hill := _power_curve(n_hill, e_spec.hill_power)
	var shaped_undul := _power_curve(n_undul, e_spec.undulation_power)

	var pocket_w := compute_flat_pocket_weight(world_x, world_z, e_spec, bank)
	var flatten_factor := clampf(pocket_w * e_spec.flat_pocket_strength, 0.0, 0.88)
	var relief_scale := 1.0 - flatten_factor

	var h := shaped_macro * e_spec.base_height_scale * relief_scale
	h += shaped_hill * e_spec.hill_layer_scale * relief_scale
	h += shaped_undul * e_spec.undulation_layer_scale * (1.0 - flatten_factor * 0.70)

	var dip_low := e_spec.dip_threshold - e_spec.dip_softness
	var dip_mask := 1.0 - _smootherstep(dip_low, e_spec.dip_threshold, n_macro)
	h -= dip_mask * e_spec.dip_depth_m * (1.0 - flatten_factor * 0.65)

	var rise_mask := _smootherstep(e_spec.rise_threshold_low, e_spec.rise_threshold_high, n_macro)
	h += rise_mask * e_spec.gentle_rise_m * (1.0 - flatten_factor * 0.50)

	h += n_micro * e_spec.micro_amplitude * (1.0 - flatten_factor * 0.55)

	if e_spec.terrace_strength > 0.0001:
		h = _apply_subtle_terrace(h, e_spec.terrace_strength, e_spec.terrace_step_m)

	return clampf(h, e_spec.basin_floor_depth, e_spec.ridge_cap_height)


static func compute_elevation_gradient_xz(
	world_x: float,
	world_z: float,
	step_m: float,
	e_spec: ElevationProfileSpec,
	bank: Stage2FieldBank
) -> Vector2:
	var eps := clampf(step_m * 0.5, 0.15, 4.0)
	var h_xn := sample_elevation_height(world_x - eps, world_z, e_spec, bank)
	var h_xp := sample_elevation_height(world_x + eps, world_z, e_spec, bank)
	var h_zn := sample_elevation_height(world_x, world_z - eps, e_spec, bank)
	var h_zp := sample_elevation_height(world_x, world_z + eps, e_spec, bank)
	var inv_two_eps := 1.0 / (2.0 * eps)
	return Vector2((h_xp - h_xn) * inv_two_eps, (h_zp - h_zn) * inv_two_eps)


static func compute_elevation_curvature(
	world_x: float,
	world_z: float,
	center_h: float,
	step_m: float,
	e_spec: ElevationProfileSpec,
	bank: Stage2FieldBank
) -> float:
	var eps := clampf(step_m * 0.75, 0.25, 4.0)
	var h_l := sample_elevation_height(world_x - eps, world_z, e_spec, bank)
	var h_r := sample_elevation_height(world_x + eps, world_z, e_spec, bank)
	var h_d := sample_elevation_height(world_x, world_z - eps, e_spec, bank)
	var h_u := sample_elevation_height(world_x, world_z + eps, e_spec, bank)
	var avg_neighbors := (h_l + h_r + h_d + h_u) * 0.25
	var denom := maxf(eps * eps, 0.04)
	return clampf((avg_neighbors - center_h) / denom * -0.5, -2.5, 2.5)


static func sample_elevation_point(
	world_x: float,
	world_z: float,
	sample_step_m: float,
	e_spec: ElevationProfileSpec,
	bank: Stage2FieldBank
) -> ElevationSample:
	var sample := ElevationSample.new()
	var h := sample_elevation_height(world_x, world_z, e_spec, bank)
	var grad := compute_elevation_gradient_xz(world_x, world_z, sample_step_m, e_spec, bank)
	var nrm := Vector3(-grad.x, 1.0, -grad.y).normalized()
	var curv := compute_elevation_curvature(world_x, world_z, h, sample_step_m, e_spec, bank)
	var pocket_w := compute_flat_pocket_weight(world_x, world_z, e_spec, bank)

	var slope_val := 1.0 - clampf(nrm.y, 0.0, 1.0)
	var slope_deg := rad_to_deg(acos(clampf(nrm.y, -1.0, 1.0)))
	var flat_factor := 1.0 - _smootherstep(0.03, 0.22, slope_val)

	sample.world_pos = Vector3(world_x, h, world_z)
	sample.height = h
	sample.normal = nrm
	sample.gradient_xz = grad
	sample.slope = slope_val
	sample.slope_degrees = slope_deg
	sample.curvature = curv
	sample.aspect_rad = atan2(grad.y, grad.x)
	sample.flat_pocket_weight = pocket_w
	sample.clearing_score = clampf(pocket_w * 0.65 + flat_factor * 0.35, 0.0, 1.0)
	return sample


static func world_to_chunk_coord(world_pos: Vector3, chunk_size_m: float) -> Vector2i:
	var size := clampf(chunk_size_m, MIN_CHUNK_SIZE_M, MAX_CHUNK_SIZE_M)
	return Vector2i(floori(world_pos.x / size), floori(world_pos.z / size))


static func chunk_origin_xz(chunk_coord: Vector2i, chunk_size_m: float) -> Vector2:
	var size := clampf(chunk_size_m, MIN_CHUNK_SIZE_M, MAX_CHUNK_SIZE_M)
	return Vector2(float(chunk_coord.x) * size, float(chunk_coord.y) * size)


static func compute_recommended_subdivisions(
	chunk_coord: Vector2i,
	e_spec: ElevationProfileSpec,
	chunk_size_m: float,
	base_subdivisions: int,
	viewer_world_pos: Vector3 = Vector3.INF
) -> int:
	var max_segs := clampi(base_subdivisions, MIN_SUBDIVISIONS, MAX_SUBDIVISIONS)
	if e_spec == null or not e_spec.enable_distance_lod or not viewer_world_pos.is_finite():
		return max_segs

	var size := clampf(chunk_size_m, MIN_CHUNK_SIZE_M, MAX_CHUNK_SIZE_M)
	var center_x := (float(chunk_coord.x) + 0.5) * size
	var center_z := (float(chunk_coord.y) + 0.5) * size
	var dist_xz := Vector2(viewer_world_pos.x - center_x, viewer_world_pos.z - center_z).length()

	var near_d := maxf(e_spec.lod_near_distance_m, 1.0)
	var far_d := maxf(e_spec.lod_far_distance_m, near_d + 1.0)
	var t := _smootherstep(near_d, far_d, dist_xz)

	var min_segs := clampi(e_spec.lod_min_subdivisions, MIN_SUBDIVISIONS, max_segs)
	var float_segs := lerpf(float(max_segs), float(min_segs), t)
	var snapped := maxi(MIN_SUBDIVISIONS, int(round(float_segs * 0.5)) * 2)
	return clampi(snapped, min_segs, max_segs)


# ---------------------------------------------------------------------------
# STAGE 2 PRIMARY MATERIAL WEIGHT & TONE VARIANT EVALUATION
# ---------------------------------------------------------------------------

static func compute_sun_shade_factor(
	elev: ElevationSample,
	n_grass_macro: float,
	spec: Stage2MaterialSpec
) -> float:
	var horiz_normal := Vector2(elev.normal.x, elev.normal.z)
	var slope_sun_dot := horiz_normal.dot(spec.sun_direction_xz) * clampf(elev.slope * spec.sun_slope_gain, 0.0, 1.0)
	var hollow_shade := clampf(-elev.curvature * spec.hollow_shade_gain, -0.45, 0.25)
	var patch_shade := (n_grass_macro - 0.5) * spec.patch_shade_gain
	return clampf(slope_sun_dot + hollow_shade + patch_shade, -1.0, 1.0)


static func compute_raw_stone_score(
	elev: ElevationSample,
	rock_vein: float,
	n_soil_micro: float,
	rel_height: float,
	spec: Stage2MaterialSpec
) -> float:
	var crest_boost := _smoothstep(0.02, 0.35, elev.curvature)
	var driver := (
		elev.slope
		+ rock_vein * spec.stone_vein_weight * 0.65
		+ crest_boost * spec.stone_crest_weight * 0.55
		+ (rel_height - 0.5) * spec.stone_elevation_bias
		+ (n_soil_micro - 0.5) * 0.08
	)
	var low_edge := spec.stone_slope_threshold - spec.stone_slope_band * 0.55
	var high_edge := spec.stone_slope_threshold + spec.stone_slope_band * 0.65
	return _smootherstep(low_edge, high_edge, driver)


static func compute_raw_soil_score(
	elev: ElevationSample,
	n_grass_macro: float,
	n_grass_micro: float,
	n_soil_macro: float,
	n_soil_micro: float,
	stone_raw: float,
	spec: Stage2MaterialSpec
) -> Dictionary:
	var thin_grass_signal := 1.0 - _smootherstep(0.15, 0.85, n_grass_macro * 0.72 + n_grass_micro * 0.28)
	var slope_soil_signal := _smoothstep(0.08, 0.46, elev.slope)
	var dip_soil_signal := clampf(-elev.curvature * 0.35, 0.0, 0.55)
	var pocket_damp := 1.0 - elev.flat_pocket_weight * spec.soil_pocket_dampen

	var driver := (
		thin_grass_signal * spec.soil_patch_weight
		+ slope_soil_signal * spec.soil_slope_weight
		+ dip_soil_signal * spec.soil_hollow_weight
		+ (n_soil_macro - 0.5) * 0.22
		+ (n_soil_micro - 0.5) * 0.12
	) * pocket_damp

	var low_edge := spec.soil_exposure_threshold - spec.soil_exposure_band * 0.5
	var high_edge := spec.soil_exposure_threshold + spec.soil_exposure_band * 0.5
	var score := _smootherstep(low_edge, high_edge, driver) * (1.0 - stone_raw * 0.78)
	return {
		"driver": clampf(driver, 0.0, 1.0),
		"score": clampf(score, 0.0, 1.0),
	}


static func compute_raw_grass_score(
	elev: ElevationSample,
	n_grass_macro: float,
	n_grass_micro: float,
	soil_raw: float,
	stone_raw: float,
	spec: Stage2MaterialSpec
) -> float:
	var non_grass := maxf(stone_raw * 0.92, soil_raw * 0.82)
	var patch_mod := (
		(n_grass_macro - 0.5) * spec.grass_patch_contrast
		+ (n_grass_micro - 0.5) * spec.grass_micro_contrast
	)
	var steep_penalty := elev.slope * spec.grass_thin_on_steep_slope
	var floor_w := spec.grass_min_floor_weight if stone_raw < 0.75 else 0.0
	return clampf(
		(spec.grass_base_coverage + patch_mod - steep_penalty) * (1.0 - non_grass * 0.72),
		floor_w,
		1.0
	)


static func classify_grass_variant(sun_shade: float, spec: Stage2MaterialSpec) -> StringName:
	if sun_shade >= spec.grass_sun_threshold:
		return GRASS_VARIANT_SUNLIT
	if sun_shade <= spec.grass_shade_threshold:
		return GRASS_VARIANT_SHADED
	return GRASS_VARIANT_MAIN


static func classify_soil_variant(soil_driver: float, n_soil_macro: float, n_soil_micro: float) -> StringName:
	var mix_val := n_soil_macro * 0.65 + n_soil_micro * 0.35
	if soil_driver >= 0.72 or mix_val <= 0.28:
		return SOIL_VARIANT_DEEP
	if mix_val >= 0.68:
		return SOIL_VARIANT_WARM
	return SOIL_VARIANT_MAIN


static func classify_stone_variant(rock_vein: float, n_soil_macro: float) -> StringName:
	var mix_val := rock_vein * 0.55 + n_soil_macro * 0.45
	if mix_val <= 0.30:
		return STONE_VARIANT_DARK
	if mix_val >= 0.70:
		return STONE_VARIANT_LIGHT
	return STONE_VARIANT_MAIN


static func sample_primary_point(
	world_x: float,
	world_z: float,
	sample_step_m: float,
	spec: Stage2MaterialSpec,
	bank: Stage2FieldBank
) -> PrimarySurfaceSample:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	var active_bank := bank if bank != null else Stage2FieldBank.new(active_spec)
	var e_spec := active_spec.ensure_elevation_spec()

	var elev := sample_elevation_point(world_x, world_z, sample_step_m, e_spec, active_bank)

	var warp_dist := active_spec.transition_warp_dist_m
	var warp_x := active_bank.transition_warp_noise.get_noise_2d(world_x, world_z) * warp_dist
	var warp_z := active_bank.transition_warp_noise.get_noise_2d(world_x + 97.0, world_z - 53.0) * warp_dist
	var wx := world_x + warp_x
	var wz := world_z + warp_z

	var n_grass_macro := _norm01(active_bank.grass_patch_noise.get_noise_2d(wx, wz))
	var n_grass_micro := _norm01(active_bank.grass_micro_noise.get_noise_2d(world_x, world_z))
	var n_soil_macro := _norm01(active_bank.soil_patch_noise.get_noise_2d(wx + 31.0, wz - 19.0))
	var n_soil_micro := _norm01(active_bank.soil_detail_noise.get_noise_2d(world_x, world_z))
	var n_rock := _norm01(active_bank.rock_vein_noise.get_noise_2d(wx, wz))

	var sun_shade := compute_sun_shade_factor(elev, n_grass_macro, active_spec)
	var rock_vein := _smootherstep(
		active_spec.stone_vein_low_edge,
		active_spec.stone_vein_high_edge,
		n_rock
	)
	var span_h := maxf(e_spec.ridge_cap_height - e_spec.basin_floor_depth, 0.01)
	var rel_h := clampf((elev.height - e_spec.basin_floor_depth) / span_h, 0.0, 1.0)

	var stone_raw := compute_raw_stone_score(elev, rock_vein, n_soil_micro, rel_h, active_spec)
	var soil_info := compute_raw_soil_score(
		elev,
		n_grass_macro,
		n_grass_micro,
		n_soil_macro,
		n_soil_micro,
		stone_raw,
		active_spec
	)
	var soil_raw := float(soil_info["score"])
	var soil_driver := float(soil_info["driver"])
	var grass_raw := compute_raw_grass_score(
		elev,
		n_grass_macro,
		n_grass_micro,
		soil_raw,
		stone_raw,
		active_spec
	)

	var total := grass_raw + soil_raw + stone_raw
	if total <= 0.00001:
		grass_raw = 1.0
		soil_raw = 0.0
		stone_raw = 0.0
		total = 1.0

	var out := PrimarySurfaceSample.new()
	out.elevation = elev
	out.grass_weight = grass_raw / total
	out.fertile_soil_weight = soil_raw / total
	out.exposed_stone_weight = stone_raw / total
	out.sun_shade_factor = sun_shade
	out.soil_wear_factor = soil_driver
	out.rock_vein_factor = rock_vein

	out.grass_coverage_hint = clampf(
		out.grass_weight * (0.65 + 0.35 * n_grass_macro) * (1.0 - out.exposed_stone_weight * 0.85),
		0.0,
		1.0
	)

	out.grass_shade_variant = classify_grass_variant(sun_shade, active_spec)
	out.soil_tone_variant = classify_soil_variant(soil_driver, n_soil_macro, n_soil_micro)
	out.stone_tone_variant = classify_stone_variant(rock_vein, n_soil_macro)

	return out


static func sample_primary_world_pos(
	world_pos: Vector3,
	sample_step_m: float = 1.0,
	spec: Stage2MaterialSpec = null,
	bank: Stage2FieldBank = null
) -> PrimarySurfaceSample:
	return sample_primary_point(world_pos.x, world_pos.z, sample_step_m, spec, bank)


static func sample_primary_line(
	start_xz: Vector2,
	end_xz: Vector2,
	steps: int,
	spec: Stage2MaterialSpec = null,
	bank: Stage2FieldBank = null
) -> Array[PrimarySurfaceSample]:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var active_bank := bank if bank != null else Stage2FieldBank.new(active_spec)

	var count := maxi(steps, 1)
	var dist := start_xz.distance_to(end_xz)
	var step_m := maxf(dist / float(count), 0.25)

	var results: Array[PrimarySurfaceSample] = []
	results.resize(count + 1)
	for i in range(count + 1):
		var t := float(i) / float(count)
		var pt := start_xz.lerp(end_xz, t)
		results[i] = sample_primary_point(pt.x, pt.y, step_m, active_spec, active_bank)
	return results


# ---------------------------------------------------------------------------
# GRID BAKING, BILINEAR INTERPOLATION, SPLATMAP & SEAM DIAGNOSTICS
# ---------------------------------------------------------------------------

static func bake_primary_weight_grid(
	origin_xz: Vector2,
	cell_size_m: float,
	cols: int,
	rows: int,
	spec: Stage2MaterialSpec = null,
	bank: Stage2FieldBank = null
) -> Dictionary:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var active_bank := bank if bank != null else Stage2FieldBank.new(active_spec)

	var c_cnt := maxi(cols, 2)
	var r_cnt := maxi(rows, 2)
	var step := maxf(cell_size_m, 0.25)
	var total := c_cnt * r_cnt

	var heights := PackedFloat32Array()
	var grass_w := PackedFloat32Array()
	var soil_w := PackedFloat32Array()
	var stone_w := PackedFloat32Array()
	var shade_f := PackedFloat32Array()
	var cov_h := PackedFloat32Array()

	heights.resize(total)
	grass_w.resize(total)
	soil_w.resize(total)
	stone_w.resize(total)
	shade_f.resize(total)
	cov_h.resize(total)

	for r in range(r_cnt):
		var wz := origin_xz.y + float(r) * step
		var row_off := r * c_cnt
		for c in range(c_cnt):
			var wx := origin_xz.x + float(c) * step
			var s := sample_primary_point(wx, wz, step, active_spec, active_bank)
			var idx := row_off + c
			heights[idx] = s.elevation.height
			grass_w[idx] = s.grass_weight
			soil_w[idx] = s.fertile_soil_weight
			stone_w[idx] = s.exposed_stone_weight
			shade_f[idx] = s.sun_shade_factor
			cov_h[idx] = s.grass_coverage_hint

	return {
		"cols": c_cnt,
		"rows": r_cnt,
		"cell_size_m": step,
		"heights": heights,
		"grass": grass_w,
		"fertile_soil": soil_w,
		"exposed_stone": stone_w,
		"sun_shade": shade_f,
		"grass_coverage": cov_h,
	}


static func bake_chunk_weight_grid(
	chunk_coord: Vector2i,
	subdivisions: int = 32,
	spec: Stage2MaterialSpec = null,
	chunk_size_override_m: float = -1.0,
	bank: Stage2FieldBank = null
) -> Dictionary:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var e_spec := active_spec.ensure_elevation_spec()
	var size_m := clampf(
		chunk_size_override_m if chunk_size_override_m > 0.0 else e_spec.default_chunk_size_m,
		MIN_CHUNK_SIZE_M,
		MAX_CHUNK_SIZE_M
	)
	var segs := clampi(subdivisions, MIN_SUBDIVISIONS, MAX_SUBDIVISIONS)
	var step := size_m / float(segs)
	var origin := chunk_origin_xz(chunk_coord, size_m)
	return bake_primary_weight_grid(origin, step, segs + 1, segs + 1, active_spec, bank)


static func sample_array_bilinear(
	arr: PackedFloat32Array,
	cols: int,
	rows: int,
	u_idx: float,
	v_idx: float
) -> float:
	if arr.is_empty() or cols < 2 or rows < 2:
		return 0.0
	var cu := clampf(u_idx, 0.0, float(cols - 1))
	var rv := clampf(v_idx, 0.0, float(rows - 1))
	var c0 := mini(int(floor(cu)), cols - 2)
	var r0 := mini(int(floor(rv)), rows - 2)
	var tx := cu - float(c0)
	var ty := rv - float(r0)

	var h00 := arr[r0 * cols + c0]
	var h10 := arr[r0 * cols + c0 + 1]
	var h01 := arr[(r0 + 1) * cols + c0]
	var h11 := arr[(r0 + 1) * cols + c0 + 1]

	return lerpf(lerpf(h00, h10, tx), lerpf(h01, h11, tx), ty)


static func sample_baked_grid_world(
	grid: Dictionary,
	origin_xz: Vector2,
	world_x: float,
	world_z: float
) -> Dictionary:
	var cols := int(grid.get("cols", 0))
	var rows := int(grid.get("rows", 0))
	var step := float(grid.get("cell_size_m", 1.0))
	if cols < 2 or rows < 2 or step <= 0.0001:
		return {
			"height": 0.0,
			"grass": 1.0,
			"fertile_soil": 0.0,
			"exposed_stone": 0.0,
			"sun_shade": 0.0,
			"grass_coverage": 0.85,
		}

	var u := (world_x - origin_xz.x) / step
	var v := (world_z - origin_xz.y) / step

	var h := sample_array_bilinear(grid.get("heights", PackedFloat32Array()), cols, rows, u, v)
	var g := sample_array_bilinear(grid.get("grass", PackedFloat32Array()), cols, rows, u, v)
	var s := sample_array_bilinear(grid.get("fertile_soil", PackedFloat32Array()), cols, rows, u, v)
	var r := sample_array_bilinear(grid.get("exposed_stone", PackedFloat32Array()), cols, rows, u, v)
	var sh := sample_array_bilinear(grid.get("sun_shade", PackedFloat32Array()), cols, rows, u, v)
	var cov := sample_array_bilinear(grid.get("grass_coverage", PackedFloat32Array()), cols, rows, u, v)

	var sum := maxf(g + s + r, 0.0001)
	return {
		"height": h,
		"grass": g / sum,
		"fertile_soil": s / sum,
		"exposed_stone": r / sum,
		"sun_shade": sh,
		"grass_coverage": cov,
	}


static func bake_primary_splat_image_rgba8(
	origin_xz: Vector2,
	cell_size_m: float,
	width: int,
	height: int,
	spec: Stage2MaterialSpec = null,
	bank: Stage2FieldBank = null
) -> Image:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var active_bank := bank if bank != null else Stage2FieldBank.new(active_spec)

	var w := clampi(width, 2, 2048)
	var h_px := clampi(height, 2, 2048)
	var step := maxf(cell_size_m, 0.25)

	var img := Image.create_empty(w, h_px, false, Image.FORMAT_RGBA8)
	for py in range(h_px):
		var wz := origin_xz.y + float(py) * step
		for px in range(w):
			var wx := origin_xz.x + float(px) * step
			var s := sample_primary_point(wx, wz, step, active_spec, active_bank)
			img.set_pixel(px, py, Color(
				s.grass_weight,
				s.fertile_soil_weight,
				s.exposed_stone_weight,
				s.grass_coverage_hint
			))
	return img


static func bake_primary_albedo_preview_rgba8(
	origin_xz: Vector2,
	cell_size_m: float,
	width: int,
	height: int,
	spec: Stage2MaterialSpec = null,
	bank: Stage2FieldBank = null
) -> Image:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var active_bank := bank if bank != null else Stage2FieldBank.new(active_spec)

	var w := clampi(width, 2, 2048)
	var h_px := clampi(height, 2, 2048)
	var step := maxf(cell_size_m, 0.25)

	var img := Image.create_empty(w, h_px, false, Image.FORMAT_RGBA8)
	for py in range(h_px):
		var wz := origin_xz.y + float(py) * step
		for px in range(w):
			var wx := origin_xz.x + float(px) * step
			var s := sample_primary_point(wx, wz, step, active_spec, active_bank)
			img.set_pixel(px, py, s.preview_albedo_color(active_spec))
	return img


static func check_chunk_edge_seam(
	chunk_a: Vector2i,
	chunk_b: Vector2i,
	spec: Stage2MaterialSpec = null,
	chunk_size_override_m: float = -1.0,
	check_samples: int = 16
) -> SeamCheckReport:
	var report := SeamCheckReport.new()
	report.chunk_a = chunk_a
	report.chunk_b = chunk_b

	var delta := chunk_b - chunk_a
	if absi(delta.x) + absi(delta.y) != 1:
		report.are_adjacent = false
		return report

	report.are_adjacent = true
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var e_spec := active_spec.ensure_elevation_spec()
	var bank := Stage2FieldBank.new(active_spec)

	var size_m := clampf(
		chunk_size_override_m if chunk_size_override_m > 0.0 else e_spec.default_chunk_size_m,
		MIN_CHUNK_SIZE_M,
		MAX_CHUNK_SIZE_M
	)
	var n := maxi(check_samples, 2)
	var step_m := size_m / float(n)

	var max_h := 0.0
	var max_g := 0.0
	var max_s := 0.0
	var max_st := 0.0
	var max_ang := 0.0

	var origin_a := chunk_origin_xz(chunk_a, size_m)
	var origin_b := chunk_origin_xz(chunk_b, size_m)

	for i in range(n + 1):
		var frac := float(i) / float(n)
		var pos_a: Vector2
		var pos_b: Vector2
		if delta.x != 0:
			var edge_a_x := origin_a.x + (size_m if delta.x > 0 else 0.0)
			var edge_b_x := origin_b.x + (0.0 if delta.x > 0 else size_m)
			pos_a = Vector2(edge_a_x, origin_a.y + frac * size_m)
			pos_b = Vector2(edge_b_x, origin_b.y + frac * size_m)
		else:
			var edge_a_z := origin_a.y + (size_m if delta.y > 0 else 0.0)
			var edge_b_z := origin_b.y + (0.0 if delta.y > 0 else size_m)
			pos_a = Vector2(origin_a.x + frac * size_m, edge_a_z)
			pos_b = Vector2(origin_b.x + frac * size_m, edge_b_z)

		var sa := sample_primary_point(pos_a.x, pos_a.y, step_m, active_spec, bank)
		var sb := sample_primary_point(pos_b.x, pos_b.y, step_m, active_spec, bank)

		max_h = maxf(max_h, absf(sa.elevation.height - sb.elevation.height))
		max_g = maxf(max_g, absf(sa.grass_weight - sb.grass_weight))
		max_s = maxf(max_s, absf(sa.fertile_soil_weight - sb.fertile_soil_weight))
		max_st = maxf(max_st, absf(sa.exposed_stone_weight - sb.exposed_stone_weight))
		max_ang = maxf(max_ang, rad_to_deg(sa.elevation.normal.angle_to(sb.elevation.normal)))

	report.samples_checked = n + 1
	report.max_height_delta_m = max_h
	report.max_grass_weight_delta = max_g
	report.max_soil_weight_delta = max_s
	report.max_stone_weight_delta = max_st
	report.max_normal_angle_deg = max_ang
	return report


static func check_grid_seams(
	center_chunk: Vector2i,
	radius_chunks: int,
	spec: Stage2MaterialSpec = null,
	chunk_size_override_m: float = -1.0,
	check_samples: int = 12
) -> Array[SeamCheckReport]:
	var reports: Array[SeamCheckReport] = []
	var r := clampi(radius_chunks, 0, 12)
	for dz in range(-r, r + 1):
		for dx in range(-r, r + 1):
			var c := Vector2i(center_chunk.x + dx, center_chunk.y + dz)
			if dx < r:
				reports.append(check_chunk_edge_seam(
					c,
					Vector2i(c.x + 1, c.y),
					spec,
					chunk_size_override_m,
					check_samples
				))
			if dz < r:
				reports.append(check_chunk_edge_seam(
					c,
					Vector2i(c.x, c.y + 1),
					spec,
					chunk_size_override_m,
					check_samples
				))
	return reports


# ---------------------------------------------------------------------------
# STAGE 2 SHADER MATERIAL, CHUNK MESH & GRID BUILDERS
# ---------------------------------------------------------------------------

static func apply_spec_to_shader_material(mat: ShaderMaterial, spec: Stage2MaterialSpec) -> void:
	if mat == null:
		return
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()

	mat.set_shader_parameter("grass_main_col", _rgb_vec3(active_spec.grass_main_color))
	mat.set_shader_parameter("grass_sun_col", _rgb_vec3(active_spec.grass_sunlit_color))
	mat.set_shader_parameter("grass_shade_col", _rgb_vec3(active_spec.grass_shaded_color))

	mat.set_shader_parameter("fertile_soil_col", _rgb_vec3(active_spec.fertile_soil_color))
	mat.set_shader_parameter("soil_deep_col", _rgb_vec3(active_spec.soil_deep_color))
	mat.set_shader_parameter("soil_warm_col", _rgb_vec3(active_spec.soil_warm_color))

	mat.set_shader_parameter("stone_main_col", _rgb_vec3(active_spec.stone_main_color))
	mat.set_shader_parameter("stone_dark_col", _rgb_vec3(active_spec.stone_dark_color))
	mat.set_shader_parameter("stone_light_col", _rgb_vec3(active_spec.stone_light_color))

	mat.set_shader_parameter("macro_noise_scale", active_spec.grass_patch_noise_freq * active_spec.macro_noise_scale_mult)
	mat.set_shader_parameter("medium_noise_scale", active_spec.soil_noise_freq * active_spec.medium_noise_scale_mult)
	mat.set_shader_parameter("micro_grain_scale", active_spec.micro_grain_scale)
	mat.set_shader_parameter("transition_warp_amp", active_spec.transition_warp_amp)
	mat.set_shader_parameter("micro_warp_amp", active_spec.micro_warp_amp)
	mat.set_shader_parameter("boundary_sharpness", active_spec.boundary_sharpness)

	mat.set_shader_parameter("grass_sun_gain", active_spec.grass_sun_blend_gain)
	mat.set_shader_parameter("grass_shade_gain", active_spec.grass_shade_blend_gain)
	mat.set_shader_parameter("soil_warm_gain", active_spec.soil_warm_blend_gain)
	mat.set_shader_parameter("stone_light_gain", active_spec.stone_light_blend_gain)

	mat.set_shader_parameter("grass_tuft_low_mult", active_spec.grass_tuft_low_mult)
	mat.set_shader_parameter("grass_tuft_high_mult", active_spec.grass_tuft_high_mult)
	mat.set_shader_parameter("soil_grain_low_mult", active_spec.soil_grain_low_mult)
	mat.set_shader_parameter("soil_grain_high_mult", active_spec.soil_grain_high_mult)
	mat.set_shader_parameter("stone_grain_low_mult", active_spec.stone_grain_low_mult)
	mat.set_shader_parameter("stone_grain_high_mult", active_spec.stone_grain_high_mult)

	mat.set_shader_parameter("grass_roughness", active_spec.grass_roughness)
	mat.set_shader_parameter("soil_roughness", active_spec.soil_roughness)
	mat.set_shader_parameter("stone_roughness", active_spec.stone_roughness)
	mat.set_shader_parameter("normal_micro_strength", active_spec.normal_micro_strength)


static func create_stage2_shader_material(spec: Stage2MaterialSpec = null) -> ShaderMaterial:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()

	var shader := Shader.new()
	shader.code = STAGE2_PRIMARY_SHADER

	var mat := ShaderMaterial.new()
	mat.shader = shader
	apply_spec_to_shader_material(mat, active_spec)
	return mat


static func build_stage2_chunk_mesh(
	chunk_coord: Vector2i,
	spec: Stage2MaterialSpec = null,
	chunk_size_override_m: float = -1.0,
	subdivisions_override: int = -1,
	bank: Stage2FieldBank = null,
	viewer_world_pos: Vector3 = Vector3.INF
) -> ArrayMesh:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var e_spec := active_spec.ensure_elevation_spec()
	var active_bank := bank if bank != null else Stage2FieldBank.new(active_spec)

	var size_m := clampf(
		chunk_size_override_m if chunk_size_override_m > 0.0 else e_spec.default_chunk_size_m,
		MIN_CHUNK_SIZE_M,
		MAX_CHUNK_SIZE_M
	)
	var base_segs := clampi(
		subdivisions_override if subdivisions_override > 0 else e_spec.default_subdivisions,
		MIN_SUBDIVISIONS,
		MAX_SUBDIVISIONS
	)
	var segs := compute_recommended_subdivisions(
		chunk_coord,
		e_spec,
		size_m,
		base_segs,
		viewer_world_pos
	)

	var step := size_m / float(segs)
	var origin := chunk_origin_xz(chunk_coord, size_m)
	var verts_per_side := segs + 1

	var samples: Array[PrimarySurfaceSample] = []
	samples.resize(verts_per_side * verts_per_side)

	for z_i in range(verts_per_side):
		var wz := origin.y + float(z_i) * step
		var row_idx := z_i * verts_per_side
		for x_i in range(verts_per_side):
			var wx := origin.x + float(x_i) * step
			samples[row_idx + x_i] = sample_primary_point(wx, wz, step, active_spec, active_bank)

	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)

	for z_i in range(verts_per_side):
		var v_uv := float(z_i) / float(segs)
		var row_idx := z_i * verts_per_side
		for x_i in range(verts_per_side):
			var u_uv := float(x_i) / float(segs)
			var s: PrimarySurfaceSample = samples[row_idx + x_i]
			var el := s.elevation

			st.set_color(Color(
				s.grass_weight,
				s.fertile_soil_weight,
				s.exposed_stone_weight,
				s.grass_coverage_hint
			))
			st.set_uv2(Vector2(s.sun_shade_factor, s.rock_vein_factor))
			st.set_normal(el.normal)
			st.set_uv(Vector2(u_uv, v_uv))
			st.add_vertex(el.world_pos)

	for z_i in range(segs):
		var row_a := z_i * verts_per_side
		var row_b := (z_i + 1) * verts_per_side
		for x_i in range(segs):
			var i0 := row_a + x_i
			var i1 := i0 + 1
			var i2 := row_b + x_i
			var i3 := i2 + 1

			st.add_index(i0)
			st.add_index(i2)
			st.add_index(i1)

			st.add_index(i1)
			st.add_index(i2)
			st.add_index(i3)

	st.generate_tangents()
	return st.commit()


static func build_stage2_chunk(
	chunk_coord: Vector2i,
	spec: Stage2MaterialSpec = null,
	chunk_size_override_m: float = -1.0,
	subdivisions_override: int = -1,
	shared_material: ShaderMaterial = null,
	bank: Stage2FieldBank = null,
	viewer_world_pos: Vector3 = Vector3.INF
) -> MeshInstance3D:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var e_spec := active_spec.ensure_elevation_spec()

	var mesh := build_stage2_chunk_mesh(
		chunk_coord,
		active_spec,
		chunk_size_override_m,
		subdivisions_override,
		bank,
		viewer_world_pos
	)
	var mat := shared_material if shared_material != null else create_stage2_shader_material(active_spec)

	var chunk_node := MeshInstance3D.new()
	chunk_node.name = "%s_%d_%d" % [STAGE2_CHUNK_NAME_PREFIX, chunk_coord.x, chunk_coord.y]
	chunk_node.mesh = mesh
	chunk_node.material_override = mat
	chunk_node.set_meta("stage2_chunk_coord", chunk_coord)
	chunk_node.set_meta("stage2_subarea_id", active_spec.subarea_id)
	chunk_node.set_meta("stage2_active_subdivisions", compute_recommended_subdivisions(
		chunk_coord,
		e_spec,
		clampf(chunk_size_override_m if chunk_size_override_m > 0.0 else e_spec.default_chunk_size_m, MIN_CHUNK_SIZE_M, MAX_CHUNK_SIZE_M),
		clampi(subdivisions_override if subdivisions_override > 0 else e_spec.default_subdivisions, MIN_SUBDIVISIONS, MAX_SUBDIVISIONS),
		viewer_world_pos
	))

	if e_spec.generate_collision and mesh != null:
		chunk_node.create_trimesh_collision()
		for child in chunk_node.get_children():
			if child is StaticBody3D:
				var body := child as StaticBody3D
				body.collision_layer = e_spec.collision_layer
				body.collision_mask = e_spec.collision_mask

	return chunk_node


static func refresh_stage2_chunk_lod(
	chunk_node: MeshInstance3D,
	viewer_world_pos: Vector3,
	spec: Stage2MaterialSpec = null,
	chunk_size_override_m: float = -1.0,
	subdivisions_override: int = -1,
	bank: Stage2FieldBank = null
) -> bool:
	if chunk_node == null or not chunk_node.has_meta("stage2_chunk_coord"):
		return false
	var coord: Vector2i = chunk_node.get_meta("stage2_chunk_coord")
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var e_spec := active_spec.ensure_elevation_spec()
	var size_m := clampf(
		chunk_size_override_m if chunk_size_override_m > 0.0 else e_spec.default_chunk_size_m,
		MIN_CHUNK_SIZE_M,
		MAX_CHUNK_SIZE_M
	)
	var base_segs := clampi(
		subdivisions_override if subdivisions_override > 0 else e_spec.default_subdivisions,
		MIN_SUBDIVISIONS,
		MAX_SUBDIVISIONS
	)
	var target_segs := compute_recommended_subdivisions(
		coord,
		e_spec,
		size_m,
		base_segs,
		viewer_world_pos
	)
	var current_segs := int(chunk_node.get_meta("stage2_active_subdivisions", -1))
	if current_segs == target_segs and chunk_node.mesh != null:
		return false

	chunk_node.mesh = build_stage2_chunk_mesh(
		coord,
		active_spec,
		size_m,
		target_segs,
		bank,
		Vector3.INF
	)
	chunk_node.set_meta("stage2_active_subdivisions", target_segs)

	# Rebuild collision from the replacement mesh as well; otherwise physics keeps
	# colliding against the previous LOD mesh.
	for child in chunk_node.get_children():
		if child is StaticBody3D:
			child.queue_free()
	if e_spec.generate_collision and chunk_node.mesh != null:
		chunk_node.create_trimesh_collision()
		for child in chunk_node.get_children():
			if child is StaticBody3D:
				var body := child as StaticBody3D
				body.collision_layer = e_spec.collision_layer
				body.collision_mask = e_spec.collision_mask
	return true


static func build_stage2_grid(
	parent: Node3D,
	center_chunk: Vector2i,
	radius_chunks: int,
	spec: Stage2MaterialSpec = null,
	chunk_size_override_m: float = -1.0,
	subdivisions_override: int = -1,
	viewer_world_pos: Vector3 = Vector3.INF
) -> Node3D:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var bank := Stage2FieldBank.new(active_spec)
	var shared_mat := create_stage2_shader_material(active_spec)
	var r := clampi(radius_chunks, 0, 16)

	var grid_root := Node3D.new()
	grid_root.name = "%s_%d_%d_r%d" % [STAGE2_GRID_NAME_PREFIX, center_chunk.x, center_chunk.y, r]
	grid_root.set_meta("stage2_center_chunk", center_chunk)
	grid_root.set_meta("stage2_radius_chunks", r)

	for dz in range(-r, r + 1):
		for dx in range(-r, r + 1):
			var coord := Vector2i(center_chunk.x + dx, center_chunk.y + dz)
			var chunk := build_stage2_chunk(
				coord,
				active_spec,
				chunk_size_override_m,
				subdivisions_override,
				shared_mat,
				bank,
				viewer_world_pos
			)
			grid_root.add_child(chunk)

	if parent != null:
		parent.add_child(grid_root)

	return grid_root


static func update_stage2_grid_lod(
	grid_root: Node3D,
	viewer_world_pos: Vector3,
	spec: Stage2MaterialSpec = null,
	chunk_size_override_m: float = -1.0,
	subdivisions_override: int = -1
) -> int:
	if grid_root == null:
		return 0
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var bank := Stage2FieldBank.new(active_spec)
	var rebuilt := 0

	for child in grid_root.get_children():
		if child is MeshInstance3D:
			var mi := child as MeshInstance3D
			if refresh_stage2_chunk_lod(
				mi,
				viewer_world_pos,
				active_spec,
				chunk_size_override_m,
				subdivisions_override,
				bank
			):
				rebuilt += 1
	return rebuilt


# ---------------------------------------------------------------------------
# CHUNK STATISTICS, HISTOGRAMS & DIAGNOSTIC SUMMARIES
# ---------------------------------------------------------------------------

static func analyze_stage2_chunk(
	chunk_coord: Vector2i,
	spec: Stage2MaterialSpec = null,
	chunk_size_override_m: float = -1.0,
	sample_steps: int = 16,
	bank: Stage2FieldBank = null
) -> ChunkPrimaryStats:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var e_spec := active_spec.ensure_elevation_spec()
	var active_bank := bank if bank != null else Stage2FieldBank.new(active_spec)

	var size_m := clampf(
		chunk_size_override_m if chunk_size_override_m > 0.0 else e_spec.default_chunk_size_m,
		MIN_CHUNK_SIZE_M,
		MAX_CHUNK_SIZE_M
	)
	var steps := clampi(sample_steps, 2, 128)
	var step := size_m / float(steps)
	var origin := chunk_origin_xz(chunk_coord, size_m)

	var stats := ChunkPrimaryStats.new()
	stats.chunk_coord = chunk_coord
	stats.min_height = INF
	stats.max_height = -INF

	var sum_h := 0.0
	var sum_grass := 0.0
	var sum_soil := 0.0
	var sum_stone := 0.0
	var sum_cov := 0.0
	var sum_wear := 0.0
	var sum_vein := 0.0

	var max_g := 0.0
	var max_s := 0.0
	var max_st := 0.0

	var trans_count := 0
	var sun_count := 0
	var shade_count := 0
	var neutral_count := 0
	var dom_grass := 0
	var dom_soil := 0
	var dom_stone := 0
	var total := 0

	for z_i in range(steps + 1):
		var wz := origin.y + float(z_i) * step
		for x_i in range(steps + 1):
			var wx := origin.x + float(x_i) * step
			var s := sample_primary_point(wx, wz, step, active_spec, active_bank)
			var el := s.elevation

			stats.min_height = minf(stats.min_height, el.height)
			stats.max_height = maxf(stats.max_height, el.height)
			stats.max_slope_degrees = maxf(stats.max_slope_degrees, el.slope_degrees)

			sum_h += el.height
			sum_grass += s.grass_weight
			sum_soil += s.fertile_soil_weight
			sum_stone += s.exposed_stone_weight
			sum_cov += s.grass_coverage_hint
			sum_wear += s.soil_wear_factor
			sum_vein += s.rock_vein_factor

			max_g = maxf(max_g, s.grass_weight)
			max_s = maxf(max_s, s.fertile_soil_weight)
			max_st = maxf(max_st, s.exposed_stone_weight)

			if s.is_transition_zone(0.15):
				trans_count += 1

			match s.grass_shade_variant:
				GRASS_VARIANT_SUNLIT:
					sun_count += 1
				GRASS_VARIANT_SHADED:
					shade_count += 1
				_:
					neutral_count += 1

			match s.dominant_primary_id():
				DOMINANT_EXPOSED_STONE:
					dom_stone += 1
				DOMINANT_FERTILE_SOIL:
					dom_soil += 1
				_:
					dom_grass += 1

			total += 1

	stats.sample_count = total
	if total > 0:
		var inv := 1.0 / float(total)
		stats.avg_height = sum_h * inv
		stats.avg_grass_weight = sum_grass * inv
		stats.avg_soil_weight = sum_soil * inv
		stats.avg_stone_weight = sum_stone * inv
		stats.max_grass_weight = max_g
		stats.max_soil_weight = max_s
		stats.max_stone_weight = max_st
		stats.avg_grass_coverage = sum_cov * inv
		stats.avg_soil_wear = sum_wear * inv
		stats.avg_rock_vein = sum_vein * inv
		stats.transition_cell_ratio = float(trans_count) * inv
		stats.sunlit_ratio = float(sun_count) * inv
		stats.shaded_ratio = float(shade_count) * inv
		stats.neutral_grass_ratio = float(neutral_count) * inv
		stats.grass_dominant_ratio = float(dom_grass) * inv
		stats.soil_dominant_ratio = float(dom_soil) * inv
		stats.stone_dominant_ratio = float(dom_stone) * inv
	else:
		stats.min_height = 0.0
		stats.max_height = 0.0

	stats.world_bounds_min = Vector3(origin.x, stats.min_height, origin.y)
	stats.world_bounds_max = Vector3(origin.x + size_m, stats.max_height, origin.y + size_m)
	return stats


static func compute_primary_weight_histogram(
	chunk_coord: Vector2i,
	bins: int = 10,
	spec: Stage2MaterialSpec = null,
	chunk_size_override_m: float = -1.0,
	sample_steps: int = 16,
	bank: Stage2FieldBank = null
) -> Dictionary:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var e_spec := active_spec.ensure_elevation_spec()
	var active_bank := bank if bank != null else Stage2FieldBank.new(active_spec)

	var b_cnt := clampi(bins, 2, 64)
	var size_m := clampf(
		chunk_size_override_m if chunk_size_override_m > 0.0 else e_spec.default_chunk_size_m,
		MIN_CHUNK_SIZE_M,
		MAX_CHUNK_SIZE_M
	)
	var steps := clampi(sample_steps, 2, 128)
	var step := size_m / float(steps)
	var origin := chunk_origin_xz(chunk_coord, size_m)

	var g_bins: Array[int] = []
	var s_bins: Array[int] = []
	var r_bins: Array[int] = []
	g_bins.resize(b_cnt)
	s_bins.resize(b_cnt)
	r_bins.resize(b_cnt)
	g_bins.fill(0)
	s_bins.fill(0)
	r_bins.fill(0)

	var total := 0
	for z_i in range(steps + 1):
		var wz := origin.y + float(z_i) * step
		for x_i in range(steps + 1):
			var wx := origin.x + float(x_i) * step
			var pt := sample_primary_point(wx, wz, step, active_spec, active_bank)
			var gi := clampi(int(floor(pt.grass_weight * float(b_cnt))), 0, b_cnt - 1)
			var si := clampi(int(floor(pt.fertile_soil_weight * float(b_cnt))), 0, b_cnt - 1)
			var ri := clampi(int(floor(pt.exposed_stone_weight * float(b_cnt))), 0, b_cnt - 1)
			g_bins[gi] += 1
			s_bins[si] += 1
			r_bins[ri] += 1
			total += 1

	return {
		"bins": b_cnt,
		"total_samples": total,
		"grass": g_bins,
		"fertile_soil": s_bins,
		"exposed_stone": r_bins,
	}


static func format_chunk_stats_summary(stats: ChunkPrimaryStats) -> String:
	if stats == null:
		return "ChunkPrimaryStats(null)"
	return (
		"Chunk(%d, %d) [n=%d] h=[%.2f..%.2f avg=%.2f] slope_max=%.1f deg | "
		+ "avg_w(grass=%.3f, soil=%.3f, stone=%.3f) | "
		+ "dom(grass=%.1f%%, soil=%.1f%%, stone=%.1f%%) | "
		+ "shade(sun=%.1f%%, mid=%.1f%%, shade=%.1f%%) | trans=%.1f%%"
	) % [
		stats.chunk_coord.x,
		stats.chunk_coord.y,
		stats.sample_count,
		stats.min_height,
		stats.max_height,
		stats.avg_height,
		stats.max_slope_degrees,
		stats.avg_grass_weight,
		stats.avg_soil_weight,
		stats.avg_stone_weight,
		stats.grass_dominant_ratio * 100.0,
		stats.soil_dominant_ratio * 100.0,
		stats.stone_dominant_ratio * 100.0,
		stats.sunlit_ratio * 100.0,
		stats.neutral_grass_ratio * 100.0,
		stats.shaded_ratio * 100.0,
		stats.transition_cell_ratio * 100.0,
	]


static func format_seam_report_summary(report: SeamCheckReport) -> String:
	if report == null:
		return "SeamCheckReport(null)"
	if not report.are_adjacent:
		return "Seam(%s <-> %s): non-adjacent" % [str(report.chunk_a), str(report.chunk_b)]
	return (
		"Seam(%s <-> %s) [n=%d, seamless=%s]: dh=%.6fm dw=(g:%.6f, s:%.6f, r:%.6f) dn=%.4f deg"
	) % [
		str(report.chunk_a),
		str(report.chunk_b),
		report.samples_checked,
		str(report.is_seamless()),
		report.max_height_delta_m,
		report.max_grass_weight_delta,
		report.max_soil_weight_delta,
		report.max_stone_weight_delta,
		report.max_normal_angle_deg,
	]


# ---------------------------------------------------------------------------
# EXTENDED VARIANT PROFILES, MULTI-SAMPLE PROBES & SPATIAL QUERIES
# ---------------------------------------------------------------------------

class SubareaTuningProfile:
	var preset_id: StringName = SUBAREA_MEADOW
	var display_name: String = "Elderwild Meadow"
	var grass_coverage_scale: float = 1.0
	var soil_exposure_scale: float = 1.0
	var stone_exposure_scale: float = 1.0
	var warp_amplification: float = 1.0
	var sun_bias_shift: float = 0.0

	func to_dictionary() -> Dictionary:
		return {
			"preset_id": preset_id,
			"display_name": display_name,
			"grass_coverage_scale": grass_coverage_scale,
			"soil_exposure_scale": soil_exposure_scale,
			"stone_exposure_scale": stone_exposure_scale,
			"warp_amplification": warp_amplification,
			"sun_bias_shift": sun_bias_shift,
		}


class AreaPrimarySummary:
	var center_xz: Vector2 = Vector2.ZERO
	var radius_m: float = 0.0
	var sample_count: int = 0
	var mean_grass_weight: float = 0.0
	var mean_soil_weight: float = 0.0
	var mean_stone_weight: float = 0.0
	var mean_grass_coverage: float = 0.0
	var mean_soil_wear: float = 0.0
	var mean_rock_vein: float = 0.0
	var mean_sun_shade: float = 0.0
	var mean_height_m: float = 0.0
	var peak_slope_deg: float = 0.0
	var transition_fraction: float = 0.0
	var dominant_counts: Dictionary = {
		"grass": 0,
		"fertile_soil": 0,
		"exposed_stone": 0,
	}


static func get_subarea_tuning_profile(subarea: StringName) -> SubareaTuningProfile:
	var p := SubareaTuningProfile.new()
	p.preset_id = subarea
	match subarea:
		SUBAREA_WOODLAND_GLADE:
			p.display_name = "Elderwild Woodland Glade"
			p.grass_coverage_scale = 0.90
			p.soil_exposure_scale = 1.15
			p.stone_exposure_scale = 0.85
			p.warp_amplification = 1.10
			p.sun_bias_shift = -0.10
		SUBAREA_ROCKY_RIDGE:
			p.display_name = "Elderwild Rocky Ridge"
			p.grass_coverage_scale = 0.78
			p.soil_exposure_scale = 1.05
			p.stone_exposure_scale = 1.35
			p.warp_amplification = 1.15
			p.sun_bias_shift = 0.08
		SUBAREA_WORN_BANK:
			p.display_name = "Elderwild Worn Bank"
			p.grass_coverage_scale = 0.85
			p.soil_exposure_scale = 1.25
			p.stone_exposure_scale = 0.95
			p.warp_amplification = 1.05
			p.sun_bias_shift = 0.0
		SUBAREA_SUNLIT_DOWNS:
			p.display_name = "Elderwild Sunlit Downs"
			p.grass_coverage_scale = 1.05
			p.soil_exposure_scale = 0.88
			p.stone_exposure_scale = 0.92
			p.warp_amplification = 0.95
			p.sun_bias_shift = 0.22
		SUBAREA_SHADED_HOLLOWS:
			p.display_name = "Elderwild Shaded Hollows"
			p.grass_coverage_scale = 0.88
			p.soil_exposure_scale = 1.18
			p.stone_exposure_scale = 0.82
			p.warp_amplification = 1.08
			p.sun_bias_shift = -0.24
		SUBAREA_MOSSY_TERRACES:
			p.display_name = "Elderwild Mossy Terraces"
			p.grass_coverage_scale = 0.98
			p.soil_exposure_scale = 0.96
			p.stone_exposure_scale = 1.12
			p.warp_amplification = 1.0
			p.sun_bias_shift = 0.04
		SUBAREA_BASIN_FLOOR:
			p.display_name = "Elderwild Basin Floor"
			p.grass_coverage_scale = 0.95
			p.soil_exposure_scale = 1.20
			p.stone_exposure_scale = 0.72
			p.warp_amplification = 1.12
			p.sun_bias_shift = -0.14
		_:
			p.preset_id = SUBAREA_MEADOW
			p.display_name = "Elderwild Meadow"
	return p


static func sample_radial_area(
	center_xz: Vector2,
	radius_m: float,
	rings: int = 3,
	sectors: int = 12,
	spec: Stage2MaterialSpec = null,
	bank: Stage2FieldBank = null
) -> AreaPrimarySummary:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var active_bank := bank if bank != null else Stage2FieldBank.new(active_spec)

	var r_m := maxf(radius_m, 0.5)
	var n_rings := clampi(rings, 1, 32)
	var n_sec := clampi(sectors, 4, 128)
	var step_est := maxf((r_m / float(n_rings)), 0.25)

	var summary := AreaPrimarySummary.new()
	summary.center_xz = center_xz
	summary.radius_m = r_m

	var pts: Array[Vector2] = [center_xz]
	for ring_i in range(1, n_rings + 1):
		var rad := r_m * (float(ring_i) / float(n_rings))
		for sec_i in range(n_sec):
			var ang := TAU * (float(sec_i) / float(n_sec))
			pts.append(center_xz + Vector2(cos(ang), sin(ang)) * rad)

	var sum_g := 0.0
	var sum_s := 0.0
	var sum_r := 0.0
	var sum_cov := 0.0
	var sum_wear := 0.0
	var sum_vein := 0.0
	var sum_shade := 0.0
	var sum_h := 0.0
	var trans_cnt := 0
	var dom_g := 0
	var dom_s := 0
	var dom_r := 0

	for p in pts:
		var sample := sample_primary_point(p.x, p.y, step_est, active_spec, active_bank)
		sum_g += sample.grass_weight
		sum_s += sample.fertile_soil_weight
		sum_r += sample.exposed_stone_weight
		sum_cov += sample.grass_coverage_hint
		sum_wear += sample.soil_wear_factor
		sum_vein += sample.rock_vein_factor
		sum_shade += sample.sun_shade_factor
		sum_h += sample.elevation.height
		summary.peak_slope_deg = maxf(summary.peak_slope_deg, sample.elevation.slope_degrees)
		if sample.is_transition_zone(0.15):
			trans_cnt += 1
		match sample.dominant_primary_id():
			DOMINANT_EXPOSED_STONE:
				dom_r += 1
			DOMINANT_FERTILE_SOIL:
				dom_s += 1
			_:
				dom_g += 1

	var total := pts.size()
	summary.sample_count = total
	if total > 0:
		var inv := 1.0 / float(total)
		summary.mean_grass_weight = sum_g * inv
		summary.mean_soil_weight = sum_s * inv
		summary.mean_stone_weight = sum_r * inv
		summary.mean_grass_coverage = sum_cov * inv
		summary.mean_soil_wear = sum_wear * inv
		summary.mean_rock_vein = sum_vein * inv
		summary.mean_sun_shade = sum_shade * inv
		summary.mean_height_m = sum_h * inv
		summary.transition_fraction = float(trans_cnt) * inv

	summary.dominant_counts = {
		"grass": dom_g,
		"fertile_soil": dom_s,
		"exposed_stone": dom_r,
	}
	return summary


static func sample_patch_neighborhood(
	world_x: float,
	world_z: float,
	half_extent_m: float = 2.0,
	grid_pts: int = 3,
	spec: Stage2MaterialSpec = null,
	bank: Stage2FieldBank = null
) -> Array[PrimarySurfaceSample]:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var active_bank := bank if bank != null else Stage2FieldBank.new(active_spec)

	var n := clampi(grid_pts, 1, 17)
	var span := maxf(half_extent_m, 0.25)
	var step_m := (span * 2.0) / float(maxi(n - 1, 1))
	var out: Array[PrimarySurfaceSample] = []
	out.resize(n * n)

	for gz in range(n):
		var frac_z := 0.0 if n == 1 else (float(gz) / float(n - 1)) * 2.0 - 1.0
		var wz := world_z + frac_z * span
		for gx in range(n):
			var frac_x := 0.0 if n == 1 else (float(gx) / float(n - 1)) * 2.0 - 1.0
			var wx := world_x + frac_x * span
			out[gz * n + gx] = sample_primary_point(wx, wz, step_m, active_spec, active_bank)
	return out


static func find_dominant_material_in_area(
	center_xz: Vector2,
	radius_m: float,
	rings: int = 3,
	sectors: int = 12,
	spec: Stage2MaterialSpec = null,
	bank: Stage2FieldBank = null
) -> StringName:
	var summary := sample_radial_area(center_xz, radius_m, rings, sectors, spec, bank)
	if summary.mean_stone_weight >= summary.mean_grass_weight and summary.mean_stone_weight >= summary.mean_soil_weight:
		return DOMINANT_EXPOSED_STONE
	if summary.mean_soil_weight >= summary.mean_grass_weight and summary.mean_soil_weight >= summary.mean_stone_weight:
		return DOMINANT_FERTILE_SOIL
	return DOMINANT_GRASS


static func compute_primary_gradient_magnitude(
	world_x: float,
	world_z: float,
	delta_m: float = 1.0,
	spec: Stage2MaterialSpec = null,
	bank: Stage2FieldBank = null
) -> Dictionary:
	var active_spec := spec if spec != null else create_elderwild_stage2_spec()
	active_spec.sanitize()
	var active_bank := bank if bank != null else Stage2FieldBank.new(active_spec)

	var d := maxf(delta_m, 0.1)
	var inv_2d := 1.0 / (2.0 * d)

	var sx_n := sample_primary_point(world_x - d, world_z, d, active_spec, active_bank)
	var sx_p := sample_primary_point(world_x + d, world_z, d, active_spec, active_bank)
	var sz_n := sample_primary_point(world_x, world_z - d, d, active_spec, active_bank)
	var sz_p := sample_primary_point(world_x, world_z + d, d, active_spec, active_bank)

	var dg_dx := (sx_p.grass_weight - sx_n.grass_weight) * inv_2d
	var dg_dz := (sz_p.grass_weight - sz_n.grass_weight) * inv_2d
	var ds_dx := (sx_p.fertile_soil_weight - sx_n.fertile_soil_weight) * inv_2d
	var ds_dz := (sz_p.fertile_soil_weight - sz_n.fertile_soil_weight) * inv_2d
	var dr_dx := (sx_p.exposed_stone_weight - sx_n.exposed_stone_weight) * inv_2d
	var dr_dz := (sz_p.exposed_stone_weight - sz_n.exposed_stone_weight) * inv_2d

	return {
		"grass_grad": Vector2(dg_dx, dg_dz).length(),
		"fertile_soil_grad": Vector2(ds_dx, ds_dz).length(),
		"exposed_stone_grad": Vector2(dr_dx, dr_dz).length(),
	}


static func evaluate_multi_seed_stability(
	seeds: Array[int],
	chunk_coord: Vector2i = Vector2i.ZERO,
	subarea: StringName = SUBAREA_MEADOW,
	sample_steps: int = 12
) -> Array[ChunkPrimaryStats]:
	var results: Array[ChunkPrimaryStats] = []
	for s_val in seeds:
		var spec := create_elderwild_stage2_spec(s_val, subarea)
		var bank := Stage2FieldBank.new(spec)
		results.append(analyze_stage2_chunk(chunk_coord, spec, -1.0, sample_steps, bank))
	return results


static func compare_subarea_stats(
	chunk_coord: Vector2i = Vector2i.ZERO,
	world_seed: int = 1001,
	sample_steps: int = 12
) -> Dictionary:
	var out := {}
	for preset in list_subarea_presets():
		var spec := create_elderwild_stage2_spec(world_seed, preset)
		var bank := Stage2FieldBank.new(spec)
		out[preset] = analyze_stage2_chunk(chunk_coord, spec, -1.0, sample_steps, bank)
	return out


static func serialize_spec_dictionary(spec: Stage2MaterialSpec) -> Dictionary:
	var s := spec.duplicate_spec() if spec != null else create_elderwild_stage2_spec()
	s.sanitize()
	var e := s.ensure_elevation_spec()
	return {
		"biome_id": String(s.biome_id),
		"subarea_id": String(s.subarea_id),
		"world_seed": s.world_seed,
		"grass": {
			"main_color": s.grass_main_color.to_html(true),
			"sunlit_color": s.grass_sunlit_color.to_html(true),
			"shaded_color": s.grass_shaded_color.to_html(true),
			"base_coverage": s.grass_base_coverage,
			"patch_noise_freq": s.grass_patch_noise_freq,
			"patch_octaves": s.grass_patch_octaves,
			"patch_contrast": s.grass_patch_contrast,
			"micro_contrast": s.grass_micro_contrast,
			"thin_on_steep_slope": s.grass_thin_on_steep_slope,
			"min_floor_weight": s.grass_min_floor_weight,
			"sun_threshold": s.grass_sun_threshold,
			"shade_threshold": s.grass_shade_threshold,
			"sun_blend_gain": s.grass_sun_blend_gain,
			"shade_blend_gain": s.grass_shade_blend_gain,
			"roughness": s.grass_roughness,
		},
		"fertile_soil": {
			"main_color": s.fertile_soil_color.to_html(true),
			"deep_color": s.soil_deep_color.to_html(true),
			"warm_color": s.soil_warm_color.to_html(true),
			"exposure_threshold": s.soil_exposure_threshold,
			"exposure_band": s.soil_exposure_band,
			"slope_weight": s.soil_slope_weight,
			"patch_weight": s.soil_patch_weight,
			"hollow_weight": s.soil_hollow_weight,
			"pocket_dampen": s.soil_pocket_dampen,
			"noise_freq": s.soil_noise_freq,
			"noise_octaves": s.soil_noise_octaves,
			"warm_blend_gain": s.soil_warm_blend_gain,
			"roughness": s.soil_roughness,
		},
		"exposed_stone": {
			"main_color": s.stone_main_color.to_html(true),
			"dark_color": s.stone_dark_color.to_html(true),
			"light_color": s.stone_light_color.to_html(true),
			"slope_threshold": s.stone_slope_threshold,
			"slope_band": s.stone_slope_band,
			"vein_frequency": s.stone_vein_frequency,
			"vein_octaves": s.stone_vein_octaves,
			"vein_weight": s.stone_vein_weight,
			"crest_weight": s.stone_crest_weight,
			"elevation_bias": s.stone_elevation_bias,
			"light_blend_gain": s.stone_light_blend_gain,
			"roughness": s.stone_roughness,
		},
		"blending": {
			"sun_direction_xz": [s.sun_direction_xz.x, s.sun_direction_xz.y],
			"transition_warp_freq": s.transition_warp_freq,
			"transition_warp_dist_m": s.transition_warp_dist_m,
			"transition_warp_amp": s.transition_warp_amp,
			"micro_warp_amp": s.micro_warp_amp,
			"boundary_sharpness": s.boundary_sharpness,
			"normal_micro_strength": s.normal_micro_strength,
		},
		"elevation": {
			"base_height_scale": e.base_height_scale,
			"hill_layer_scale": e.hill_layer_scale,
			"undulation_layer_scale": e.undulation_layer_scale,
			"ridge_cap_height": e.ridge_cap_height,
			"basin_floor_depth": e.basin_floor_depth,
			"default_chunk_size_m": e.default_chunk_size_m,
			"default_subdivisions": e.default_subdivisions,
		},
	}


static func deserialize_spec_dictionary(data: Dictionary) -> Stage2MaterialSpec:
	var seed_val := int(data.get("world_seed", 1001))
	var sub_str := String(data.get("subarea_id", String(SUBAREA_MEADOW)))
	var spec := create_elderwild_stage2_spec(seed_val, StringName(sub_str))
	spec.biome_id = StringName(String(data.get("biome_id", "elderwild_stage2")))

	var g_dict: Dictionary = data.get("grass", {})
	if not g_dict.is_empty():
		spec.grass_main_color = Color.from_string(String(g_dict.get("main_color", DEFAULT_GRASS_MAIN.to_html(true))), DEFAULT_GRASS_MAIN)
		spec.grass_sunlit_color = Color.from_string(String(g_dict.get("sunlit_color", DEFAULT_GRASS_SUNLIT.to_html(true))), DEFAULT_GRASS_SUNLIT)
		spec.grass_shaded_color = Color.from_string(String(g_dict.get("shaded_color", DEFAULT_GRASS_SHADED.to_html(true))), DEFAULT_GRASS_SHADED)
		spec.grass_base_coverage = float(g_dict.get("base_coverage", spec.grass_base_coverage))
		spec.grass_patch_noise_freq = float(g_dict.get("patch_noise_freq", spec.grass_patch_noise_freq))
		spec.grass_patch_octaves = int(g_dict.get("patch_octaves", spec.grass_patch_octaves))
		spec.grass_patch_contrast = float(g_dict.get("patch_contrast", spec.grass_patch_contrast))
		spec.grass_micro_contrast = float(g_dict.get("micro_contrast", spec.grass_micro_contrast))
		spec.grass_thin_on_steep_slope = float(g_dict.get("thin_on_steep_slope", spec.grass_thin_on_steep_slope))
		spec.grass_min_floor_weight = float(g_dict.get("min_floor_weight", spec.grass_min_floor_weight))
		spec.grass_sun_threshold = float(g_dict.get("sun_threshold", spec.grass_sun_threshold))
		spec.grass_shade_threshold = float(g_dict.get("shade_threshold", spec.grass_shade_threshold))
		spec.grass_sun_blend_gain = float(g_dict.get("sun_blend_gain", spec.grass_sun_blend_gain))
		spec.grass_shade_blend_gain = float(g_dict.get("shade_blend_gain", spec.grass_shade_blend_gain))
		spec.grass_roughness = float(g_dict.get("roughness", spec.grass_roughness))

	var s_dict: Dictionary = data.get("fertile_soil", {})
	if not s_dict.is_empty():
		spec.fertile_soil_color = Color.from_string(String(s_dict.get("main_color", DEFAULT_FERTILE_SOIL.to_html(true))), DEFAULT_FERTILE_SOIL)
		spec.soil_deep_color = Color.from_string(String(s_dict.get("deep_color", DEFAULT_SOIL_DEEP.to_html(true))), DEFAULT_SOIL_DEEP)
		spec.soil_warm_color = Color.from_string(String(s_dict.get("warm_color", DEFAULT_SOIL_WARM.to_html(true))), DEFAULT_SOIL_WARM)
		spec.soil_exposure_threshold = float(s_dict.get("exposure_threshold", spec.soil_exposure_threshold))
		spec.soil_exposure_band = float(s_dict.get("exposure_band", spec.soil_exposure_band))
		spec.soil_slope_weight = float(s_dict.get("slope_weight", spec.soil_slope_weight))
		spec.soil_patch_weight = float(s_dict.get("patch_weight", spec.soil_patch_weight))
		spec.soil_hollow_weight = float(s_dict.get("hollow_weight", spec.soil_hollow_weight))
		spec.soil_pocket_dampen = float(s_dict.get("pocket_dampen", spec.soil_pocket_dampen))
		spec.soil_noise_freq = float(s_dict.get("noise_freq", spec.soil_noise_freq))
		spec.soil_noise_octaves = int(s_dict.get("noise_octaves", spec.soil_noise_octaves))
		spec.soil_warm_blend_gain = float(s_dict.get("warm_blend_gain", spec.soil_warm_blend_gain))
		spec.soil_roughness = float(s_dict.get("roughness", spec.soil_roughness))

	var r_dict: Dictionary = data.get("exposed_stone", {})
	if not r_dict.is_empty():
		spec.stone_main_color = Color.from_string(String(r_dict.get("main_color", DEFAULT_STONE_MAIN.to_html(true))), DEFAULT_STONE_MAIN)
		spec.stone_dark_color = Color.from_string(String(r_dict.get("dark_color", DEFAULT_STONE_DARK.to_html(true))), DEFAULT_STONE_DARK)
		spec.stone_light_color = Color.from_string(String(r_dict.get("light_color", DEFAULT_STONE_LIGHT.to_html(true))), DEFAULT_STONE_LIGHT)
		spec.stone_slope_threshold = float(r_dict.get("slope_threshold", spec.stone_slope_threshold))
		spec.stone_slope_band = float(r_dict.get("slope_band", spec.stone_slope_band))
		spec.stone_vein_frequency = float(r_dict.get("vein_frequency", spec.stone_vein_frequency))
		spec.stone_vein_octaves = int(r_dict.get("vein_octaves", spec.stone_vein_octaves))
		spec.stone_vein_weight = float(r_dict.get("vein_weight", spec.stone_vein_weight))
		spec.stone_crest_weight = float(r_dict.get("crest_weight", spec.stone_crest_weight))
		spec.stone_elevation_bias = float(r_dict.get("elevation_bias", spec.stone_elevation_bias))
		spec.stone_light_blend_gain = float(r_dict.get("light_blend_gain", spec.stone_light_blend_gain))
		spec.stone_roughness = float(r_dict.get("roughness", spec.stone_roughness))

	var b_dict: Dictionary = data.get("blending", {})
	if not b_dict.is_empty():
		var sun_arr: Array = b_dict.get("sun_direction_xz", [spec.sun_direction_xz.x, spec.sun_direction_xz.y])
		if sun_arr.size() >= 2:
			spec.sun_direction_xz = Vector2(float(sun_arr[0]), float(sun_arr[1]))
		spec.transition_warp_freq = float(b_dict.get("transition_warp_freq", spec.transition_warp_freq))
		spec.transition_warp_dist_m = float(b_dict.get("transition_warp_dist_m", spec.transition_warp_dist_m))
		spec.transition_warp_amp = float(b_dict.get("transition_warp_amp", spec.transition_warp_amp))
		spec.micro_warp_amp = float(b_dict.get("micro_warp_amp", spec.micro_warp_amp))
		spec.boundary_sharpness = float(b_dict.get("boundary_sharpness", spec.boundary_sharpness))
		spec.normal_micro_strength = float(b_dict.get("normal_micro_strength", spec.normal_micro_strength))

	var e_dict: Dictionary = data.get("elevation", {})
	if not e_dict.is_empty():
		var e := spec.ensure_elevation_spec()
		e.base_height_scale = float(e_dict.get("base_height_scale", e.base_height_scale))
		e.hill_layer_scale = float(e_dict.get("hill_layer_scale", e.hill_layer_scale))
		e.undulation_layer_scale = float(e_dict.get("undulation_layer_scale", e.undulation_layer_scale))
		e.ridge_cap_height = float(e_dict.get("ridge_cap_height", e.ridge_cap_height))
		e.basin_floor_depth = float(e_dict.get("basin_floor_depth", e.basin_floor_depth))
		e.default_chunk_size_m = float(e_dict.get("default_chunk_size_m", e.default_chunk_size_m))
		e.default_subdivisions = int(e_dict.get("default_subdivisions", e.default_subdivisions))

	spec.sanitize()
	return spec
