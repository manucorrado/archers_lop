extends SceneTree
## Shoot actual physics rays through the corners that used to be solid boxes.

const Clearing = preload("res://scripts/clearing.gd")
var clearing := Clearing.new()
var failed := false

func _initialize() -> void:
	_run.call_deferred()

func _ray(from: Vector3, to: Vector3) -> String:
	var query := PhysicsRayQueryParameters3D.create(from, to)
	var hit := clearing.get_world_3d().direct_space_state.intersect_ray(query)
	return clearing.target_id(hit.get("collider"), hit.get("position", to))

func _expect(condition: bool, message: String) -> void:
	if not condition:
		failed = true
		printerr("FAIL: ", message)

func _run() -> void:
	root.add_child(clearing)
	var fresh: Color
	var origin := Vector3(0, 0, Clearing.TARGET_POSITION.z)
	for stage in [1, 5, 9, 10, 15, 20]:
		clearing.sync_encounter({"stage": stage, "hp": 100, "max_hp": 100})
		await physics_frame
		await physics_frame
		var size := clearing._growth()
		var bark: Color = clearing._timber._model.wood[0].tones[0]
		if stage == 1:
			fresh = bark
		_expect((bark.v < fresh.v) == (stage >= 10),
			"The bark changes to dark timber at target 10")
		for side in [-1.0, 1.0]:
			var corner := origin + Vector3(side * 0.99, 0, -0.90) * size
			_expect(_ray(corner + Vector3.UP * 3.3 * size.y, corner + Vector3.UP * 0.8 * size.y) == "",
					"An arrow passes the empty rear corner of target %d" % stage)
		var center := origin + Vector3(0.0, 1.20, 0.0) * size
		_expect(_ray(center + Vector3.RIGHT * 5, center) == "body", "The side bark takes a hit")
		_expect(_ray(center + Vector3.FORWARD * 5, center) == "body", "The rear bark takes a hit")
	for variant in [1, 2]:
		for phase in 3:
			clearing.sync_encounter({"stage": 10, "hp": 100, "max_hp": 100, "core_phase": phase, "fracture_variant": variant})
			await physics_frame
			for id in ["core_%d" % phase, "root_%d" % phase]:
				var spot := clearing.target_center(id)
				_expect(_ray(spot + Vector3.BACK * 4, spot - Vector3.BACK * 0.2) == id,
						"The exposed hollow or root intercepts the shot: %s" % id)
	for variant in [1, 2]:
		await _test_split(variant, origin)
		await _test_collapse(variant)
	if not failed:
		print("PASS: bark corners, both split and fall animations, grounded pieces, live targets and boss sockets.")
	quit(1 if failed else 0)


func _test_split(variant: int, origin: Vector3) -> void:
	var state := {"stage": 5, "hp": 100, "max_hp": 100, "fracture_variant": variant}
	clearing.sync_encounter(state)
	var tree := clearing._timber
	var original := tree.parts.duplicate()
	state.merge({"split": true, "left_hp": 25, "right_hp": 25})
	state.hp = 50
	clearing.sync_encounter(state)
	_expect(tree.parts == original, "The original wood opens in place")
	tree._process(0.42)
	for moving in [true, false]:
		if not moving:
			tree._process(1.0)
		await physics_frame
		await physics_frame
		for id in ["left", "right"]:
			var spot := clearing.target_center(id)
			_expect(_ray(spot + Vector3.BACK * 4, spot - Vector3.BACK) == id,
				"R%d %s aim follows the actual moving wood" % [variant, id])
	var gap := origin + Vector3(0 if variant == 1 else 2.0, 3.2, 0)
	_expect(_ray(gap + Vector3.BACK * 4, gap - Vector3.BACK * 2) == "", "Open space between the halves")
	for id in ["left", "right"]:
		var spot := clearing.target_center(id)
		var feet := Vector3(spot.x * 0.75, 0, origin.z + 2.35)
		var eye := feet + Vector3.UP * 1.65
		var point := Vector3(feet.x, 1.65, origin.z)
		_expect(_ray(eye, eye + eye.direction_to(point) * 3.0) == id, "Each half is reachable with an empty quiver")
	var first := "left" if variant == 1 else "right"
	var other := "right" if variant == 1 else "left"
	state[first + "_hp"] = 0
	state.hp = 25
	clearing.sync_encounter(state)
	tree._process(0.48)
	var index := 1 if first == "left" else 2
	_expect(tree.parts[index].collision_layer == 0, "A falling half stops intercepting hits")
	var spot := clearing.target_center(other)
	await physics_frame
	_expect(_ray(spot + Vector3.BACK * 4, spot - Vector3.BACK) == other, "The survivor remains playable")
	var partial := tree.parts[index].transform
	state[other + "_hp"] = 0
	state.hp = 0
	state.break_wait = Clearing.BREAK_DURATION
	clearing.sync_encounter(state)
	_expect(tree.parts[index].transform.is_equal_approx(partial), "The last hit continues a fall already in motion")
	clearing.set_break_wait(0)
	_check_resting()


func _test_collapse(variant: int) -> void:
	var state := {"stage": 10, "hp": 100, "max_hp": 100, "fracture_variant": variant}
	clearing.sync_encounter(state)
	var tree := clearing._timber
	state.hp = 0
	state.break_wait = Clearing.BREAK_DURATION
	clearing.sync_encounter(state)
	_expect(not clearing._cavities.visible, "Sockets disappear with the broken boss")
	clearing.set_break_wait(Clearing.BREAK_DURATION - 0.62)
	var open := tree.parts[1].transform
	_expect(not open.is_equal_approx(Transform3D.IDENTITY), "Even a single-health target opens before falling")
	clearing.set_break_wait(0)
	_expect(not open.is_equal_approx(tree.parts[1].transform), "Both styles continue past the opening")
	_check_resting()


func _check_resting() -> void:
	for part in clearing._timber.parts.slice(1):
		_expect(part.collision_layer == 0, "Broken timber never intercepts the next shot")
		var hull := part.get_child(1) as CollisionShape3D
		var bottom := INF
		for p: Vector3 in hull.shape.get_faces():
			bottom = minf(bottom, (part.global_transform * p).y)
		_expect(absf(bottom) < 0.025, "Fallen wood rests on the ground, y=%f" % bottom)
