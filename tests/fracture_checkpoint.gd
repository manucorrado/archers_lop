extends SceneTree
## Exercise the same pause, disk save and resume paths used by the campaign.
const Run := preload("res://scripts/run.gd")
const Save := preload("res://scripts/save_data.gd")
var failed := false


func _initialize() -> void:
	_test.call_deferred()


func _check(ok: bool, message: String) -> void:
	if not ok:
		printerr("FAIL: ", message)
		failed = true


func _test() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		push_error("Use an isolated profile")
		quit(1)
		return
	change_scene_to_file("res://main.tscn")
	await scene_changed
	var game = current_scene
	game._start_campaign()
	for reverse in [false, true]:
		game.run = Run.new()
		game.run.reverse_fractures = reverse
		game.run.stage = 5
		game.run.hp = game.run.max_hp()
		game._redraw_world()
		game.run.damage_part(game.run.hp, "body", "bow")
		game._after_damage(0)
		for frame in 15:
			await process_frame
		game._set_view("pause")
		var pose: Dictionary = game.clearing.fracture_pose()
		_check(pose.opening > 0 and pose.opening < 1, "The split must be moving when paused")
		_check(game._save_campaign(), "Save halfway through the opening")
		for frame in 4:
			await process_frame
		_check(game.clearing.fracture_pose() == pose, "Pause freezes the moving halves")
		game._resume_campaign()
		_check(game.run.reverse_fractures == reverse and game.clearing.fracture_pose() == pose,
			"Continue restores the same break and opening")
		game._resume_play()
		game.run.damage_part(game.run.left_hp, "left", "bow")
		game._after_damage(1)
		for frame in 54:
			await process_frame
		game._set_view("pause")
		pose = game.clearing.fracture_pose()
		_check(pose.left > 0 and pose.left < 1 and pose.right == 0, "Only the defeated half falls")
		_check(game._save_campaign(), "Save the first falling half")
		game._resume_campaign()
		_check(game.clearing.fracture_pose() == pose and game.run.right_hp > 0, "Restore the surviving target")
		game._resume_play()

	# The final summary is logically available as soon as HP reaches zero.
	# A pause or disk resume during that fall must still show the rest of it.
	game.run = Run.new()
	game.run.stage = 20
	game.run.hp = 1
	game._redraw_world()
	game.run.damage_part(1, "body", "bow")
	game._after_damage(0)
	for frame in 51:
		await physics_frame
	game._set_view("pause")
	var remaining: float = game.break_wait
	var saved: Dictionary = game.clearing.fracture_pose()
	_check(remaining > 0 and saved.left > 0 and saved.left < 1, "Final fall is in progress")
	_check(game._save_campaign(), "Save the final fall")
	game._resume_campaign()
	_check(game.view == "play" and game.break_wait == remaining and game.clearing.fracture_pose() == saved,
		"Continue shows the remaining fall before the summary")
	for frame in 120:
		await physics_frame
	_check(game.view == "end" and game.run.pending_prestige_medals() == 3, "The summary opens after the fall")
	var legacy := Save.load_campaign()
	legacy.run.erase("reverse_fractures")
	legacy.erase("fracture_pose")
	legacy.break_wait = 0.325
	_check(Save.store_campaign(legacy), "Write a pre-0.17 checkpoint")
	game._resume_campaign()
	_check(is_equal_approx(game.break_wait, game.clearing.BREAK_DURATION / 2.0), "Scale legacy time to the new duration")
	for frame in 80:
		await physics_frame
	_check(game.view == "end", "The old checkpoint can finish")
	await preload("res://tests/stop_test_audio.gd").drain(game)
	unload_current_scene()
	await process_frame
	if not failed:
		print("PASS: both splits, partial falls, pause, campaign save, final summary and legacy recovery.")
	quit(1 if failed else 0)
