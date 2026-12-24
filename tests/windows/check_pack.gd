extends SceneTree
## Run with the editor's --main-pack against the embedded Windows package.
## The campaign check also produces the synthetic save shipped in the test ZIP.

const Run := preload("res://scripts/run.gd")
const Save := preload("res://scripts/save_data.gd")
const ROOM := "res://practice/practice_room.tscn"
const STUDY := "res://practice/semillero/estudio.tscn"


func _initialize() -> void:
	_check.call_deferred()


func _check() -> void:
	var args := OS.get_cmdline_user_args()
	var scene: String = ProjectSettings.get_setting_with_override("application/run/main_scene")
	var version: String = ProjectSettings.get_setting("application/config/version")
	var profile := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if args.size() != 2 or version != args[0] or scene != args[1] or profile.is_empty() \
			or not OS.get_user_data_dir().begins_with(profile + "/"):
		_fail("Unexpected version, scene or player profile: " + version + " " + scene)
		return
	# Renaming the title must not strand existing campaigns or settings.
	if ProjectSettings.get_setting("application/config/name") != "Archers Lop" or Run.HEALTH.size() != 20:
		_fail("Wrong title or final demo tree")
		return
	if OS.get_name() == "Windows" and not OS.get_user_data_dir().ends_with("/Godot/app_userdata/El arquero del claro"):
		_fail("The Windows build lost its original save directory")
		return
	if ResourceLoader.exists(ROOM) != (scene == ROOM) or ResourceLoader.exists(STUDY) != (scene == STUDY) \
			or FileAccess.file_exists("res://practice/scenarios/dano.json") != (scene == ROOM):
		_fail("Incorrect private content for " + scene)
		return
	var hashes := PackedStringArray()
	for name in DirAccess.get_files_at("res://scripts"):
		if not name.ends_with(".gdc"):
			continue
		var digest := FileAccess.get_sha256("res://scripts/" + name)
		if digest.is_empty():
			_fail("Missing packaged script " + name)
			return
		hashes.append(name + "=" + digest)
	if hashes.is_empty():
		_fail("No compiled game scripts to compare")
		return
	# Inspect the actual packed rules in all three builds, including the study.
	var previous_income := 0
	for tree in range(1, Run.HEALTH.size() + 1):
		var sample := Run.new()
		sample.stage = tree
		sample.hp = sample.max_hp()
		if sample.damage() != 10 or sample.volley_damage() != 10:
			_fail("Unpurchased damage in the packed game at tree %d" % tree)
			return
		if tree < 10:
			continue
		sample.damage_part(1_000, "body", "bow")
		if (tree == 10 and sample.sap != 2_207) or sample.sap < previous_income:
			_fail("Packed sap rate fell at tree %d" % tree)
			return
		previous_income = sample.sap
	if scene == "res://main.tscn":
		if not _write_notices(profile):
			_fail("Cannot write engine notices")
			return
		var run := Run.new()
		run.stage = 5
		run.hp = 0
		run.prepare_gifts()
		if run.gift_offer != ["D10", "D08", "D12"] or run.gift_trial != 64 or run.fork_trial != 1:
			_fail("Packed campaign is missing the 0.23 rewards")
			return
		run = Run.new()
		run.stage = Run.FIRST_PRESTIGE_STAGE
		run.hp = 1
		run.core_phase = 2
		run.core_hit = true
		var checkpoint := {"run": run.save_state(), "pose": {"x": 0.0, "z": 5.0, "yaw": 0.0, "pitch": 0.0}, "brizno": {}, "shot_wait": 0.0,
			"branch_wait": 0.0, "recovery_wait": 0.0, "break_wait": 0.0, "in_flight": []}
		if Save.has_campaign() or not Save.store_campaign(checkpoint) \
				or DirAccess.copy_absolute(ProjectSettings.globalize_path(Save.SLOTS[0]), profile + "/arbol10.save") != OK:
			_fail("Cannot prepare the isolated prestige checkpoint")
			return
	if change_scene_to_file(scene) != OK:
		_fail("Cannot start " + scene)
		return
	await scene_changed
	await physics_frame
	if scene == "res://main.tscn":
		current_scene._resume_campaign()
		if current_scene.view != "pause" or current_scene.run.stage != Run.FIRST_PRESTIGE_STAGE or current_scene.run.hp != 1:
			_fail("The packaged campaign cannot resume before the first prestige")
			return
		current_scene._resume_play()
		var pose: Dictionary = current_scene.archer.save_pose()
		var aim: Vector3 = current_scene.archer.camera.global_position.direction_to(current_scene.clearing.target_center("body"))
		pose.yaw = atan2(-aim.x, -aim.z)
		pose.pitch = asin(aim.y)
		current_scene.archer.restore_pose(pose)
		Input.action_press("shoot")
		for frame in 180:
			if current_scene.view == "gift":
				break
			await physics_frame
		Input.action_release("shoot")
		if current_scene.view != "gift":
			_fail("The last hit of tree 10 must lead to the card choice")
			return
		current_scene._choose_gift(current_scene.run.gift_offer[0])
		if current_scene.view != "invitation" or root.get_camera_3d() == current_scene.archer.camera:
			_fail("The packaged campaign must show Brizno in the clearing")
			return
		var skip := InputEventAction.new()
		skip.action = "pause"
		skip.pressed = true
		root.push_input(skip, true)
		await process_frame
		if current_scene.view != "end" or current_scene.run.pending_prestige_medals() != 3 \
				or root.get_camera_3d() != current_scene.archer.camera:
			_fail("Skipping the invitation must restore the player camera and offer the first prestige")
			return
		# Also check the ordinary interaction in the clearing. The end-of-lap
		# shortcut alone did not catch the missing entry in 0.17.
		current_scene._continue_act()
		if current_scene.view != "play" or current_scene.run.stage != 11 or current_scene.run.hp <= 0:
			_fail("Continuing after the introduction must unlock Brizno at tree 11")
			return
		current_scene.archer.position = current_scene.clearing.BRIZNO_POSITION + Vector3(0, 0, 1)
		current_scene._redraw_world()
		for down in [true, false]:
			var key := InputEventKey.new()
			key.keycode = KEY_E
			key.physical_keycode = KEY_E
			key.pressed = down
			root.push_input(key, true)
			await process_frame
		if current_scene.view != "brizno" or current_scene.hud.submenu != "prestige":
			_fail("The packaged campaign cannot open prestige from Brizno")
			return
	print("PASS: ", version, " ", scene, " +1 shot/s costs ", Run.TREE.rate_flat.costs[0])
	var report := FileAccess.open(profile + "/scripts.sha256", FileAccess.WRITE)
	report.store_line("\n".join(hashes))
	report.close()
	unload_current_scene()
	await process_frame
	await process_frame
	# Fixed-FPS checks can finish before the audio thread releases the last shot.
	OS.delay_msec(100)
	await process_frame
	quit()


func _write_notices(profile: String) -> bool:
	var file := FileAccess.open(profile + "/GODOT.txt", FileAccess.WRITE)
	if not file:
		return false
	file.store_line("Godot Engine · https://godotengine.org/license/")
	file.store_line(Engine.get_license_text())
	for component in Engine.get_copyright_info():
		file.store_line("\n" + component.name)
		for part in component.parts:
			file.store_line(", ".join(part.copyright))
			file.store_line(part.license)
	var licenses := Engine.get_license_info()
	for id in licenses:
		file.store_line("\n" + id + "\n" + licenses[id])
	file.flush()
	return file.get_error() == OK


func _fail(message: String) -> void:
	push_error(message)
	quit(1)
