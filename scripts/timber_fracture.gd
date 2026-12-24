extends Node3D
## The intact target, the two playable lobes and the fallen timber are the same
## assemblies. Each collider rides its own rigid fragment throughout the split.

signal chips(point: Vector3)

const Grieta := preload("res://scripts/timber_grieta.gd")
const Desgarro := preload("res://scripts/timber_desgarro.gd")
const Timber := preload("res://scripts/timber_trunk.gd")
const Blocks := preload("res://scripts/voxel_blocks.gd")
const BREAK_DURATION := 1.65
const SIZE := Vector3(2.18, 2.47, 1.96)

var variant := 1
var crown_height := 0.0
var parts: Array[StaticBody3D] = []
var _corners: Array[PackedVector3Array] = []
var _cracks: Array[Node3D] = []
var _points: Array[Vector3] = []
var _size := Vector3.ONE
var _model: RefCounted
var _initialized := false
var _split := false
var _finished := false
var _remaining := 0.0
var _down := [false, false]
var _opening := 0.0
var _falls := [0.0, 0.0]
var _wear := 0.0
var _landings: Array[int] = []


func build(cube: BoxMesh, growth: Vector3, stain: float, style: int) -> void:
	variant = style
	_model = Desgarro.new() if style == 2 else Grieta.new()
	_size = SIZE * growth / _model.SIZE
	var stretch := Transform3D(Basis.from_scale(_size), Vector3.ZERO)
	for blocks: Blocks in _model.wood:
		var body := StaticBody3D.new()
		add_child(body)
		body.add_to_group("knot")
		parts.append(body)
		for j in blocks.poses.size():
			blocks.poses[j] = stretch * blocks.poses[j]
			if stain > 0.0:
				blocks.tones[j] = blocks.tones[j].darkened(stain)
		blocks.bake(body, cube, "Madera")
		var collider := CollisionShape3D.new()
		var shape := Timber.collision(blocks, cube)
		collider.shape = shape
		body.add_child(collider)
		_corners.append(Timber.corners(shape) if parts.size() > 1 else PackedVector3Array())
		for corner in _corners.back():
			crown_height = maxf(crown_height, corner.y)
	for seam: Blocks in _model.cracks:
		var origin := seam.poses[0].origin * _size
		_points.append(origin)
		for j in seam.poses.size():
			seam.poses[j] = stretch * seam.poses[j]
		var crack := seam.bake(self, cube, "Fisura", false)
		crack.hide()
		_cracks.append(crack)
	set_process(false)


func aim(id: String) -> Vector3:
	var side := 0 if id == "left" else 1
	return parts[side + 1].to_global(_model.AIM[side] * _size)


func snapshot() -> Dictionary:
	return {"opening": _opening, "left": _falls[0], "right": _falls[1]}


func _valid_pose(saved: Variant) -> bool:
	if not saved is Dictionary:
		return false
	for key in ["opening", "left", "right"]:
		var value: Variant = saved.get(key)
		if not (value is int or value is float) or not is_finite(value) or value < 0 or value > 1:
			return false
	return true


func reset() -> void:
	_initialized = false
	set_process(false)


func sync(state: Dictionary, saved: Variant) -> void:
	var hp := int(state.get("hp", 1))
	_split = state.get("split", false)
	_finished = hp <= 0
	_down[0] = _finished or (_split and int(state.get("left_hp", 0)) <= 0)
	_down[1] = _finished or (_split and int(state.get("right_hp", 0)) <= 0)
	_wear = 1.0 - clampf(float(hp) / maxf(float(state.get("max_hp", 1)), 1.0), 0.0, 1.0)
	for i in parts.size():
		var side := 0 if i == 1 else 1
		var active: bool = not _finished and (not _split or (i != 0 and not _down[side]))
		parts[i].set_meta("target_id", ("left" if side == 0 else "right") if _split else "body")
		parts[i].collision_layer = 1 if active else 0
	var wait := clampf(float(state.get("break_wait", 0.0)), 0.0, BREAK_DURATION)
	if not _initialized or not (_split or _finished):
		_initialized = true
		_remaining = wait
		_opening = 0.0
		_falls = [0.0, 0.0]
		if (_split or _finished) and _valid_pose(saved):
			_opening = saved.opening
			_falls = [float(saved.left) if _down[0] else 0.0, float(saved.right) if _down[1] else 0.0]
		elif _finished:
			# Older saves only recorded the time left until the next tree.
			_advance(BREAK_DURATION - wait, false)
		elif _split:
			_opening = 1.0
			_falls = [1.0 if _down[0] else 0.0, 1.0 if _down[1] else 0.0]
	else:
		_remaining = wait
	if _finished and wait <= 0.0:
		_opening = 1.0
		_falls = [1.0, 1.0]
	_apply_pose()
	set_process(_split and not _finished and _moving())


func _moving() -> bool:
	return _opening < 1.0 or (_down[0] and _falls[0] < 1.0) or (_down[1] and _falls[1] < 1.0)


func _process(delta: float) -> void:
	# The live fifth tree waits for the player's next hit. This node inherits
	# the clearing's pause mode, including while shopping or reading dialogue.
	_advance(delta, true)
	_apply_pose()
	set_process(_moving())


func set_break_wait(remaining: float) -> void:
	if not _finished:
		return
	var dt := _remaining - maxf(0.0, remaining)
	if dt <= 0.0:
		return
	_remaining -= dt
	_advance(dt, true)
	_apply_pose()


func _advance(dt: float, emit: bool) -> void:
	# An early killing hit speeds up the unfinished opening, without jumping
	# a half that was already moving. The final pose holds briefly before reset.
	var length := 0.59 if _finished else 0.92
	var before := _opening
	var fall_time := maxf(0.0, dt - (1.0 - before) * length)
	_opening = minf(1.0, before + dt / length)
	if emit:
		for i in _points.size():
			var at := 0.18 * float(i + 1) / _points.size()
			if before < at and _opening >= at and i % 2 == 0:
				chips.emit(to_global(_points[i]))
	for side in 2:
		if not _down[side]:
			continue
		var prior: float = _falls[side]
		_falls[side] = minf(1.0, prior + fall_time / 0.97)
		if emit:
			for i in range(side + 1, 2 if side == 0 else parts.size()):
				var impact: float = _model.LANDING[i]
				if prior < impact and _falls[side] >= impact:
					_landings.append(i)


func _apply_pose() -> void:
	var reveal := maxf(_wear * 0.58, _opening / 0.17)
	for i in _cracks.size():
		_cracks[i].visible = _opening < 0.18 and i < floori(reveal * _cracks.size())
	for i in range(1, parts.size()):
		var fall: float = _falls[0 if i == 1 else 1]
		if _opening <= 0.0 and fall <= 0.0:
			parts[i].transform = Transform3D.IDENTITY
		else:
			parts[i].transform = _model.pose(i, _opening, fall, _size, _corners[i], _corners[2])
	for i in _landings:
		var mesh := parts[i].get_child(0) as MultiMeshInstance3D
		var point := mesh.to_global(mesh.get_aabb().get_center())
		point.y = 0.10
		chips.emit(point)
	_landings.clear()
