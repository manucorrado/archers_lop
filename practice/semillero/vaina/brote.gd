extends Node3D
## Vaina que se planta para abrir sus valvas. El reloj pertenece al encuentro.

const Blocks := preload("res://scripts/voxel_blocks.gd")
const Palette := preload("res://assets/paleta_claro.tres")
const LIFETIME := 4.8
const EXPOSED_FROM := 1.70
const EXPOSED_UNTIL := 2.85
const SAP := Color("#e8a241")

var _body := Node3D.new()
var _seed := Node3D.new()
var _valves: Array[Node3D] = []
var _roots: Array[Node3D] = []


func _ready() -> void:
	var cube := BoxMesh.new()
	var paint := StandardMaterial3D.new()
	paint.vertex_color_use_as_albedo = true
	paint.vertex_color_is_srgb = true
	paint.roughness = 1.0
	cube.material = paint
	add_child(_body)
	_body.add_child(_seed)

	var cup := Blocks.new()
	cup.box(Vector3(0, -0.16, 0), Vector3(0.47, 0.19, 0.34), Palette.corteza)
	cup.box(Vector3(0, -0.08, 0), Vector3(0.52, 0.09, 0.37), Palette.madera)
	cup.box(Vector3(0, -0.23, -0.02), Vector3(0.31, 0.13, 0.25), Palette.corteza.darkened(0.16))
	cup.bake(_body, cube, "Cáliz de corteza")
	# A stepped drop, with the brightest facet facing the normal firing position.
	var kernel := Blocks.new()
	kernel.box(Vector3(0, 0.025, 0.014), Vector3(0.24, 0.20, 0.22), SAP.darkened(0.10))
	kernel.box(Vector3(0, 0.12, 0.018), Vector3(0.29, 0.16, 0.22), SAP)
	kernel.box(Vector3(0, 0.24, 0.018), Vector3(0.19, 0.10, 0.16), SAP.lightened(0.15))
	kernel.box(Vector3(-0.02, 0.31, 0.018), Vector3(0.09, 0.06, 0.09), Palette.pluma)
	kernel.box(Vector3(-0.056, 0.159, 0.135), Vector3(0.086, 0.084, 0.025), Palette.pluma)
	kernel.bake(_seed, cube, "Gota de savia")

	for hand: float in [-1, 1]:
		var hinge := Node3D.new()
		hinge.position = Vector3(hand * 0.11, -0.07, 0.12)
		_body.add_child(hinge)
		var husk := Blocks.new()
		husk.box(Vector3(hand * 0.052, 0.10, 0), Vector3(0.20, 0.20, 0.22), Palette.follaje)
		husk.box(Vector3(hand * 0.052, 0.22, 0.012), Vector3(0.24, 0.16, 0.21), Palette.brotes)
		husk.box(Vector3(hand * 0.03, 0.332, -0.004), Vector3(0.165, 0.10, 0.15), Palette.brotes)
		husk.box(Vector3(hand * 0.012, 0.40, -0.005), Vector3(0.095, 0.063, 0.11), Palette.brotes.lightened(0.17))
		husk.beam(Vector3(hand * 0.04, 0.045, 0.11), Vector3(hand * 0.04, 0.285, 0.11), 0.045, 0.022, Palette.brotes.lightened(0.14))
		husk.bake(hinge, cube, "Valva")
		_valves.append(hinge)

	for i in 4:
		var hand := -1.0 if i % 2 == 0 else 1.0
		var depth := -1.0 if i < 2 else 1.0
		var root_joint := Node3D.new()
		root_joint.position = Vector3(hand * 0.12, -0.22, depth * 0.095)
		_body.add_child(root_joint)
		var shin := Vector3(hand * 0.072, -0.16, depth * 0.035)
		var toe := Vector3(hand * 0.014, -0.332, depth * 0.07)
		var root := Blocks.new()
		root.beam(Vector3.ZERO, shin, 0.106, 0.096, Palette.corteza)
		root.beam(shin, toe, 0.079, 0.077, Palette.madera)
		root.box(toe + Vector3(hand * 0.038, -0.005, 0.03), Vector3(0.125, 0.044, 0.099), Palette.madera)
		root.bake(root_joint, cube, "Raíz")
		_roots.append(root_joint)
	sample(0, 1)


func multiplier(age: float) -> int:
	return 4 if age >= EXPOSED_FROM and age < EXPOSED_UNTIL else 2


func sample(age: float, side: int) -> void:
	var t := clampf(age, 0.0, LIFETIME)
	var hand := -1.0 if side < 0 else 1.0
	var first_run := smoothstep(0.0, 1.62, t)
	var getaway := smoothstep(2.98, LIFETIME, t)
	var unfold := smoothstep(1.48, EXPOSED_FROM, t) * (1.0 - smoothstep(EXPOSED_UNTIL, 3.04, t))
	var stride := (1.0 - smoothstep(1.35, 1.63, t)) + smoothstep(2.96, 3.18, t)
	var step_angle := t * TAU * 2.2
	var foot_lift := absf(sin(step_angle)) * 0.069 * stride
	position = Vector3(hand * (0.50 + 2.40 * first_run + 1.10 * getaway),
			0.582 + foot_lift + 0.2 * (1.0 - smoothstep(0.0, 0.32, t)),
			1.68 + 0.28 * first_run + 0.10 * getaway)
	_body.rotation.z = -hand * (0.10 + 0.075 * cos(step_angle)) * stride
	# The kernel rises out of its cup only when the two guards fold back.
	_seed.scale = Vector3.ONE * lerpf(0.53, 1.0, unfold)
	_seed.position.y = lerpf(-0.055, 0.014, unfold)
	for i in _valves.size():
		var valve_side := -1.0 if i == 0 else 1.0
		_valves[i].rotation.z = valve_side * lerpf(0.35, -1.02, unfold)
	for i in _roots.size():
		var phase := PI if i in [1, 2] else 0.0
		_roots[i].rotation.z = hand * 0.62 * sin(step_angle + phase) * stride
		_roots[i].rotation.x = 0.09 * cos(step_angle + phase) * stride
