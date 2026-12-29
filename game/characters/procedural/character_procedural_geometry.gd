extends RefCounted
class_name CharacterProceduralGeometry
## Small, reusable mesh primitives used by the first in-engine character blockout.
## The generated meshes are real Godot geometry, not 2D billboards or reference images.

static func make_material(color: Color, roughness: float = 0.78, metallic: float = 0.0) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = clampf(roughness, 0.0, 1.0)
	material.metallic = clampf(metallic, 0.0, 1.0)
	return material


static func add_ellipsoid(
	parent: Node3D,
	node_name: String,
	position: Vector3,
	dimensions: Vector3,
	material: Material,
	group_name: String = ""
) -> MeshInstance3D:
	var sphere := SphereMesh.new()
	sphere.radius = 0.5
	sphere.height = 1.0
	sphere.radial_segments = 32
	sphere.rings = 20

	var instance := MeshInstance3D.new()
	instance.name = node_name
	instance.mesh = sphere
	instance.position = position
	instance.scale = dimensions
	instance.material_override = material
	if not group_name.is_empty():
		instance.add_to_group(group_name)
	parent.add_child(instance)
	return instance


static func add_segment(
	parent: Node3D,
	node_name: String,
	start: Vector3,
	finish: Vector3,
	radius: float,
	material: Material,
	group_name: String = ""
) -> MeshInstance3D:
	var direction := finish - start
	var length := direction.length()
	var safe_length := maxf(length, radius * 2.0)
	var instance := add_ellipsoid(
		parent,
		node_name,
		(start + finish) * 0.5,
		Vector3(radius * 2.0, safe_length, radius * 2.0),
		material,
		group_name
	)
	if length > 0.0001:
		instance.quaternion = Quaternion(Vector3.UP, direction.normalized())
	return instance


static func add_box(
	parent: Node3D,
	node_name: String,
	position: Vector3,
	dimensions: Vector3,
	material: Material,
	group_name: String = ""
) -> MeshInstance3D:
	var box := BoxMesh.new()
	box.size = dimensions
	var instance := MeshInstance3D.new()
	instance.name = node_name
	instance.mesh = box
	instance.position = position
	instance.material_override = material
	if not group_name.is_empty():
		instance.add_to_group(group_name)
	parent.add_child(instance)
	return instance


static func add_anchor(parent: Node3D, node_name: String, position: Vector3) -> Node3D:
	var anchor := Node3D.new()
	anchor.name = node_name
	anchor.position = position
	parent.add_child(anchor)
	return anchor
