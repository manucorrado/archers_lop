extends Node3D
## Cápsulas del Semillero. Coordenadas relativas a la cara del árbol.
# The N15 trunk reaches 2.47 × 5 metres before its shoots.
const POSITIONS := [Vector3(0, 11.28, 0.94), Vector3(-1.43, 3.72, 0.81), Vector3(1.41, 4.94, 0.81)]

var pods: Array[Node3D] = []
var _amber := StandardMaterial3D.new()
var _light := StandardMaterial3D.new()
var _wood := StandardMaterial3D.new()
var _cambium := StandardMaterial3D.new()
var _husk := StandardMaterial3D.new()


func _ready() -> void:
	_configure_material(_amber, Color("#f1a945"), 0.45)
	_configure_material(_light, Color("#ffe4a0"), 0.85)
	_configure_material(_wood, Color("#604435"), 0.0)
	_configure_material(_cambium, Color("#c18b53"), 0.0)
	_configure_material(_husk, Color("#80563a"), 0.0)
	for offset: Vector3 in POSITIONS:
		_build_pod(offset)


func _configure_material(material: StandardMaterial3D, color: Color, glow: float) -> void:
	material.albedo_color = color
	material.roughness = 1.0
	material.emission_enabled = glow > 0
	material.emission = color
	material.emission_energy_multiplier = glow


func _block(parent: Node3D, pos: Vector3, size: Vector3, material: Material, angle := 0.0) -> MeshInstance3D:
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh.material = material
	var piece := MeshInstance3D.new()
	piece.mesh = mesh
	parent.add_child(piece)
	piece.position = pos
	piece.rotation.z = angle
	return piece


func point(index: int) -> Vector3:
	return pods[index].get_node("Kernel").position + pods[index].position


func _build_pod(offset: Vector3) -> void:
	var pod := Node3D.new()
	add_child(pod)
	pods.append(pod)
	pod.position = offset
	var kernel := Node3D.new()
	kernel.name = "Kernel"
	# Short roots tuck into the bark; two hinged scales cup the golden kernel.
	_block(pod, Vector3(0, -0.04, -0.09), Vector3(0.54, 0.59, 0.39), _wood)
	for side in [-1, 1]:
		_block(pod, Vector3(side * 0.25, -0.27, -0.05), Vector3(0.23, 0.44, 0.26), _husk, side * 0.59)
		var bract := Node3D.new()
		pod.add_child(bract)
		bract.position = Vector3(side * 0.15, -0.26, 0.12)
		bract.name = "Left" if side < 0 else "Right"
		_block(bract, Vector3(side * 0.10, 0.14, 0), Vector3(0.20, 0.40, 0.22), _husk, -side * 0.48)
		_block(bract, Vector3(side * 0.15, 0.40, -0.02), Vector3(0.14, 0.34, 0.17), _cambium, side * 0.20)
		_block(bract, Vector3(side * 0.10, 0.59, -0.04), Vector3(0.10, 0.18, 0.13), _husk, side * 0.52)
	pod.add_child(kernel)
	kernel.position = Vector3(0, 0.055, 0.16)
	_block(kernel, Vector3.ZERO, Vector3(0.28, 0.36, 0.22), _amber)
	_block(kernel, Vector3(-0.014, 0.17, 0), Vector3(0.19, 0.11, 0.16), _amber)
	_block(kernel, Vector3(-0.066, 0.07, 0.11), Vector3(0.085, 0.12, 0.035), _light)


func pose(index: int, warning: float, opening: float, recoil: float, single := false) -> void:
	for i in pods.size():
		var pod := pods[i]
		pod.visible = i == 0 or not single
		var active := i == index
		var aperture := 0.12 * warning + 0.82 * opening + 0.38 * recoil if active else 0.0
		pod.get_node("Left").rotation.z = -aperture
		pod.get_node("Right").rotation.z = aperture
		var glow := 1.0 + 0.42 * warning + 0.26 * opening + 0.68 * recoil if active else 0.75
		pod.get_node("Kernel").scale = Vector3.ONE * glow
		pod.scale = Vector3.ONE * (1.0 + 0.09 * warning + 0.16 * recoil if active else 1.0)


func ribbon() -> Node3D:
	var trail := Node3D.new()
	for i in 5:
		var size := 0.22 - 0.031 * i
		_block(trail, Vector3.ZERO, Vector3.ONE * size, _light if i == 0 else _amber, PI / 4)
	return trail


static func trace(trail: Node3D, origin: Vector3, destination: Vector3, progress: float) -> void:
	for j in trail.get_child_count():
		var t := maxf(progress - j * 0.06, 0.0)
		trail.get_child(j).global_position = origin.lerp(destination, t) + Vector3.UP * sin(t * PI) * 0.60
