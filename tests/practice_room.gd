extends SceneTree
## Drive the room through its controls and keep a separate campaign as a witness.

const Save := preload("res://scripts/save_data.gd")
const Preferences := preload("res://scripts/play_preferences.gd")
const Room := preload("res://practice/practice_room.gd")
const ROOM_SCENE := "res://practice/practice_room.tscn"
var room: Room
var failed := false


func _initialize() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		printerr("Use tests/run-tests.ps1 to isolate the player profile.")
		quit(1)
		return
	_run.call_deferred()


func _check(condition: bool, message: String) -> void:
	if not condition:
		failed = true
		printerr("FAIL: ", message)


func _open_room() -> void:
	change_scene_to_file(ROOM_SCENE)
	await scene_changed
	room = current_scene
	for i in 3:
		await process_frame


func _click(node_name: String) -> void:
	var button := room.find_child(node_name, true, false) as Button
	if not is_instance_valid(button) or not button.is_visible_in_tree() or button.disabled:
		_check(false, "Unavailable room control " + node_name)
		return
	# Use keyboard activation so this also covers controls inside scroll panels.
	button.grab_focus()
	for down: bool in [true, false]:
		var key := InputEventKey.new()
		key.keycode = KEY_ENTER
		key.pressed = down
		root.push_input(key, true)
		await process_frame


func _toggle_panel() -> void:
	var key := InputEventKey.new()
	key.keycode = KEY_F2
	key.pressed = true
	root.push_input(key, true)
	await process_frame


func _set_speed(speed: int) -> void:
	var picker := room.speed_choice
	var index := picker.get_item_index(speed)
	picker.select(index)
	picker.item_selected.emit(index)


func _personal_files() -> Dictionary:
	var files := {}
	for entry: String in DirAccess.get_files_at("user://"):
		if entry.begins_with("campaign-") or entry.begins_with("run-records-") or entry.begins_with("interface.cfg"):
			files[entry] = FileAccess.get_sha256("user://" + entry)
	return files


func _replay(speed: int) -> Dictionary:
	await _click("RestaurarCaptura")
	_set_speed(speed)
	await physics_frame
	room._show_panel(false)
	Input.action_press("shoot")
	for i in 180:
		await physics_frame
	Input.action_release("shoot")
	room._show_panel(true)
	var run := room.game.run
	return {"hp": run.hp, "arrows": run.arrows, "sap": run.sap, "shots": run.shots,
		"hits": run.hits, "batches": run.batches_launched, "elapsed": snappedf(run.elapsed, 0.001)}


func _run() -> void:
	_check(Save.store_campaign({"witness": 831}), "Create personal campaign witness")
	_check(Save.update_best_times({"demo": 123.0}), "Create personal records witness")
	var prefs := Preferences.new()
	prefs.load_settings()
	prefs.language = "en"
	_check(prefs.persist() == OK, "Create personal settings witness")
	var files := _personal_files()
	await _open_room()
	await _click("RutaTaller")
	var stage := room.game.run.stage
	var seed_value := room.game.run.run_seed
	var production := room.game.run.production_rate()
	var workshop_damage := room.game.run.damage()
	_check(stage > 1 and room.game.run.hp == room.game.run.max_hp(), "Workshop route begins at a whole encounter")
	await _click("RutaDano")
	_check(room.game.run.stage == stage and room.game.run.run_seed == seed_value, "Routes share their tree and starting seed")
	_check(room.game.run.hp == room.game.run.max_hp() and room.game.run.damage_rank == 10, "Damage route starts with the triple shot ready")
	_check(room.game.run.production_rate() < production and room.game.run.damage() > workshop_damage, "Routes offer different supply and damage")
	var initial_arrows := room.game.run.arrows
	_check(initial_arrows >= 3, "The player has ammunition for the triple shot")
	await _click("Jugar")
	_check(room.game.view == "play" and not paused and not room.panel.visible, "The route enters the playable clearing")
	Input.action_press("shoot")
	var volleys_before := room.game.run.shots
	for i in 180:
		if room.game.run.shots > volleys_before:
			break
		await physics_frame
	Input.action_release("shoot")
	_check(room.game.run.shots > volleys_before and room.game.run.arrows < initial_arrows, "A shot consumes route ammunition")
	await _toggle_panel()
	_check(paused and room.panel.visible, "F2 returns from combat to a paused panel")
	room.stage_choice.select(room.stage_choice.get_item_index(5))
	for variant in [2, 1]:
		room.fracture_choice.select(room.fracture_choice.get_item_index(variant))
		await _click("IrAlArbol")
		_check(room.game.run.stage == 5 and room.game.run.fracture_variant() == variant,
			"The same encounter can be tried with either break")
	room.fracture_choice.select(0)
	for target: int in [10, 15, 15, 20]:
		room.stage_choice.select(room.stage_choice.get_item_index(target))
		await _click("IrAlArbol")
		_check(room.game.run.stage == target and room.game.run.hp == room.game.run.max_hp(), "Prepare tree " + str(target))
		if target == 15:
			_check(room.game.run.fork_wave.time == 0, "Restarting the encounter starts a fresh wave")
			room.game.run.fork_wave.tick(3.0)
	room.sap_value.value = 12345
	room.arrows_value.value = 9
	await _click("AplicarRecursos")
	var simulated_start := room.game.run.elapsed
	_set_speed(10)
	await _click("Capturar")
	await _click("RutaTaller")
	_set_speed(1)
	await _click("RestaurarCaptura")
	_check(Engine.time_scale == 10 and room.game.run.stage == 20 and room.game.run.sap == 12345 and room.game.run.arrows == 9, "Restore the edited snapshot and speed")
	_check(is_equal_approx(room.game.run.elapsed, simulated_start), "The room does not spend simulated time in the panel")
	var captured_rank := room.game.run.damage_rank
	room.search.text = "damage"
	room.search.text_changed.emit(room.search.text)
	room.rank_value.value = 1
	await _click("FijarNivel")
	_check(room.game.run.damage_rank == 1, "Edit an existing upgrade through the room")
	await _open_room()
	_check(Engine.time_scale == 1, "Opening the room again restores normal engine speed")
	await _click("RestaurarCaptura")
	_check(room.game.run.damage_rank == captured_rank and room.game.run.sap == 12345 and room.game.run.stage == 20, "Reopen the saved practice snapshot")
	var normal := await _replay(1)
	var accelerated := await _replay(10)
	_check(normal.shots > room._capture.run.shots and normal.hp < room.game.run.max_hp(), "Replayed shots hit the tree")
	_check(normal == accelerated, "Three seconds of play give identical combat and production at both speeds: %s / %s" % [normal, accelerated])
	room.game._manual_save()
	room.game.hud.preferences.persist()
	_check(_personal_files() == files, "Practice preserves campaign, records and settings byte for byte")
	if not failed:
		print("PASS: both playable routes, room controls, persistent snapshots and isolated profile.")
	for voice: AudioStreamPlayer in room.find_children("*", "AudioStreamPlayer", true, false):
		voice.stop()
	unload_current_scene()
	# The audio mixer retires its voices in wall time, even under --fixed-fps.
	for frame in 4:
		await process_frame
		OS.delay_msec(30)
	quit(1 if failed else 0)
