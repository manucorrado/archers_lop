extends RefCounted
## R2. The two sides share a stepped cut. At the final blow the crown breaks again.
const Timber := preload("res://scripts/timber_trunk.gd")
const Blocks := preload("res://scripts/voxel_blocks.gd")
const W := 3.15 / 17.0
const H := 6.85
const STUMP := 0.94
const CROWN := 5.57
const RIM := [0.42, 0.62, 0.78, 0.91, 1.01, 1.07, 1.10, 1.12, 1.12, 1.12, 1.10, 1.07, 1.01, 0.91, 0.78, 0.62, 0.42]
# Height of the last unbroken fibre in each column, from the left to the right.
const CUT := [H, H, H, H, H, 5.92, 6.32, 4.71, 4.43, 4.98, 3.36, 3.12, 3.18, 2.78, 1.82, 2.34, 1.68]
const BARK := Color("#563e30")
const RIDGE := Color("#845838")
const HEART := Color("#ce9156")
const FIBRE := Color("#efbb73")
const GREEN := Color("#8da45b")
const LEFT := Vector3(-0.45, 3.1, 0)
const RIGHT := Vector3(0.52, 4.7, 0)
const TOP := Vector3(0.52, 6.5, 0)
const SIZE := Vector3(3.15, H, 2.24)
const LANDING := [0.0, 0.92, 0.68, 0.81]
const AIM := [Vector3(-0.74, 3.35, 1.0), Vector3(0.93, 4.63, 0.9)]
var wood := [Blocks.new(), Blocks.new(), Blocks.new(), Blocks.new()]
var cracks: Array[Blocks] = []
var rng := RandomNumberGenerator.new()


func _init() -> void:
	rng.seed = 515
	for i in 17:
		_column(i)
	_branches()
	_fissure()


func _column(i: int) -> void:
	var x := (i - 8) * W
	var z: float = RIM[i]
	var cut: float = CUT[i]
	var bark := BARK.lerp(RIDGE, rng.randf_range(0.08, 0.80))
	_strip(0, x, z, 0.0, STUMP, bark)
	_strip(1, x, z, STUMP, cut, bark)
	_strip(2, x, z, cut, CROWN, bark)
	_strip(3, x, z, maxf(CROWN, cut), H, bark)
	var upper := 1 if cut == H else 3
	if cut < H:
		_splinters(x, cut, z)
	# Growth rings and the darker rim remain attached to their own fragments.
	for j in 17:
		var depth := (j - 8) * z / 8.5
		var radius := Vector2(x / 1.58, depth / 1.12).length()
		var tint := HEART.darkened(0.23 if int(radius * 10) % 3 == 0 else 0.02)
		if j in [0, 16] or i in [0, 16]:
			tint = RIDGE
		wood[upper].box(Vector3(x, H + 0.025, depth), Vector3(W, 0.05, z / 8.5), tint)
		wood[0].box(Vector3(x, STUMP - 0.015, depth), Vector3(W, 0.034, z / 8.5), tint)
		if cut < H:
			wood[1].box(Vector3(x, cut - 0.018, depth), Vector3(W, 0.04, z / 8.5), tint.lightened(0.08))


func _splinters(x: float, cut: float, z: float) -> void:
	# These fibres start buried inside the opposite half. Sliding the halves
	# apart reveals different lengths of torn sapwood along the whole depth.
	for j in 11:
		var up := rng.randf() > 0.44
		var sign_y := 1.0 if up else -1.0
		var k := 1 if up else (2 if cut < CROWN else 3)
		var depth := (j - 5) * z / 5.9
		var length := minf(H - cut - 0.06, 0.08 + pow(rng.randf(), 2.2) * 0.62)
		var color := HEART.lerp(FIBRE, rng.randf()).darkened(rng.randf_range(0, 0.17))
		var base := Vector3(x + rng.randf_range(-0.02, 0.02), cut, depth)
		wood[k].box(base + Vector3.UP * sign_y * length * 0.24, Vector3(0.124, length * 0.56, 0.123), color)
		wood[k].box(base + Vector3.UP * sign_y * length * 0.71, Vector3(0.063, length * 0.58, 0.074), color.lightened(0.08))


func _strip(k: int, x: float, z: float, low: float, high: float, bark: Color) -> void:
	if high <= low:
		return
	var h := high - low
	var middle := (high + low) * 0.5
	# A solid amber core under thin strips of bark exposes real end grain at the tear.
	var core := HEART.lerp(FIBRE, rng.randf_range(0.0, 0.6))
	wood[k].box(Vector3(x, middle, 0), Vector3(W, h, z * 1.96), core)
	for side in [-1, 1]:
		wood[k].box(Vector3(x, middle, side * z * 0.982), Vector3(W, h, 0.052), bark)
		var y := low
		while y < high - 0.06:
			var length := minf(high - y, rng.randf_range(0.36, 1.64))
			var offset := rng.randf_range(-0.027, 0.027)
			wood[k].box(Vector3(x + offset, y + length * 0.5, side * (z + 0.018)),
				Vector3(W * rng.randf_range(0.42, 0.77), length * 0.93, 0.044),
				bark.lerp(RIDGE, rng.randf_range(0.08, 0.85)))
			y += length
	# Cover the curved exterior risers, keeping the inward-facing torn faces pale.
	var i := roundi(x / W) + 8
	for side in [-1, 1]:
		var neighbor: int = i + side
		var outer := float(RIM[neighbor]) if neighbor >= 0 and neighbor < 17 else 0.0
		if z > outer:
			for front in [-1, 1]:
				wood[k].box(Vector3(x + side * W * 0.49, middle, front * (outer + z) / 2.0),
					Vector3(0.017, h, z - outer), bark)
		if neighbor < 0 or neighbor >= 17:
			continue
		var bottom := maxf(low, CUT[neighbor]) if k == 1 else low
		var top := high if k == 1 else minf(high, CUT[neighbor])
		if k == 0 or top <= bottom:
			continue
		for lane in 8:
			var span := (top - bottom) * rng.randf_range(0.45, 0.97)
			var base := bottom + rng.randf_range(0.0, top - bottom - span)
			wood[k].box(Vector3(x + side * W * 0.5, base + span / 2.0, (lane - 3.5) * z / 4.5),
				Vector3(0.008, span, 0.078), core.darkened(rng.randf_range(0.06, 0.24)))


func _branches() -> void:
	for side in [-1, 1]:
		for front in [-1, 1]:
			var knee := Vector3(side * 1.37, 0.37, front * 0.86)
			wood[0].beam(Vector3(side * 0.74, 0.73, 0), knee, 0.65, 0.61, BARK)
			wood[0].beam(knee, Vector3(side * 2.07, 0.13, front * 1.38), 0.33, 0.39, RIDGE.darkened(0.17))
		var p := 1 if side < 0 else 3
		var tip := Vector3(side * 1.65, 7.83 + side * 0.12, -0.09)
		wood[p].beam(Vector3(side * 1.02, 6.25, -0.22), tip, 0.49, 0.54, RIDGE.darkened(0.23))
		wood[p].box(tip, Vector3(0.53, 0.09, 0.55), HEART)
		for j in 3:
			var shoot := Vector3(side * (0.95 + 0.19 * j), H, -0.26)
			if j == 2:
				shoot = tip
			var leaf := shoot + Vector3(side * 0.22, 0.39 + 0.11 * (j % 2), 0)
			wood[p].beam(shoot, leaf, 0.075, 0.075, GREEN.darkened(0.24))
			wood[p].box(leaf + Vector3(side * 0.12, 0, 0), Vector3(0.35, 0.15, 0.21), GREEN)
			wood[p].box(leaf + Vector3(-side * 0.09, 0.09, 0), Vector3(0.22, 0.12, 0.18), GREEN.lightened(0.17))
		var elbow := Vector3(side * 1.42, 5.88, 0.04)
		wood[p].beam(elbow, elbow + Vector3(side * 0.72, 0.92, 0), 0.26, 0.31, BARK)
		wood[p].box(elbow + Vector3(side * 0.73, 0.93, 0), Vector3(0.29, 0.06, 0.32), HEART)


func _fissure() -> void:
	for i in range(5, 17):
		var seam := Blocks.new()
		var x := (i - 8.5) * W
		var a: float = CUT[i - 1]
		var b: float = CUT[i]
		var z := maxf(RIM[i - 1], RIM[i]) + 0.068
		for width in [0.09, 0.037]:
			var color := BARK.darkened(0.68) if width > 0.05 else FIBRE
			seam.box(Vector3(x, (a + b) / 2, z), Vector3(width, absf(a - b) + width, 0.024), color)
			seam.box(Vector3(x + W / 2, b, z), Vector3(W, width, 0.024), color)
			z += 0.015
		cracks.append(seam)


func _turn(center: Vector3, angles: Vector3, drift: Vector3) -> Transform3D:
	var basis := Basis.from_euler(angles)
	return Transform3D(basis, center + drift - basis * center)


func _fall(t: float, start: float, end: float) -> float:
	var p := clampf((t - start) / (end - start), 0, 1)
	return p * p


# The crown rides the sliding wedge until its blow lands. At that point
# the wedge rolls forward while the crown tips over it and lands separately.
func pose(i: int, opening: float, falling: float, size: Vector3, points: PackedVector3Array, wedge_points: PackedVector3Array) -> Transform3D:
	var shift := smoothstep(0.14, 0.77, opening)
	var slide := smoothstep(0.14, 0.91, opening)
	if i == 1:
		var fall := _fall(falling, 0.22, 0.92)
		var left := _turn(LEFT * size, Vector3(0.03 * fall, -0.39 * shift, 1.37 * fall + 0.06 * shift),
			Vector3(-0.24 * shift - 3.57 * fall, 0, -0.45 * fall) * size)
		left.origin.y = Timber.height(points, left.basis) + STUMP * size.y * (1.0 - fall)
		return left
	var drop := _fall(opening, 0.20, 0.86)
	var settle := sin(PI * smoothstep(0.86, 1.0, opening))
	var torn := _turn(RIGHT * size, Vector3(0.01 * slide, 0.47 * shift, -0.25 * slide),
		Vector3(2.46 * shift, 0, 0.19 * shift) * size)
	torn.origin.y = lerpf(torn.origin.y, Timber.height(wedge_points, torn.basis), drop) + settle * 0.09 * size.y
	if i == 2:
		var roll := _fall(falling, 0.02, 0.68)
		var lower := _turn(torn * (RIGHT * size), Vector3(0.0, -0.47, 0.0) * roll,
			Vector3(0.42, 0, 1.56) * size * roll) * torn
		lower = _turn(lower * (RIGHT * size), Vector3(0, 0, -1.32 * roll), Vector3.ZERO) * lower
		lower.origin.y = lerpf(torn.origin.y, Timber.height(points, lower.basis), smoothstep(0, 0.14, roll))
		return lower
	var fall := _fall(falling, 0.02, 0.81)
	var upper := _turn(torn * (TOP * size), Vector3(-0.01, -0.47, 0.0) * fall,
		Vector3(3.64, 0, -0.37) * size * smoothstep(0.02, 0.81, falling)) * torn
	var roll := 0.25 * fall - 0.53 * sin(PI * fall)
	upper = _turn(upper * (TOP * size), Vector3(0, 0, roll), Vector3.ZERO) * upper
	upper.origin.y = lerpf(upper.origin.y, Timber.height(points, upper.basis), fall)
	return upper
