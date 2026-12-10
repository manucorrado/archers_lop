extends RefCounted
## Physical surfaces and ground contact for both forms of the same trunk.
const Blocks := preload("res://scripts/voxel_blocks.gd")


static func collision(blocks: Blocks, cube: BoxMesh) -> ConcavePolygonShape3D:
	# The hit surface follows the same voxels as the bark, roots and branches.
	var unit := cube.get_faces()
	var faces := PackedVector3Array()
	for pose in blocks.poses:
		faces.append_array(pose * unit)
	var shape := ConcavePolygonShape3D.new()
	shape.set_faces(faces)
	return shape


## Ground contact only needs the outer corners. Godot discards interior points
## when building a clean convex hull, without simplifying its silhouette.
static func corners(shape: ConcavePolygonShape3D) -> PackedVector3Array:
	var mesh := ArrayMesh.new()
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = shape.get_faces()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	return mesh.create_convex_shape(true, false).points


static func height(points: PackedVector3Array, basis: Basis) -> float:
	var lowest := INF
	var axis := basis.transposed().y
	for p in points:
		lowest = minf(lowest, axis.dot(p))
	return -lowest
