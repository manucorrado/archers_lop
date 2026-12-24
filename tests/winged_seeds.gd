extends SceneTree
## Real ray casts, physical pickups and saves for the falling targets.

const Game := preload("res://scripts/game.gd")
const Run := Game.Run
var game: Game
var failed := false

func _initialize() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		printerr("Use an isolated QA profile for the seed harvest.")
		quit(1)
		return
	_run.call_deferred()

func _check(ok: bool, message: String) -> void:
	if not ok:
		failed = true
		printerr("FAIL: ", message)

func _run() -> void:
	change_scene_to_file("res://main.tscn")
	await scene_changed
	game = current_scene
	game._start_campaign()
	game.set_physics_process(false)
	game.archer.set_physics_process(false)
	game.run.run_seed = 1129
	game.run.sap = 10000
	for id in ["damage", "workshop", "wheel", Run.Paths.SEED_NODE, "capacity", "capacity"]:
		_check(game.run.buy(id), "Reach the harvest with a 56-arrow quiver")
	for stage in [2, 20]:
		game.run.stage = stage
		game.run.hp = game.run.max_hp()
		game.run._start_seed_wave()
		game._sync()
		await physics_frame
		await physics_frame
		_geometry()
		if "--capture" in OS.get_cmdline_user_args():
			await _capture(stage)
		_visibility()
	game._sync()
	await physics_frame
	await physics_frame
	_legacy()
	_harvest()
	await preload("res://tests/stop_test_audio.gd").drain(game)
	if not failed:
		print("PASS: falling seed scale, collision, active waves, partial pickups and historical stock.")
	quit(1 if failed else 0)

func _capture(stage: int) -> void:
	if stage == 20:
		game.archer.camera.rotation.x = deg_to_rad(50)
	await RenderingServer.frame_post_draw
	var frame := root.get_texture().get_image()
	var path := OS.get_environment("ARCHER_QA_DIR").path_join("semillas-%d.png" % stage)
	_check(frame.save_png(path) == OK, "Save " + path)
	game.archer.camera.rotation.x = 0.0

func _geometry() -> void:
	var forest := game.clearing
	var top := 0.0
	for part in forest._timber.parts:
		var shape: ConcavePolygonShape3D = part.get_child(1).shape
		for vertex in shape.get_faces():
			top = maxf(top, vertex.y)
	for id in Run.SEED_IDS:
		var center := forest.target_center(id)
		_check(is_equal_approx(center.y, top), "Start at the highest vertex of the current crown")
		for offset in [Vector3.ZERO, Vector3(0.48, 0.412, 0), Vector3(0.48, -0.3, 0)]:
			var point: Vector3 = center + offset
			var ray := PhysicsRayQueryParameters3D.create(point + Vector3.BACK, point + Vector3.FORWARD)
			var hit := forest.get_world_3d().direct_space_state.intersect_ray(ray)
			_check(forest.target_id(hit.get("collider"), point) == (id if offset.y >= 0 else ""),
				"Aim at the enlarged center and wing, but miss the empty corner")

func _visibility() -> void:
	# Center of each moving target in the starting camera's frustum, sampled at 10 Hz.
	var forest := game.clearing
	for factor in [1.0, 1.15]:
		var visible := [0, 0, 0]
		var sample := game.run.seeds.duplicate(true)
		for step in 100:
			for target in sample:
				target.remaining = target.duration - step * 0.1
			forest.update_falling_seeds(sample, factor)
			for i in sample.size():
				if sample[i].remaining > 0 and game.archer.camera.is_position_in_frustum(forest.target_center(sample[i].id)):
					visible[i] += 1
		print("Tree %d, height %.2f m, visible tenths of a second: " % [game.run.stage, forest._timber.crown_height * factor], visible)
		_check(visible.min() > 0, "All three targets enter the initial field of view")

func _legacy() -> void:
	var old := Run.new()
	old.legacy_seeds = true
	old._start_seed_wave()
	old.manual_impact("seed_0", 10, 15, old.event_serial)
	var saved := old.save_state()
	saved.erase("wave_reward")
	var resumed := Run.new()
	_check(resumed.restore_state(saved) and resumed.seed_drops == {"seed_0": 4}, "Keep old ground stock")
	for id in ["seed_1", "seed_2"]:
		resumed.manual_impact(id, 10, 15, resumed.event_serial)
	_check(resumed.snapshot().seed_bonus == 24 and resumed.seed_drops.seed_2 == 16,
		"Finish a legacy wave under its original terms")
	resumed._start_seed_wave()
	resumed.manual_impact("seed_0", 10, 15, resumed.event_serial)
	_check(resumed.seed_drops.seed_0 == 24 and resumed.seed_drops.get("seed_0_outer") == 20,
		"A new wave adds its two bundles to the existing reserve")
	for invalid in [{"seed_9": 80}, {"seed_0_outer": -1}, {"seed_0": "4"}]:
		saved.seed_drops = invalid
		_check(not resumed.restore_state(saved), "Reject inaccessible or malformed drops")

func _harvest() -> void:
	var control := Run.new()
	_check(control.restore_state(game.run.save_state()), "Same starting equipment for both supply trials")
	control.legacy_seeds = true
	control._start_seed_wave()
	for id in Run.SEED_IDS:
		game.archer.camera.look_at(game.clearing.target_center(id))
		game._shoot()
		_check(game.in_flight.front().id == id, "The bow can reach " + id)
		game._tick_flights(1.0)
		control.manual_impact(id, 10, 15, control.event_serial)
	_check(game.run.seed_drops.size() == 6 and game.run.snapshot().seed_bonus == 240,
		"Three hits scatter the full 240 arrows")
	game.run.arrows = 0
	game.archer.position = game.clearing.seed_drop_position("seed_2")
	_check(game._collect_nearby() and game.run.arrows == 56 and game.run.seed_drops.get("seed_2") == 24,
		"The last hit leaves excess arrows in reach of an empty 56-arrow quiver")
	game.run._start_seed_wave()
	var drops := game.run.seed_drops.duplicate()
	_check(game._save_campaign(), "Save a second wave with old bundles still present")
	for i in 2:
		game._resume_campaign()
		_check(game.run.seed_drops == drops and game.run.seeds.size() == 3 and game.run.pickups.seeds == 56,
			"Continue restores partial supplies and the next wave together")
	game._resume_play()
	_check(_workshop_spent() == 0 and game.run.pickups.seeds == 240 and game.run.workshop_stock == 240,
		"All 240 arrows are recoverable without drawing workshop stock")
	game.run = control
	game.run.arrows = 0
	_check(_workshop_spent() == 216 and game.run.pickups.seeds == 24,
		"Under the old terms the same 240 releases use 216 workshop arrows")

# Isolate supply from travel and production. Spend each quiver before refilling,
# taking seed bundles first, and deduct any unspent workshop arrows at the end.
func _workshop_spent() -> int:
	game.run.workshop_stock = 240
	for i in 240:
		if game.run.arrows == 0:
			if game.run.seed_drops.is_empty():
				game.archer.position = Game.Clearing.WORKSHOP_LANDINGS[0]
			else:
				game.archer.position = game.clearing.seed_drop_position(game.run.seed_drops.keys().front())
			if not game._collect_nearby():
				return -1
		for arrow in game.run.begin_volley():
			game.run.note_shot()
	return game.run.pickups.workshop - game.run.arrows
