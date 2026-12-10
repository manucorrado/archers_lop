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
	for tree in range(10, Run.HEALTH.size() + 1):
		var sample := Run.new()
		sample.stage = tree
		sample.hp = sample.max_hp()
		sample.damage_part(10_000, "body", "bow")
		if sample.sap != 509:
			_fail("Packed sap rate changed at tree %d" % tree)
			return
	if scene == "res://main.tscn":
		if not _write_notices(profile):
			_fail("Cannot write engine notices")
			return
		var run := Run.new()
		run.stage = Run.HEALTH.size()
		run.hp = 1
		run.damage_part(1, "body", "bow")
		var checkpoint := {"run": run.save_state(), "pose": {}, "brizno": {}, "shot_wait": 0.0,
			"branch_wait": 0.0, "recovery_wait": 0.0, "break_wait": 0.0, "in_flight": []}
		if Save.has_campaign() or not Save.store_campaign(checkpoint) \
				or DirAccess.copy_absolute(ProjectSettings.globalize_path(Save.SLOTS[0]), profile + "/arbol20.save") != OK:
			_fail("Cannot prepare the isolated prestige checkpoint")
			return
	if change_scene_to_file(scene) != OK:
		_fail("Cannot start " + scene)
		return
	await scene_changed
	await physics_frame
	if scene == "res://main.tscn":
		current_scene._resume_campaign()
		if current_scene.view != "end" or current_scene.run.pending_prestige_medals() != 3:
			_fail("The packaged campaign cannot resume at the prestige choice")
			return
		# Also check the ordinary interaction in the clearing. The end-of-lap
		# shortcut alone did not catch the missing entry in 0.17.
		current_scene.run = Run.new()
		current_scene.archer.position = current_scene.clearing.BRIZNO_POSITION + Vector3(0, 0, 1)
		current_scene._redraw_world()
		current_scene._set_view("play")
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
