extends Node3D
## R1. The seam follows the same stepped profile on both halves.
const Blocks := preload("res://scripts/voxel_blocks.gd")
const BARK := Color("#533e32")
const WOOD := Color("#976442")
const CUT := Color("#d69e61")
const CORE := Color("#f0c484")
const GREEN := Color("#75845a")
const SEAM := [0, 0, -1, -1, 0, 0, 1, 1, 0, -1, -1, -2, -1, -1, 0, 1, 1, 0, 0, -1, -1, 0]
const DEPTH := [1.12, 1.12, 1.12, 1.12, 0.99, 0.99, 0.83, 0.60, 0.34]
const DX := 0.175
const DY := 0.29
const BASE := 0.47
var cube := BoxMesh.new()
var rng := RandomNumberGenerator.new()
var halves: Array[Node3D] = []
var cracks: Array[Node3D] = []
var debris: Array[Dictionary] = []
var corners: Array[PackedVector3Array] = []


func _ready() -> void:
	rng.seed = 5127
	var mat := StandardMaterial3D.new()
	mat.vertex_color_use_as_albedo = true
	mat.vertex_color_is_srgb = true
	mat.roughness = 1.0
	cube.material = mat
	_roots()
	for side in [-1, 1]:
		_half(side)
	for i in SEAM.size():
		_crack(i)
	for i in 48:
		var y := rng.randf_range(0.65, 6.7)
		_chip(0.61 + (y - BASE) * 0.061, Vector3(0, y, 1.17), 1.0)
	for i in 34:
		_chip(3.13 + rng.randf() * 0.20, Vector3(rng.randf_range(-1, 1), 0.55, 0.93), 1.2)
	for side in [-1, 1]:
		for i in 27:
			_chip(3.88 + side * 0.04 + rng.randf() * 0.08, Vector3(side * rng.randf_range(3.2, 7.0), 0.17, 0.1), 0.65)
	pose(0.0)


func _roots() -> void:
	var b := Blocks.new()
	for i in range(-9, 9):
		var d: float = DEPTH[int(absf(i + 0.5))]
		var x := (i + 0.5) * DX
		b.box(Vector3(x, BASE * 0.5, 0), Vector3(DX, BASE, d * 2), BARK.lerp(WOOD, rng.randf()))
		b.box(Vector3(x, BASE, 0), Vector3(DX, 0.025, d * 1.82), CUT.darkened(absf(sin(i * 2.3)) * 0.16))
		for j in 3:
			var z := rng.randf_range(-d * 0.8, d * 0.8)
			var h := rng.randf_range(0.11, 0.59)
			b.box(Vector3(x, BASE + h / 2, z), Vector3(DX * 0.66, h, 0.095), CORE.lerp(CUT, rng.randf()))
	for s in [-1, 1]:
		b.beam(Vector3(s * 1.07, 0.55, 0), Vector3(s * 2.27, 0.16, 0.53), 0.47, 0.73, BARK)
		b.box(Vector3(s * 2.22, 0.12, 0.53), Vector3(0.69, 0.24, 0.64), WOOD.darkened(0.2))
		b.beam(Vector3(s * 0.59, 0.63, 0.88), Vector3(s * 0.92, 0.26, 1.32), 0.38, 0.40, BARK)
		b.beam(Vector3(s * 0.92, 0.26, 1.32), Vector3(s * 1.93, 0.08, 1.59), 0.28, 0.24, WOOD.darkened(0.2))
	b.bake(self, cube, "Tocón y raíces")


func _half(side: int) -> void:
	var body := Node3D.new()
	add_child(body)
	halves.append(body)
	var b := Blocks.new()
	for row in SEAM.size():
		var y := BASE + DY * (row + 0.5)
		var seam: int = SEAM[row]
		for i in range(seam if side > 0 else -9, 9 if side > 0 else seam):
			var d: float = DEPTH[int(absf(i + 0.5))]
			var x := (i + 0.5) * DX
			# The core reaches the cut. Two thin skins form the bark.
			if i < -3 or i >= 3:
				b.box(Vector3(x, y, 0), Vector3(DX, DY, d * 2 - 0.18), CUT.lerp(CORE, 0.18))
			for z in [-1, 1]:
				b.box(Vector3(x, y, z * (d - 0.045)), Vector3(DX, DY, 0.09), BARK.lerp(WOOD, 0.24 + 0.12 * sin(i * 7.2)))
			if i in [-9, 8]:
				b.box(Vector3(side * 1.58, y, 0), Vector3(0.03, DY, d * 2), BARK)
			if row == SEAM.size() - 1:
				for k in range(-4, 5):
					var ring := Vector2(x, k * d / 4.5).length()
					var tone := CUT.darkened(0.3 if int(ring * 5) % 2 else 0.03)
					b.box(Vector3(x, y + DY / 2, k * d / 4.5), Vector3(DX, 0.06, d / 4.5), tone)
		# Each fiber splits at a different height through the depth. The two
		# surfaces share every offset, so they still mesh when time runs back.
		for j in 17:
			var z := (j - 8) * 2.06 / 17
			var shift := roundi(2.4 * sin(j * 0.72) + 1.6 * sin(j * 2.5)) if j < 16 else 0
			var stagger: float = SEAM[clampi(row + shift, 0, SEAM.size() - 1)]
			var split := DX * (0.25 * seam + 0.75 * stagger) + 0.035 * sin(j * 6.9 + row * 0.41)
			if j == 16 or row == SEAM.size() - 1:
				split = seam * DX
			var edge := side * 3 * DX
			var tone := CORE.lerp(WOOD, 0.13 + 0.26 * sin(j * 4.7 + row * 0.09) + 0.23 * absf(z))
			b.box(Vector3((edge + split) / 2, y, z), Vector3(absf(edge - split), DY, 2.06 / 17), tone)
			if (j * 7 + row * 3) % 17 < 3:
				b.box(Vector3(split, y, z), Vector3(0.032, DY * 0.95, 0.035), tone.lightened(0.2))
		# Narrow pieces of rind end at the fracture on the front.
		b.box(Vector3((seam + side * 0.32) * DX, y, 1.127), Vector3(0.11, DY, 0.024), BARK)
	# Long raised strips follow the continuous exterior of the log.
	for i in range(2, 9):
		var x := side * (i + 0.5) * DX
		var d: float = DEPTH[i]
		var y := BASE
		while y < 6.8:
			var h := minf(6.84 - y, rng.randf_range(0.44, 2.04))
			var tone := BARK.lerp(WOOD, rng.randf_range(0.16, 0.81))
			b.box(Vector3(x, y + h / 2, d), Vector3(rng.randf_range(0.10, 0.17), h, 0.06), tone)
			if i > 3 and DEPTH[i - 1] > d:
				var lip: float = DEPTH[i - 1] - d
				b.box(Vector3(x - side * DX / 2, y + h / 2, d + lip / 2), Vector3(0.023, h, lip), tone.darkened(0.15))
			y += h + rng.randf_range(0.03, 0.12)
	b.beam(Vector3(side * 0.93, 0.59, 0.77), Vector3(side * 1.21, 2.35, 0.54), 0.27, 0.42, BARK)
	b.beam(Vector3(side * 1.05, 4.61, -0.10), Vector3(side * 2.03, 7.12 + side * 0.21, -0.26), 0.40, 0.49, WOOD.darkened(0.17))
	b.box(Vector3(side * 2.03, 7.12 + side * 0.21, -0.26), Vector3(0.36, 0.11, 0.48), CUT)
	b.beam(Vector3(side * 0.63, 5.79, 0), Vector3(side * 1.33, 8.19, -0.09), 0.68, 0.66, WOOD.darkened(0.2))
	b.box(Vector3(side * 1.33, 8.21, -0.09), Vector3(0.67, 0.10, 0.62), CUT)
	for j in 3:
		var shoot := Vector3(side * (0.25 + 0.33 * j), 6.80, 0.83)
		var tip := shoot + Vector3(side * (0.05 + j * 0.04), 0.42 + j * 0.13, 0)
		b.beam(shoot, tip, 0.085, 0.08, GREEN)
		b.box(tip, Vector3(0.31, 0.15, 0.18), GREEN.lightened(0.14), Vector3(0, 0, side * 0.29))
	var hinge := Vector3(side * 1.45, BASE, 0)
	var points := PackedVector3Array()
	for i in b.poses.size():
		b.poses[i].origin -= hinge
		var tr := b.poses[i]
		for v in [Vector3(-1,-1,-1),Vector3(-1,-1,1),Vector3(1,-1,-1),Vector3(1,-1,1),
				Vector3(-1,1,-1),Vector3(-1,1,1),Vector3(1,1,-1),Vector3(1,1,1)]:
			points.append(tr * (v * 0.5))
	corners.append(points)
	b.bake(body, cube, "Mitad")


func _crack(i: int) -> void:
	var b := Blocks.new()
	var x: float = SEAM[i] * DX
	var offset: float = (SEAM[mini(i + 1, SEAM.size() - 1)] - SEAM[i]) * DX
	b.box(Vector3(0, DY / 2, 0), Vector3(0.10, DY, 0.023), Color("#30241f"))
	b.box(Vector3(offset / 2, DY, 0), Vector3(absf(offset) + 0.10, 0.07, 0.023), Color("#30241f"))
	b.box(Vector3(0, DY / 2, 0.016), Vector3(0.039, DY, 0.018), CORE)
	b.box(Vector3(offset / 2, DY, 0.016), Vector3(absf(offset) + 0.039, 0.03, 0.018), CORE)
	var mark := b.bake(self, cube, "Fisura")
	mark.position = Vector3(x, BASE + i * DY, 1.16)
	cracks.append(mark)


func _chip(start: float, point: Vector3, strength: float) -> void:
	var b := Blocks.new()
	var length := rng.randf_range(0.09, 0.30)
	b.box(Vector3.ZERO, Vector3(length, 0.047, 0.054), CUT.lerp(BARK, rng.randf()))
	var piece := b.bake(self, cube, "Astilla", false)
	var velocity := Vector3(rng.randf_range(-3.2, 3.2), rng.randf_range(1.0, 4.4), rng.randf_range(0.1, 1.8)) * strength
	var air := (velocity.y + sqrt(velocity.y * velocity.y + 19.62 * (point.y - 0.03))) / 9.81
	debris.append({"node": piece, "start": start, "point": point, "v": velocity, "air": air, "spin": rng.randf_range(-2.0, 2.0)})


func pose(t: float) -> void:
	for i in cracks.size():
		var rise := clampf((t - 0.60 - i * 0.017) / 0.044, 0.0, 1.0)
		cracks[i].visible = rise > 0 and t < 1.025
		cracks[i].scale.y = maxf(rise, 0.001)
	for i in 2:
		var side := -1 if i == 0 else 1
		var body := halves[i]
		var open := smoothstep(1.0, 1.48 + i * 0.04, t) + 0.085 * sin(PI * smoothstep(1.30, 1.72, t))
		var fall := clampf((t - 3.10 - i * 0.08) / 0.74, 0.0, 1.0)
		var rebound := 0.049 * sin(PI * smoothstep(0.0, 0.22, t - 3.84 - i * 0.08))
		var tilt := (0.32 + i * 0.035) * open
		tilt = lerpf(tilt, 1.54, pow(fall, 1.75)) - rebound
		var yaw := side * 0.47 * open
		body.basis = Basis(Vector3.BACK, -side * tilt) * Basis(Vector3.UP, yaw)
		var low := 0.0
		for p in corners[i]:
			low = minf(low, (body.basis * p).y)
		var y := maxf(BASE * (1.0 - fall), -low) + 1.7 * rebound
		body.position = Vector3(side * (1.45 + 0.13 * open), y, 0)
	for item in debris:
		var piece: Node3D = item.node
		var age: float = t - item.start
		piece.visible = age >= 0
		if not piece.visible:
			continue
		var u := minf(age, item.air)
		piece.position = item.point + item.v * u + Vector3.DOWN * (4.905 * u * u)
		piece.rotation = Vector3(u * 4.0, item.spin * u, item.spin * TAU * (u - item.air))
