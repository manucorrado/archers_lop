extends RefCounted
## R1. The seam follows the same stepped profile on both halves.
const Timber := preload("res://scripts/timber_trunk.gd")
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
const SIZE := Vector3(3.15, 6.85, 2.24)
const LANDING := [0.0, 0.80, 0.86]
const AIM := [Vector3(-0.74, 3.35, 1.0), Vector3(0.74, 3.35, 1.0)]
var rng := RandomNumberGenerator.new()
var wood := [Blocks.new(), Blocks.new(), Blocks.new()]
var cracks: Array[Blocks] = []


func _init() -> void:
	rng.seed = 5127
	_roots()
	for side in [-1, 1]:
		_half(side)
	for i in SEAM.size():
		_crack(i)


func _roots() -> void:
	var b: Blocks = wood[0]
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


func _half(side: int) -> void:
	var b: Blocks = wood[1 if side < 0 else 2]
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


func _crack(i: int) -> void:
	var b := Blocks.new()
	var x: float = SEAM[i] * DX
	var offset: float = (SEAM[mini(i + 1, SEAM.size() - 1)] - SEAM[i]) * DX
	b.box(Vector3(0, DY / 2, 0), Vector3(0.10, DY, 0.023), Color("#30241f"))
	b.box(Vector3(offset / 2, DY, 0), Vector3(absf(offset) + 0.10, 0.07, 0.023), Color("#30241f"))
	b.box(Vector3(0, DY / 2, 0.016), Vector3(0.039, DY, 0.018), CORE)
	b.box(Vector3(offset / 2, DY, 0.016), Vector3(absf(offset) + 0.039, 0.03, 0.018), CORE)
	for j in b.poses.size():
		b.poses[j].origin += Vector3(x, BASE + i * DY, 1.17)
	cracks.append(b)


# Pivots use the grown tree dimensions. Rotate the actual wood in world units,
# so a tall trunk keeps its length even when it lies flat on the ground.
func pose(i: int, opening: float, falling: float, size: Vector3, points: PackedVector3Array, _wedge: PackedVector3Array) -> Transform3D:
	var side := -1 if i == 1 else 1
	var spread := smoothstep(0.15, 0.83, opening) + 0.085 * sin(PI * smoothstep(0.65, 1.0, opening))
	var fall := clampf((falling - (i - 1) * 0.06) / 0.80, 0.0, 1.0)
	var bounce := 0.049 * sin(PI * smoothstep(0.80, 0.94, falling - (i - 1) * 0.06))
	var tilt := lerpf((0.32 + (i - 1) * 0.035) * spread, 1.54, pow(fall, 1.75)) - bounce
	var basis := Basis(Vector3.BACK, -side * tilt) * Basis(Vector3.UP, side * 0.47 * spread)
	var hinge := Vector3(side * 1.45, BASE, 0) * size
	var offset := hinge + Vector3(side * 0.13 * spread * size.x, -hinge.y * fall, 0) - basis * hinge
	offset.y = maxf(offset.y, Timber.height(points, basis)) + 1.7 * bounce * size.y
	return Transform3D(basis, offset)
