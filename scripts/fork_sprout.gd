extends Node3D
## Pareja de sámaras del árbol 15. La raíz es el centro apuntable.

const Blocks := preload("res://scripts/voxel_blocks.gd")
const PALETTE := preload("res://assets/paleta_claro.tres")
const AMBER := Color("#e4ac50")
const Wave := preload("res://scripts/fork_wave.gd")
const LIFETIME := Wave.LIFE

var hull := Node3D.new()
var blade := Node3D.new()
var spur := Node3D.new()
var rim := StandardMaterial3D.new()


func _ready() -> void:
	var wood := StandardMaterial3D.new()
	wood.vertex_color_use_as_albedo = true
	wood.vertex_color_is_srgb = true
	wood.roughness = 1.0
	var cube := BoxMesh.new()
	cube.material = wood
	hull.name = "Nuez"
	add_child(hull)
	var shell := Blocks.new()
	# Three stepped sections form a nut with a heavy base and a pinched neck.
	shell.box(Vector3.ZERO, Vector3(0.39, 0.27, 0.29), PALETTE.corteza)
	shell.box(Vector3(0, -0.15, 0), Vector3(0.31, 0.11, 0.23), PALETTE.madera.darkened(0.27))
	shell.box(Vector3(0, -0.225, 0), Vector3(0.16, 0.08, 0.16), PALETTE.corteza)
	shell.box(Vector3(0, 0.14, 0), Vector3(0.31, 0.10, 0.23), PALETTE.madera)
	shell.box(Vector3(0, 0.21, 0), Vector3(0.14, 0.07, 0.14), PALETTE.follaje)
	# Sap stays visible from either face as the body rolls around its stem.
	for face: int in [-1, 1]:
		shell.box(Vector3(0, -0.025, face * 0.15), Vector3(0.27, 0.17, 0.038), AMBER)
		shell.box(Vector3(-0.02, 0.077, face * 0.151), Vector3(0.17, 0.08, 0.042), AMBER.lightened(0.18))
		shell.box(Vector3(0.02, -0.13, face * 0.132), Vector3(0.16, 0.07, 0.04), AMBER.darkened(0.13))
	shell.bake(hull, cube, "Cáscara y savia")
	# Thin, light bevels read against both bark and foliage. They turn with
	# the hull and leave the aim point and the collision radius untouched.
	rim.albedo_color = Color("#ffedb5")
	rim.emission_enabled = true
	rim.emission = Color("#ffcd5c")
	var trim := BoxMesh.new()
	trim.material = rim
	var edge := Blocks.new()
	for side in [-1, 1]:
		edge.box(Vector3(side * 0.19, 0, 0), Vector3(0.038, 0.27, 0.31), Color.WHITE)
		edge.box(Vector3(0, side * 0.13, 0), Vector3(0.40, 0.035, 0.31), Color.WHITE)
	edge.bake(hull, trim, "Borde de savia", false)

	blade.position = Vector3(0.05, 0.16, 0)
	blade.name = "Pala larga"
	hull.add_child(blade)
	var wing := Blocks.new()
	var leaf: Color = PALETTE.brotes.lerp(PALETTE.pluma, 0.54)
	# A stepped trailing edge and a darker vein read as a maple wing in silhouette.
	wing.box(Vector3(0.075, 0.038, 0), Vector3(0.17, 0.08, 0.08), PALETTE.brotes)
	wing.box(Vector3(0.17, 0.077, 0), Vector3(0.11, 0.13, 0.072), leaf)
	wing.box(Vector3(0.261, 0.10, 0), Vector3(0.095, 0.17, 0.072), leaf)
	wing.box(Vector3(0.347, 0.135, 0), Vector3(0.093, 0.20, 0.067), leaf)
	wing.box(Vector3(0.429, 0.18, 0), Vector3(0.083, 0.19, 0.065), leaf.lightened(0.10))
	wing.box(Vector3(0.489, 0.218, 0), Vector3(0.05, 0.105, 0.06), PALETTE.pluma)
	wing.beam(Vector3(0.06, 0.058, 0.046), Vector3(0.465, 0.22, 0.04),
			0.035, 0.025, PALETTE.brotes)
	wing.bake(blade, cube, "Membrana y nervadura")

	spur.name = "Brote plegado"
	spur.position = Vector3(-0.05, 0.17, -0.028)
	hull.add_child(spur)
	var bud := Blocks.new()
	bud.box(Vector3(-0.06, 0.045, 0), Vector3(0.14, 0.09, 0.09), PALETTE.follaje)
	bud.box(Vector3(-0.14, 0.10, 0), Vector3(0.12, 0.10, 0.07), PALETTE.brotes)
	bud.box(Vector3(-0.20, 0.154, 0), Vector3(0.07, 0.08, 0.06), PALETTE.brotes.lightened(0.09))
	bud.bake(spur, cube, "Hojas jóvenes")
	sample(0, -1)


func sample(age: float, side: int) -> void:
	var t := clampf(age, 0.0, LIFETIME)
	var progress := t / LIFETIME
	var unfurl := smoothstep(0.0, 0.45, t)
	var tuck := smoothstep(LIFETIME - 0.45, LIFETIME, t)
	var travel := 3.25 + 4.35 * progress
	var height: float
	var depth: float
	var phase: float
	if side < 0:
		phase = t * TAU / 1.3
		height = 0.92 + 0.57 * sin(progress * PI) + 0.11 * sin(phase)
		depth = 1.32 + progress * 0.50 + 0.13 * sin(phase)
		hull.rotation = Vector3(0.09 * cos(phase), -0.22 + 0.19 * cos(phase), 0.18 * sin(phase))
		blade.rotation = Vector3(0.44 * sin(phase), 0.12 * cos(phase), lerpf(0.90, -0.14, unfurl) + 0.16 * sin(phase) + 0.60 * tuck)
		spur.rotation.z = -0.20 - 0.23 * sin(phase)
	else:
		# The body turns in the viewing plane, while the asymmetrical wing folds
		# against the shell on each landing and opens wide at the top of a hop.
		var hop := fmod(t / 0.93, 1.0)
		var lift := 4.0 * hop * (1.0 - hop)
		height = 0.52 + lift * 0.40 + (1.0 - unfurl) * 0.40
		depth = 1.32 + progress * 0.58 - lift * 0.055
		hull.rotation = Vector3(0.07 * lift, 0.18, -TAU * t / 1.86)
		blade.rotation = Vector3(0.28 * lift, 0.08, 0.78 - 0.72 * lift + 0.45 * tuck)
		spur.rotation.z = -0.38 + 0.33 * lift
	position = Vector3(side * travel, height, depth)


func launch(age: float, side: int, origin: Vector3) -> void:
	sample(age, side)
	rim.emission_energy_multiplier = 0.22 + 1.8 * (1.0 - smoothstep(Wave.DETACHED, 0.8, age))
	# The glider retains some launch height. The nut always lands on the ground.
	if side < 0:
		position.y += (origin.y - 0.85) * (1.0 - clampf(age / LIFETIME, 0.0, 1.0))
	var emergence := smoothstep(0.0, 0.65, age)
	position = origin.lerp(position, emergence) + Vector3.UP * sin(emergence * PI) * 0.32
	if side > 0 and origin.y > 8.0:
		# From the crown the nut needs longer to fall. Join its second ground
		# contact continuously, then keep the usual bouncing path.
		var landing := 1.86
		if age < landing:
			var t := clampf(age / landing, 0.0, 1.0)
			position.y = lerpf(origin.y, 0.52, t * t) + 0.32 * sin(t * PI)
	scale = Vector3.ONE * lerpf(0.20, 1.0, emergence)


func multiplier(_age: float) -> int:
	return Wave.MULTIPLIER
