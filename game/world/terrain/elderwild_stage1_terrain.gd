extends RefCounted
class_name ElderwildStage1Terrain

## Biome 001 (The Elderwild) — Stage 1: Advanced Base Terrain
##
## Establishes the foundational ground surface and elevation profile for The Elderwild
## in Godot 4 without introducing later-stage ground materials, scatterers, lighting rigs,
## characters, or external world-management dependencies.
##
## Advanced Stage 1 features:
##   - Domain-warped multi-scale elevation (macro swells, rolling hills, local undulations, micro relief)
##   - Controlled shallow dips, gentle rises, and naturally flatter clearing pockets
##   - Analytical-style finite-difference derivatives (gradient, normal, slope, curvature, aspect)
##   - Bilinear/bicubic grid sampling, F32 heightmap image baking, and chunk statistics
##   - Distance/size-aware subdivision selection and adjacent-chunk seam verification

const MIN_CHUNK_SIZE_M := 4.0
const MAX_CHUNK_SIZE_M := 512.0
const MIN_SUBDIVISIONS := 4
const MAX_SUBDIVISIONS := 256
const MIN_HEIGHT_SCALE := 0.1
const MAX_HEIGHT_SCALE := 120.0
const DEFAULT_EPSILON_M := 0.5

const CHUNK_NAME_PREFIX := "Elderwild_Stage1_Chunk"


class Stage1TerrainSpec:
	var biome_id: StringName = &"elderwild_stage1"
	var world_seed: int = 1001

	# Overall elevation envelope (kept gentle and welcoming for Biome 001)
	var base_height_scale: float = 5.2
	var hill_layer_scale: float = 1.75
	var undulation_layer_scale: float = 0.65
	var ridge_cap_height: float = 9.5
	var basin_floor_depth: float = -4.5

	# Domain warping (breaks up straight/grid-aligned noise artifacts naturally)
	var domain_warp_amplitude_m: float = 14.0
	var domain_warp_frequency: float = 0.0042
	var domain_warp_octaves: int = 2

	# Noise frequencies (cycles per world meter)
	var macro_frequency: float = 0.0052
	var hill_frequency: float = 0.0135
	var undulation_frequency: float = 0.0280
	var micro_frequency: float = 0.0550

	# Noise octaves & fractal parameters
	var macro_octaves: int = 3
	var hill_octaves: int = 2
	var undulation_octaves: int = 2
	var micro_octaves: int = 2
	var fractal_lacunarity: float = 2.02
	var fractal_gain: float = 0.48

	# Elevation non-linearity & micro-surface relief
	var macro_power: float = 1.18
	var hill_power: float = 1.08
	var undulation_power: float = 1.0
	var micro_amplitude: float = 0.14

	# Shallow natural dips & gentle raised ground swells
	var dip_depth_m: float = 0.68
	var dip_threshold: float = -0.30
	var dip_softness: float = 0.36
	var gentle_rise_m: float = 0.85
	var rise_threshold_low: float = 0.22
	var rise_threshold_high: float = 0.78

	# Optional subtle terracing (kept near 0.0 for organic continuous slopes)
	var terrace_strength: float = 0.0
	var terrace_step_m: float = 2.0

	# Naturally flatter pockets / potential clearing zones (terrain shape only)
	var flat_pocket_strength: float = 0.35
	var flat_pocket_frequency: float = 0.0085
	var flat_pocket_threshold: float = 0.64
	var flat_pocket_span: float = 0.22

	# Chunk, LOD & mesh generation options
	var default_chunk_size_m: float = 32.0
	var default_subdivisions: int = 32
	var enable_distance_lod: bool = true
	var lod_near_distance_m: float = 48.0
	var lod_far_distance_m: float = 192.0
	var lod_min_subdivisions: int = 12
	var generate_collision: bool = false
	var collision_layer: int = 1
	var collision_mask: int = 1
	var base_surface_tint: Color = Color(0.25, 0.30, 0.21, 1.0)
	var base_roughness: float = 0.90

	func duplicate_spec() -> Stage1TerrainSpec:
		var copy := Stage1TerrainSpec.new()
		copy.biome_id = biome_id
		copy.world_seed = world_seed
		copy.base_height_scale = base_height_scale
		copy.hill_layer_scale = hill_layer_scale
		copy.undulation_layer_scale = undulation_layer_scale
		copy.ridge_cap_height = ridge_cap_height
		copy.basin_floor_depth = basin_floor_depth
		copy.domain_warp_amplitude_m = domain_warp_amplitude_m
		copy.domain_warp_frequency = domain_warp_frequency
		copy.domain_warp_octaves = domain_warp_octaves
		copy.macro_frequency = macro_frequency
		copy.hill_frequency = hill_frequency
		copy.undulation_frequency = undulation_frequency
		copy.micro_frequency = micro_frequency
		copy.macro_octaves = macro_octaves
		copy.hill_octaves = hill_octaves
		copy.undulation_octaves = undulation_octaves
		copy.micro_octaves = micro_octaves
		copy.fractal_lacunarity = fractal_lacunarity
		copy.fractal_gain = fractal_gain
		copy.macro_power = macro_power
		copy.hill_power = hill_power
		copy.undulation_power = undulation_power
		copy.micro_amplitude = micro_amplitude
		copy.dip_depth_m = dip_depth_m
		copy.dip_threshold = dip_threshold
		copy.dip_softness = dip_softness
		copy.gentle_rise_m = gentle_rise_m
		copy.rise_threshold_low = rise_threshold_low
		copy.rise_threshold_high = rise_threshold_high
		copy.terrace_strength = terrace_strength
		copy.terrace_step_m = terrace_step_m
		copy.flat_pocket_strength = flat_pocket_strength
		copy.flat_pocket_frequency = flat_pocket_frequency
		copy.flat_pocket_threshold = flat_pocket_threshold
		copy.flat_pocket_span = flat_pocket_span
		copy.default_chunk_size_m = default_chunk_size_m
		copy.default_subdivisions = default_subdivisions
		copy.enable_distance_lod = enable_distance_lod
		copy.lod_near_distance_m = lod_near_distance_m
		copy.lod_far_distance_m = lod_far_distance_m
		copy.lod_min_subdivisions = lod_min_subdivisions
		copy.generate_collision = generate_collision
		copy.collision_layer = collision_layer
		copy.collision_mask = collision_mask
		copy.base_surface_tint = base_surface_tint
		copy.base_roughness = base_roughness
		return copy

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
		base_roughness = clampf(base_roughness, 0.05, 1.0)


class ElevationSample:
	var world_pos: Vector3 = Vector3.ZERO
	var height: float = 0.0
	var normal: Vector3 = Vector3.UP
	var gradient_xz: Vector2 = Vector2.ZERO # (dh/dx, dh/dz)
	var slope: float = 0.0 # 0.0 = level, 1.0 = vertical wall
	var slope_degrees: float = 0.0
	var curvature: float = 0.0 # Negative = bowl/hollow, positive = ridge/crest
	var aspect_rad: float = 0.0 # Downhill/gradient azimuth in radians [-PI, PI]
	var flat_pocket_weight: float = 0.0 # 0.0 = standard undulation, 1.0 = flatter clearing candidate
	var clearing_score: float = 0.0 # Combines flat pocket weight with low local slope

	func is_gentle_slope(max_degrees: float = 18.0) -> bool:
		return slope_degrees <= max_degrees

	func is_depression(min_negative_curvature: float = -0.05) -> bool:
		return curvature <= min_negative_curvature

	func is_crest(min_positive_curvature: float = 0.05) -> bool:
		return curvature >= min_positive_curvature


class ChunkElevationStats:
	var chunk_coord: Vector2i = Vector2i.ZERO
	var world_bounds_min: Vector3 = Vector3.ZERO
	var world_bounds_max: Vector3 = Vector3.ZERO
	var min_height: float = 0.0
	var max_height: float = 0.0
	var avg_height: float = 0.0
	var height_range: float = 0.0
	var max_slope: float = 0.0
	var avg_slope: float = 0.0
	var max_slope_degrees: float = 0.0
	var avg_flat_pocket_weight: float = 0.0
	var peak_clearing_score: float = 0.0
	var best_clearing_pos: Vector3 = Vector3.ZERO
	var sample_count: int = 0


class SeamCheckReport:
	var chunk_a: Vector2i = Vector2i.ZERO
	var chunk_b: Vector2i = Vector2i.ZERO
	var are_adjacent: bool = false
	var samples_checked: int = 0
	var max_height_delta_m: float = -1.0
	var avg_height_delta_m: float = -1.0
	var max_normal_angle_deg: float = -1.0

	func is_seamless(
		max_allowed_delta_m: float = 0.0001,
		max_allowed_normal_angle_deg: float = 0.5
	) -> bool:
		return (
			are_adjacent
			and max_height_delta_m >= 0.0
			and max_height_delta_m <= max_allowed_delta_m
			and max_normal_angle_deg >= 0.0
			and max_normal_angle_deg <= max_allowed_normal_angle_deg
		)


class Stage1NoiseBank:
	var warp_x_field := FastNoiseLite.new()
	var warp_z_field := FastNoiseLite.new()
	var macro_field := FastNoiseLite.new()
	var hill_field := FastNoiseLite.new()
	var undulation_field := FastNoiseLite.new()
	var micro_field := FastNoiseLite.new()
	var flat_pocket_field := FastNoiseLite.new()

	func _init(spec: Stage1TerrainSpec) -> void:
		var s := spec.duplicate_spec() if spec != null else Stage1TerrainSpec.new()
		s.sanitize()

		_init_field(
			warp_x_field,
			s.world_seed + 41,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			s.domain_warp_frequency,
			s.domain_warp_octaves,
			s.fractal_lacunarity,
			s.fractal_gain
		)
		_init_field(
			warp_z_field,
			s.world_seed + 67,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			s.domain_warp_frequency,
			s.domain_warp_octaves,
			s.fractal_lacunarity,
			s.fractal_gain
		)
		_init_field(
			macro_field,
			s.world_seed + 101,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			s.macro_frequency,
			s.macro_octaves,
			s.fractal_lacunarity,
			s.fractal_gain
		)
		_init_field(
			hill_field,
			s.world_seed + 211,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			s.hill_frequency,
			s.hill_octaves,
			s.fractal_lacunarity,
			s.fractal_gain
		)
		_init_field(
			undulation_field,
			s.world_seed + 307,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			s.undulation_frequency,
			s.undulation_octaves,
			s.fractal_lacunarity,
			s.fractal_gain
		)
		_init_field(
			micro_field,
			s.world_seed + 409,
			FastNoiseLite.TYPE_PERLIN,
			s.micro_frequency,
			s.micro_octaves,
			s.fractal_lacunarity * 1.03,
			s.fractal_gain * 0.95
		)
		_init_field(
			flat_pocket_field,
			s.world_seed + 521,
			FastNoiseLite.TYPE_SIMPLEX_SMOOTH,
			s.flat_pocket_frequency,
			2,
			2.0,
			0.5
		)

	static func _init_field(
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
		noise.frequency = p_freq
		noise.fractal_octaves = p_octaves
		noise.fractal_lacunarity = p_lacunarity
		noise.fractal_gain = p_gain


# ---------------------------------------------------------------------------
# PRESET & MATHEMATICAL HELPERS
# ---------------------------------------------------------------------------

static func create_elderwild_stage1_spec(custom_seed: int = 1001) -> Stage1TerrainSpec:
	var spec := Stage1TerrainSpec.new()
	spec.biome_id = &"elderwild_stage1"
	spec.world_seed = custom_seed
	spec.base_height_scale = 5.2
	spec.hill_layer_scale = 1.75
	spec.undulation_layer_scale = 0.65
	spec.ridge_cap_height = 9.5
	spec.basin_floor_depth = -4.5
	spec.domain_warp_amplitude_m = 14.0
	spec.domain_warp_frequency = 0.0042
	spec.domain_warp_octaves = 2
	spec.macro_frequency = 0.0052
	spec.hill_frequency = 0.0135
	spec.undulation_frequency = 0.0280
	spec.micro_frequency = 0.0550
	spec.macro_octaves = 3
	spec.hill_octaves = 2
	spec.undulation_octaves = 2
	spec.micro_octaves = 2
	spec.macro_power = 1.18
	spec.hill_power = 1.08
	spec.undulation_power = 1.0
	spec.micro_amplitude = 0.14
	spec.dip_depth_m = 0.68
	spec.dip_threshold = -0.30
	spec.dip_softness = 0.36
	spec.gentle_rise_m = 0.85
	spec.rise_threshold_low = 0.22
	spec.rise_threshold_high = 0.78
	spec.terrace_strength = 0.0
	spec.terrace_step_m = 2.0
	spec.flat_pocket_strength = 0.35
	spec.flat_pocket_frequency = 0.0085
	spec.flat_pocket_threshold = 0.64
	spec.flat_pocket_span = 0.22
	spec.default_chunk_size_m = 32.0
	spec.default_subdivisions = 32
	spec.enable_distance_lod = true
	spec.lod_near_distance_m = 48.0
	spec.lod_far_distance_m = 192.0
	spec.lod_min_subdivisions = 12
	spec.generate_collision = false
	spec.base_surface_tint = Color(0.25, 0.30, 0.21, 1.0)
	spec.base_roughness = 0.90
	spec.sanitize()
	return spec


static func _to_unit_interval(signed_val: float) -> float:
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


static func _warped_coords_xz(
	world_x: float,
	world_z: float,
	spec: Stage1TerrainSpec,
	bank: Stage1NoiseBank
) -> Vector2:
	if spec.domain_warp_amplitude_m <= 0.0001:
		return Vector2(world_x, world_z)
	var wx_offset := bank.warp_x_field.get_noise_2d(world_x, world_z) * spec.domain_warp_amplitude_m
	var wz_offset := bank.warp_z_field.get_noise_2d(world_x + 137.0, world_z - 89.0) * spec.domain_warp_amplitude_m
	return Vector2(world_x + wx_offset, world_z + wz_offset)


# ---------------------------------------------------------------------------
# FLATTER POCKET / CLEARING FIELD & LOD HELPERS
# ---------------------------------------------------------------------------

static func compute_flat_pocket_weight(
	world_x: float,
	world_z: float,
	spec: Stage1TerrainSpec,
	bank: Stage1NoiseBank
) -> float:
	if spec == null or bank == null:
		return 0.0
	var raw_n := _to_unit_interval(bank.flat_pocket_field.get_noise_2d(world_x, world_z))
	var high_edge := minf(spec.flat_pocket_threshold + spec.flat_pocket_span, 0.99)
	return _smootherstep(spec.flat_pocket_threshold, high_edge, raw_n)


static func compute_recommended_subdivisions(
	chunk_coord: Vector2i,
	spec: Stage1TerrainSpec,
	chunk_size_m: float,
	base_subdivisions: int,
	viewer_world_pos: Vector3 = Vector3.INF
) -> int:
	var max_segs := clampi(base_subdivisions, MIN_SUBDIVISIONS, MAX_SUBDIVISIONS)
	if spec == null or not spec.enable_distance_lod or not viewer_world_pos.is_finite():
		return max_segs

	var size := clampf(chunk_size_m, MIN_CHUNK_SIZE_M, MAX_CHUNK_SIZE_M)
	var center_x := (float(chunk_coord.x) + 0.5) * size
	var center_z := (float(chunk_coord.y) + 0.5) * size
	var dist_xz := Vector2(viewer_world_pos.x - center_x, viewer_world_pos.z - center_z).length()

	var near_d := maxf(spec.lod_near_distance_m, 1.0)
	var far_d := maxf(spec.lod_far_distance_m, near_d + 1.0)
	var t := _smootherstep(near_d, far_d, dist_xz)

	var min_segs := clampi(spec.lod_min_subdivisions, MIN_SUBDIVISIONS, max_segs)
	var float_segs := lerpf(float(max_segs), float(min_segs), t)
	# Snap to even subdivision counts for clean grid symmetry
	var snapped := maxi(MIN_SUBDIVISIONS, int(round(float_segs * 0.5)) * 2)
	return clampi(snapped, min_segs, max_segs)


# ---------------------------------------------------------------------------
# STAGE 1 ELEVATION & DIFFERENTIAL TERRAIN QUERIES
# ---------------------------------------------------------------------------

static func sample_height(
	world_x: float,
	world_z: float,
	spec: Stage1TerrainSpec,
	bank: Stage1NoiseBank
) -> float:
	if spec == null or bank == null:
		return 0.0

	var warped := _warped_coords_xz(world_x, world_z, spec, bank)
	var qx := warped.x
	var qz := warped.y

	var n_macro := bank.macro_field.get_noise_2d(qx, qz)
	var n_hill := bank.hill_field.get_noise_2d(qx, qz)
	var n_undul := bank.undulation_field.get_noise_2d(qx, qz)
	# Micro relief stays anchored to true world_x/world_z for crisp fine surface variation
	var n_micro := bank.micro_field.get_noise_2d(world_x, world_z)

	var shaped_macro := _power_curve(n_macro, spec.macro_power)
	var shaped_hill := _power_curve(n_hill, spec.hill_power)
	var shaped_undul := _power_curve(n_undul, spec.undulation_power)

	# Flatter pockets soften elevation swings in select areas without flattening the whole biome
	var pocket_w := compute_flat_pocket_weight(world_x, world_z, spec, bank)
	var flatten_factor := clampf(pocket_w * spec.flat_pocket_strength, 0.0, 0.88)
	var relief_scale := 1.0 - flatten_factor

	var h := shaped_macro * spec.base_height_scale * relief_scale
	h += shaped_hill * spec.hill_layer_scale * relief_scale
	h += shaped_undul * spec.undulation_layer_scale * (1.0 - flatten_factor * 0.70)

	# Shallow natural dips & depressions
	var dip_low := spec.dip_threshold - spec.dip_softness
	var dip_mask := 1.0 - _smootherstep(dip_low, spec.dip_threshold, n_macro)
	h -= dip_mask * spec.dip_depth_m * (1.0 - flatten_factor * 0.65)

	# Gentle raised ground on broad swells
	var rise_mask := _smootherstep(spec.rise_threshold_low, spec.rise_threshold_high, n_macro)
	h += rise_mask * spec.gentle_rise_m * (1.0 - flatten_factor * 0.50)

	# Subtle ground micro-irregularity
	h += n_micro * spec.micro_amplitude * (1.0 - flatten_factor * 0.55)

	if spec.terrace_strength > 0.0001:
		h = _apply_subtle_terrace(h, spec.terrace_strength, spec.terrace_step_m)

	return clampf(h, spec.basin_floor_depth, spec.ridge_cap_height)


static func compute_gradient_xz(
	world_x: float,
	world_z: float,
	step_m: float,
	spec: Stage1TerrainSpec,
	bank: Stage1NoiseBank
) -> Vector2:
	var eps := clampf(step_m * 0.5, 0.15, 4.0)
	var h_x_neg := sample_height(world_x - eps, world_z, spec, bank)
	var h_x_pos := sample_height(world_x + eps, world_z, spec, bank)
	var h_z_neg := sample_height(world_x, world_z - eps, spec, bank)
	var h_z_pos := sample_height(world_x, world_z + eps, spec, bank)

	var inv_two_eps := 1.0 / (2.0 * eps)
	var dh_dx := (h_x_pos - h_x_neg) * inv_two_eps
	var dh_dz := (h_z_pos - h_z_neg) * inv_two_eps
	return Vector2(dh_dx, dh_dz)


static func compute_normal(
	world_x: float,
	world_z: float,
	step_m: float,
	spec: Stage1TerrainSpec,
	bank: Stage1NoiseBank
) -> Vector3:
	var grad := compute_gradient_xz(world_x, world_z, step_m, spec, bank)
	return Vector3(-grad.x, 1.0, -grad.y).normalized()


static func compute_curvature(
	world_x: float,
	world_z: float,
	center_height: float,
	step_m: float,
	spec: Stage1TerrainSpec,
	bank: Stage1NoiseBank
) -> float:
	var eps := clampf(step_m * 0.75, 0.25, 4.0)
	var h_l := sample_height(world_x - eps, world_z, spec, bank)
	var h_r := sample_height(world_x + eps, world_z, spec, bank)
	var h_d := sample_height(world_x, world_z - eps, spec, bank)
	var h_u := sample_height(world_x, world_z + eps, spec, bank)
	var avg_neighbors := (h_l + h_r + h_d + h_u) * 0.25
	var denom := maxf(eps * eps, 0.04)
	return clampf((avg_neighbors - center_height) / denom * -0.5, -2.5, 2.5)


static func sample_point(
	world_x: float,
	world_z: float,
	sample_step_m: float,
	spec: Stage1TerrainSpec,
	bank: Stage1NoiseBank
) -> ElevationSample:
	var sample := ElevationSample.new()
	var h := sample_height(world_x, world_z, spec, bank)
	var grad := compute_gradient_xz(world_x, world_z, sample_step_m, spec, bank)
	var nrm := Vector3(-grad.x, 1.0, -grad.y).normalized()
	var curv := compute_curvature(world_x, world_z, h, sample_step_m, spec, bank)
	var pocket_w := compute_flat_pocket_weight(world_x, world_z, spec, bank)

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


# ---------------------------------------------------------------------------
# GRID INTERPOLATION & HEIGHTFIELD BAKING HELPERS
# ---------------------------------------------------------------------------

static func bake_height_grid(
	origin_xz: Vector2,
	cell_size_m: float,
	cols: int,
	rows: int,
	spec: Stage1TerrainSpec = null,
	bank: Stage1NoiseBank = null
) -> PackedFloat32Array:
	var active_spec := spec if spec != null else create_elderwild_stage1_spec()
	active_spec.sanitize()
	var active_bank := bank if bank != null else Stage1NoiseBank.new(active_spec)

	var safe_cols := maxi(cols, 2)
	var safe_rows := maxi(rows, 2)
	var step := maxf(cell_size_m, 0.25)

	var grid := PackedFloat32Array()
	grid.resize(safe_cols * safe_rows)

	for r in range(safe_rows):
		var wz := origin_xz.y + float(r) * step
		var row_offset := r * safe_cols
		for c in range(safe_cols):
			var wx := origin_xz.x + float(c) * step
			grid[row_offset + c] = sample_height(wx, wz, active_spec, active_bank)

	return grid


static func sample_grid_bilinear(
	grid: PackedFloat32Array,
	cols: int,
	rows: int,
	u_idx: float,
	v_idx: float
) -> float:
	if grid.is_empty() or cols < 2 or rows < 2:
		return 0.0

	var max_c := float(cols - 1)
	var max_r := float(rows - 1)
	var cu := clampf(u_idx, 0.0, max_c)
	var rv := clampf(v_idx, 0.0, max_r)

	var c0 := mini(int(floor(cu)), cols - 2)
	var r0 := mini(int(floor(rv)), rows - 2)
	var c1 := c0 + 1
	var r1 := r0 + 1

	var tx := cu - float(c0)
	var ty := rv - float(r0)

	var h00 := grid[r0 * cols + c0]
	var h10 := grid[r0 * cols + c1]
	var h01 := grid[r1 * cols + c0]
	var h11 := grid[r1 * cols + c1]

	var hx0 := lerpf(h00, h10, tx)
	var hx1 := lerpf(h01, h11, tx)
	return lerpf(hx0, hx1, ty)


static func _catmull_rom_1d(p0: float, p1: float, p2: float, p3: float, t: float) -> float:
	var t2 := t * t
	var t3 := t2 * t
	return 0.5 * (
		(2.0 * p1)
		+ (-p0 + p2) * t
		+ (2.0 * p0 - 5.0 * p1 + 4.0 * p2 - p3) * t2
		+ (-p0 + 3.0 * p1 - 3.0 * p2 + p3) * t3
	)


static func sample_grid_bicubic(
	grid: PackedFloat32Array,
	cols: int,
	rows: int,
	u_idx: float,
	v_idx: float
) -> float:
	if grid.is_empty() or cols < 2 or rows < 2:
		return 0.0
	if cols < 4 or rows < 4:
		return sample_grid_bilinear(grid, cols, rows, u_idx, v_idx)

	var cu := clampf(u_idx, 0.0, float(cols - 1))
	var rv := clampf(v_idx, 0.0, float(rows - 1))

	var c1 := mini(int(floor(cu)), cols - 2)
	var r1 := mini(int(floor(rv)), rows - 2)
	var tx := cu - float(c1)
	var ty := rv - float(r1)

	var row_vals := PackedFloat32Array()
	row_vals.resize(4)

	for m in range(-1, 3):
		var r_idx := clampi(r1 + m, 0, rows - 1)
		var r_off := r_idx * cols
		var p0 := grid[r_off + clampi(c1 - 1, 0, cols - 1)]
		var p1 := grid[r_off + clampi(c1, 0, cols - 1)]
		var p2 := grid[r_off + clampi(c1 + 1, 0, cols - 1)]
		var p3 := grid[r_off + clampi(c1 + 2, 0, cols - 1)]
		row_vals[m + 1] = _catmull_rom_1d(p0, p1, p2, p3, tx)

	return _catmull_rom_1d(row_vals[0], row_vals[1], row_vals[2], row_vals[3], ty)


static func bake_height_image_f32(
	origin_xz: Vector2,
	cell_size_m: float,
	width: int,
	height: int,
	spec: Stage1TerrainSpec = null,
	bank: Stage1NoiseBank = null
) -> Image:
	var active_spec := spec if spec != null else create_elderwild_stage1_spec()
	active_spec.sanitize()
	var active_bank := bank if bank != null else Stage1NoiseBank.new(active_spec)

	var w := clampi(width, 2, 2048)
	var h_px := clampi(height, 2, 2048)
	var step := maxf(cell_size_m, 0.25)

	var img := Image.create_empty(w, h_px, false, Image.FORMAT_RF)
	var span_h := maxf(active_spec.ridge_cap_height - active_spec.basin_floor_depth, 0.001)

	for py in range(h_px):
		var wz := origin_xz.y + float(py) * step
		for px in range(w):
			var wx := origin_xz.x + float(px) * step
			var elev := sample_height(wx, wz, active_spec, active_bank)
			var norm_elev := clampf((elev - active_spec.basin_floor_depth) / span_h, 0.0, 1.0)
			img.set_pixel(px, py, Color(norm_elev, 0.0, 0.0, 1.0))

	return img


# ---------------------------------------------------------------------------
# CHUNK COORDINATES, STATS & SEAM VERIFICATION
# ---------------------------------------------------------------------------

static func world_to_chunk_coord(world_pos: Vector3, chunk_size_m: float) -> Vector2i:
	var size := clampf(chunk_size_m, MIN_CHUNK_SIZE_M, MAX_CHUNK_SIZE_M)
	return Vector2i(
		floori(world_pos.x / size),
		floori(world_pos.z / size)
	)


static func chunk_origin_xz(chunk_coord: Vector2i, chunk_size_m: float) -> Vector2:
	var size := clampf(chunk_size_m, MIN_CHUNK_SIZE_M, MAX_CHUNK_SIZE_M)
	return Vector2(float(chunk_coord.x) * size, float(chunk_coord.y) * size)


static func analyze_chunk(
	chunk_coord: Vector2i,
	spec: Stage1TerrainSpec = null,
	chunk_size_override_m: float = -1.0,
	sample_grid_steps: int = 16,
	bank: Stage1NoiseBank = null
) -> ChunkElevationStats:
	var active_spec := spec if spec != null else create_elderwild_stage1_spec()
	active_spec.sanitize()
	var active_bank := bank if bank != null else Stage1NoiseBank.new(active_spec)

	var size_m := clampf(
		chunk_size_override_m if chunk_size_override_m > 0.0 else active_spec.default_chunk_size_m,
		MIN_CHUNK_SIZE_M,
		MAX_CHUNK_SIZE_M
	)
	var steps := clampi(sample_grid_steps, 2, 128)
	var step := size_m / float(steps)
	var origin := chunk_origin_xz(chunk_coord, size_m)

	var stats := ChunkElevationStats.new()
	stats.chunk_coord = chunk_coord
	stats.min_height = INF
	stats.max_height = -INF

	var height_accum := 0.0
	var slope_accum := 0.0
	var flat_accum := 0.0
	var best_score := -1.0
	var best_pos := Vector3(origin.x + size_m * 0.5, 0.0, origin.y + size_m * 0.5)
	var count := 0

	for z_i in range(steps + 1):
		var wz := origin.y + float(z_i) * step
		for x_i in range(steps + 1):
			var wx := origin.x + float(x_i) * step
			var s := sample_point(wx, wz, step, active_spec, active_bank)

			stats.min_height = minf(stats.min_height, s.height)
			stats.max_height = maxf(stats.max_height, s.height)
			stats.max_slope = maxf(stats.max_slope, s.slope)
			stats.max_slope_degrees = maxf(stats.max_slope_degrees, s.slope_degrees)

			height_accum += s.height
			slope_accum += s.slope
			flat_accum += s.flat_pocket_weight

			if s.clearing_score > best_score:
				best_score = s.clearing_score
				best_pos = s.world_pos

			count += 1

	stats.sample_count = count
	if count > 0:
		var inv := 1.0 / float(count)
		stats.avg_height = height_accum * inv
		stats.avg_slope = slope_accum * inv
		stats.avg_flat_pocket_weight = flat_accum * inv
	else:
		stats.min_height = 0.0
		stats.max_height = 0.0

	stats.height_range = maxf(0.0, stats.max_height - stats.min_height)
	stats.peak_clearing_score = maxf(best_score, 0.0)
	stats.best_clearing_pos = best_pos
	stats.world_bounds_min = Vector3(origin.x, stats.min_height, origin.y)
	stats.world_bounds_max = Vector3(origin.x + size_m, stats.max_height, origin.y + size_m)
	return stats


static func check_chunk_edge_seam(
	chunk_a: Vector2i,
	chunk_b: Vector2i,
	spec: Stage1TerrainSpec = null,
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
	var active_spec := spec if spec != null else create_elderwild_stage1_spec()
	active_spec.sanitize()
	var bank := Stage1NoiseBank.new(active_spec)

	var size_m := clampf(
		chunk_size_override_m if chunk_size_override_m > 0.0 else active_spec.default_chunk_size_m,
		MIN_CHUNK_SIZE_M,
		MAX_CHUNK_SIZE_M
	)
	var n := maxi(check_samples, 2)
	var step_m := size_m / float(n)
	var max_d := 0.0
	var sum_d := 0.0
	var max_ang := 0.0

	var origin_a := chunk_origin_xz(chunk_a, size_m)
	var origin_b := chunk_origin_xz(chunk_b, size_m)

	for i in range(n + 1):
		var frac := float(i) / float(n)
		var pos_a := Vector2.ZERO
		var pos_b := Vector2.ZERO

		# Derive the shared edge independently from each chunk's own origin.
		# This catches coordinate/edge arithmetic differences instead of
		# comparing one sample with itself.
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

		var sa := sample_point(pos_a.x, pos_a.y, step_m, active_spec, bank)
		var sb := sample_point(pos_b.x, pos_b.y, step_m, active_spec, bank)
		var h_diff := absf(sa.height - sb.height)
		var ang_diff := rad_to_deg(sa.normal.angle_to(sb.normal))

		max_d = maxf(max_d, h_diff)
		sum_d += h_diff
		max_ang = maxf(max_ang, ang_diff)

	report.samples_checked = n + 1
	report.max_height_delta_m = max_d
	report.avg_height_delta_m = sum_d / float(n + 1)
	report.max_normal_angle_deg = max_ang
	return report


# ---------------------------------------------------------------------------
# STAGE 1 CHUNK MESH & GRID BUILDERS
# ---------------------------------------------------------------------------

static func _create_default_stage1_material(spec: Stage1TerrainSpec) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.vertex_color_use_as_albedo = true
	mat.roughness = clampf(spec.base_roughness, 0.05, 1.0)
	mat.metallic = 0.0
	mat.cull_mode = BaseMaterial3D.CULL_BACK
	return mat


static func _compute_stage1_vertex_tint(sample: ElevationSample, spec: Stage1TerrainSpec) -> Color:
	var base := spec.base_surface_tint
	var slope_darken := clampf(sample.slope * 0.30, 0.0, 0.24)
	var dip_darken := clampf(-sample.curvature * 0.08, 0.0, 0.12)
	var crest_lift := clampf(sample.curvature * 0.07, 0.0, 0.10)

	var span := maxf(spec.ridge_cap_height - spec.basin_floor_depth, 0.01)
	var h_norm := clampf((sample.height - spec.basin_floor_depth) / span, 0.0, 1.0)
	var elev_shift := (h_norm - 0.5) * 0.10

	var col := base.darkened(slope_darken + dip_darken)
	col = col.lightened(maxf(0.0, crest_lift + elev_shift))
	col.a = clampf(sample.flat_pocket_weight, 0.0, 1.0)
	return col


static func build_stage1_chunk(
	chunk_coord: Vector2i,
	spec: Stage1TerrainSpec = null,
	chunk_size_override_m: float = -1.0,
	subdivisions_override: int = -1,
	shared_material: Material = null,
	bank: Stage1NoiseBank = null,
	viewer_world_pos: Vector3 = Vector3.INF
) -> MeshInstance3D:
	var active_spec := spec if spec != null else create_elderwild_stage1_spec()
	active_spec.sanitize()
	var active_bank := bank if bank != null else Stage1NoiseBank.new(active_spec)

	var size_m := clampf(
		chunk_size_override_m if chunk_size_override_m > 0.0 else active_spec.default_chunk_size_m,
		MIN_CHUNK_SIZE_M,
		MAX_CHUNK_SIZE_M
	)
	var base_segs := clampi(
		subdivisions_override if subdivisions_override > 0 else active_spec.default_subdivisions,
		MIN_SUBDIVISIONS,
		MAX_SUBDIVISIONS
	)
	var segs := compute_recommended_subdivisions(
		chunk_coord,
		active_spec,
		size_m,
		base_segs,
		viewer_world_pos
	)

	var step := size_m / float(segs)
	var origin := chunk_origin_xz(chunk_coord, size_m)
	var verts_per_side := segs + 1

	var samples: Array[ElevationSample] = []
	samples.resize(verts_per_side * verts_per_side)

	for z_i in range(verts_per_side):
		var wz := origin.y + float(z_i) * step
		var row_idx := z_i * verts_per_side
		for x_i in range(verts_per_side):
			var wx := origin.x + float(x_i) * step
			samples[row_idx + x_i] = sample_point(wx, wz, step, active_spec, active_bank)

	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)

	for z_i in range(verts_per_side):
		var v_uv := float(z_i) / float(segs)
		var row_idx := z_i * verts_per_side
		for x_i in range(verts_per_side):
			var u_uv := float(x_i) / float(segs)
			var s: ElevationSample = samples[row_idx + x_i]

			st.set_color(_compute_stage1_vertex_tint(s, active_spec))
			st.set_normal(s.normal)
			st.set_uv(Vector2(u_uv, v_uv))
			st.add_vertex(s.world_pos)

	for z_i in range(segs):
		var row_a := z_i * verts_per_side
		var row_b := (z_i + 1) * verts_per_side
		for x_i in range(segs):
			var i0 := row_a + x_i
			var i1 := i0 + 1
			var i2 := row_b + x_i
			var i3 := i2 + 1

			# Counter-clockwise upward-facing triangle winding
			st.add_index(i0)
			st.add_index(i2)
			st.add_index(i1)

			st.add_index(i1)
			st.add_index(i2)
			st.add_index(i3)

	st.generate_tangents()
	var mesh := st.commit()

	var mat := shared_material if shared_material != null else _create_default_stage1_material(active_spec)

	var chunk_node := MeshInstance3D.new()
	chunk_node.name = "%s_%d_%d" % [CHUNK_NAME_PREFIX, chunk_coord.x, chunk_coord.y]
	chunk_node.mesh = mesh
	chunk_node.material_override = mat

	if active_spec.generate_collision and mesh != null:
		chunk_node.create_trimesh_collision()
		for child in chunk_node.get_children():
			if child is StaticBody3D:
				var body := child as StaticBody3D
				body.collision_layer = active_spec.collision_layer
				body.collision_mask = active_spec.collision_mask

	return chunk_node


static func build_stage1_grid(
	parent: Node3D,
	center_chunk: Vector2i,
	radius_chunks: int,
	spec: Stage1TerrainSpec = null,
	chunk_size_override_m: float = -1.0,
	subdivisions_override: int = -1,
	viewer_world_pos: Vector3 = Vector3.INF
) -> Array[MeshInstance3D]:
	var created: Array[MeshInstance3D] = []
	if parent == null:
		push_warning("ElderwildStage1Terrain.build_stage1_grid: parent Node3D is null.")
		return created

	var active_spec := spec if spec != null else create_elderwild_stage1_spec()
	active_spec.sanitize()
	var bank := Stage1NoiseBank.new(active_spec)
	var shared_mat := _create_default_stage1_material(active_spec)
	var r := clampi(radius_chunks, 0, 16)

	for dz in range(-r, r + 1):
		for dx in range(-r, r + 1):
			var coord := Vector2i(center_chunk.x + dx, center_chunk.y + dz)
			var chunk := build_stage1_chunk(
				coord,
				active_spec,
				chunk_size_override_m,
				subdivisions_override,
				shared_mat,
				bank,
				viewer_world_pos
			)
			parent.add_child(chunk)
			created.append(chunk)

	return created
