extends RefCounted
class_name CharacterProceduralDetail
## Small reusable details. Detail groups can be disabled for mobile LODs.

static func add_curve(parent: Node3D, name: String, a: Vector3, b: Vector3,
		c: Vector3, d: Vector3, radius: float, material: Material, group: String = "") -> void:
	CharacterProceduralMesh.add_curve(parent,name,a,b,c,d,radius,material,group)


static func add_flyaway(parent: Node3D, name: String, a: Vector3, b: Vector3,
		c: Vector3, d: Vector3, material: Material) -> void:
	CharacterProceduralMesh.add_curve(parent,name,a,b,c,d,0.002,material,"character_hair_detail")


static func add_seam(parent: Node3D, name: String, points: PackedVector3Array,
		material: Material, radius: float = 0.0015) -> void:
	var radii := PackedFloat32Array()
	for point in points:
		radii.append(radius)
	CharacterProceduralMesh.add_tube(parent,name,points,radii,material,"character_garment_detail")


static func add_fold(parent: Node3D, name: String, a: Vector3, b: Vector3,
		c: Vector3, d: Vector3, material: Material) -> void:
	CharacterProceduralMesh.add_curve(parent,name,a,b,c,d,0.003,material,"character_garment_detail")


static func add_eye_rim(parent: Node3D, name: String, center: Vector3,
		width: float, height: float, material: Material) -> void:
	var points := PackedVector3Array()
	var radii := PackedFloat32Array()
	for i in range(13):
		var angle := lerpf(PI,0.0,float(i)/12.0)
		points.append(center+Vector3(cos(angle)*width,sin(angle)*height,0))
		radii.append(0.002)
	CharacterProceduralMesh.add_tube(parent,name,points,radii,material,"character_face_detail")


static func add_nail(parent: Node3D, name: String, position: Vector3, material: Material) -> void:
	CharacterProceduralMesh.add_sphere(parent,name,position,Vector3(0.0045,0.006,0.0015),material,"character_skin_detail")


static func add_stitch_row(parent: Node3D, prefix: String, start: Vector3,
		finish: Vector3, count: int, material: Material) -> void:
	for i in range(maxi(count,2)):
		var point := start.lerp(finish,float(i)/float(maxi(count,2)-1))
		CharacterProceduralMesh.add_sphere(parent,"%s_%02d" % [prefix,i],point,Vector3.ONE*0.0016,material,"character_garment_detail")
