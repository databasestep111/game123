extends RefCounted
class_name CharacterProceduralMesh
## Connected procedural surfaces with UVs and generated normals. These are
## replaceable preview meshes, not substitutes for final sculpted assets.

const SIDES := 16

static func material(color: Color, roughness: float = 0.8) -> StandardMaterial3D:
	var result := StandardMaterial3D.new()
	result.albedo_color = color
	result.roughness = clampf(roughness, 0.0, 1.0)
	return result


static func add_loft(parent: Node3D, node_name: String, heights: PackedFloat32Array,
		radii: PackedVector2Array, surface_material: Material, group_name: String = "") -> MeshInstance3D:
	if heights.size() < 2 or heights.size() != radii.size():
		push_warning("CharacterProceduralMesh: invalid loft profile.")
		return null
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	tool.set_material(surface_material)
	for ring in range(heights.size() - 1):
		for side in range(SIDES):
			var next_side := (side + 1) % SIDES
			var u0 := float(side) / SIDES
			var u1 := float(side + 1) / SIDES
			var v0 := float(ring) / float(heights.size() - 1)
			var v1 := float(ring + 1) / float(heights.size() - 1)
			var a := _loft_point(heights[ring], radii[ring], u0)
			var b := _loft_point(heights[ring], radii[ring], u1)
			var c := _loft_point(heights[ring + 1], radii[ring + 1], u1)
			var d := _loft_point(heights[ring + 1], radii[ring + 1], u0)
			_quad(tool, a, b, c, d, Vector2(u0, v0), Vector2(u1, v0), Vector2(u1, v1), Vector2(u0, v1))
	tool.generate_normals()
	return _attach(parent, node_name, tool.commit(), surface_material, group_name)


static func add_tube(parent: Node3D, node_name: String, points: PackedVector3Array,
		radii: PackedFloat32Array, surface_material: Material, group_name: String = "") -> MeshInstance3D:
	if points.size() < 2 or points.size() != radii.size():
		push_warning("CharacterProceduralMesh: invalid tube profile.")
		return null
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	tool.set_material(surface_material)
	for ring in range(points.size() - 1):
		var frame_a := _frame(_tangent(points, ring))
		var frame_b := _frame(_tangent(points, ring + 1))
		for side in range(SIDES):
			var next_side := (side + 1) % SIDES
			var u0 := float(side) / SIDES
			var u1 := float(side + 1) / SIDES
			var angle_a := u0 * TAU
			var angle_b := u1 * TAU
			var a := _tube_point(points[ring], frame_a, radii[ring], angle_a)
			var b := _tube_point(points[ring], frame_a, radii[ring], angle_b)
			var c := _tube_point(points[ring + 1], frame_b, radii[ring + 1], angle_b)
			var d := _tube_point(points[ring + 1], frame_b, radii[ring + 1], angle_a)
			var v0 := float(ring) / float(points.size() - 1)
			var v1 := float(ring + 1) / float(points.size() - 1)
			_quad(tool, a, b, c, d, Vector2(u0, v0), Vector2(u1, v0), Vector2(u1, v1), Vector2(u0, v1))
	tool.generate_normals()
	return _attach(parent, node_name, tool.commit(), surface_material, group_name)


static func add_curve(parent: Node3D, node_name: String, start: Vector3, control_a: Vector3,
		control_b: Vector3, finish: Vector3, radius: float, surface_material: Material,
		group_name: String = "") -> MeshInstance3D:
	var points := PackedVector3Array()
	var radii := PackedFloat32Array()
	for index in range(13):
		var t := float(index) / 12.0
		var inv := 1.0 - t
		var p := start * inv * inv * inv
		p += control_a * 3.0 * inv * inv * t
		p += control_b * 3.0 * inv * t * t
		p += finish * t * t * t
		points.append(p)
		radii.append(lerpf(radius, radius * 0.15, t))
	return add_tube(parent, node_name, points, radii, surface_material, group_name)


static func add_sphere(parent: Node3D, node_name: String, center: Vector3, scale: Vector3,
		surface_material: Material, group_name: String = "") -> MeshInstance3D:
	var sphere := SphereMesh.new()
	sphere.radial_segments = 24
	sphere.rings = 16
	var instance := MeshInstance3D.new()
	instance.name = node_name
	instance.mesh = sphere
	instance.position = center
	instance.scale = scale
	instance.material_override = surface_material
	if not group_name.is_empty():
		instance.add_to_group(group_name)
	parent.add_child(instance)
	return instance


static func _loft_point(y: float, radius: Vector2, u: float) -> Vector3:
	var angle := u * TAU
	return Vector3(cos(angle) * radius.x, y, sin(angle) * radius.y)


static func _tangent(points: PackedVector3Array, index: int) -> Vector3:
	var direction: Vector3
	if index == 0:
		direction = points[1] - points[0]
	elif index == points.size() - 1:
		direction = points[index] - points[index - 1]
	else:
		direction = points[index + 1] - points[index - 1]
	return direction.normalized() if direction.length_squared() > 0.000001 else Vector3.UP


static func _frame(tangent: Vector3) -> Dictionary:
	var reference := Vector3.UP
	if absf(tangent.dot(reference)) > 0.92:
		reference = Vector3.RIGHT
	var side := tangent.cross(reference).normalized()
	return {"side": side, "up": side.cross(tangent).normalized()}


static func _tube_point(center: Vector3, frame: Dictionary, radius: float, angle: float) -> Vector3:
	var side: Vector3 = frame["side"]
	var up: Vector3 = frame["up"]
	return center + (side * cos(angle) + up * sin(angle)) * radius


static func _quad(tool: SurfaceTool, a: Vector3, b: Vector3, c: Vector3, d: Vector3,
		uv_a: Vector2, uv_b: Vector2, uv_c: Vector2, uv_d: Vector2) -> void:
	tool.set_uv(uv_a)
	tool.add_vertex(a)
	tool.set_uv(uv_b)
	tool.add_vertex(b)
	tool.set_uv(uv_c)
	tool.add_vertex(c)
	tool.set_uv(uv_a)
	tool.add_vertex(a)
	tool.set_uv(uv_c)
	tool.add_vertex(c)
	tool.set_uv(uv_d)
	tool.add_vertex(d)


static func _attach(parent: Node3D, node_name: String, mesh: ArrayMesh,
		surface_material: Material, group_name: String) -> MeshInstance3D:
	if mesh == null:
		return null
	var instance := MeshInstance3D.new()
	instance.name = node_name
	instance.mesh = mesh
	instance.material_override = surface_material
	if not group_name.is_empty():
		instance.add_to_group(group_name)
	parent.add_child(instance)
	return instance
