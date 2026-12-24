extends SceneTree

const Game := preload("res://scripts/game.gd")
const Prefs := preload("res://scripts/play_preferences.gd")
const Timbres := preload("res://scripts/arrow_timbres.gd")
var game: Game
var failures: PackedStringArray = []

func _initialize() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		printerr("Use an isolated QA profile for the audio settings test.")
		quit(1)
		return
	_run.call_deferred()

func _check(value: bool, message: String) -> void:
	if not value:
		failures.append(message)
		printerr("FAIL: ", message)

func _pick(picker: OptionButton, index: int) -> void:
	picker.select(index)
	picker.item_selected.emit(index)

func _pickup_window() -> void:
	var timing := Game.Archer.BowAudio.new()
	var times: Array[int] = []
	for ms in range(0, 60_000, 250):
		if timing._allow_pickup(ms):
			times.append(ms)
	_check(times == [0, 2000, 10000, 12000, 20000, 22000, 30000, 32000, 40000, 42000, 50000, 52000],
			"Four pickups a second for a minute obey the rolling limit, including exact boundaries")
	_check(timing._allow_pickup(68900) and not timing._allow_pickup(70700) and timing._allow_pickup(70900)
			and not timing._allow_pickup(78899) and timing._allow_pickup(78900),
			"A new ten-second clock bucket cannot reset the spacing or window")
	timing.free()

# Optional real-time soak. Run with --max-fps 60, without --fixed-fps, and -- --minute.
func _pickup_minute() -> void:
	game._start_campaign()
	game.archer.position = Game.Clearing.WORKSHOP_LANDINGS[0]
	game.run.workshop_stock = 120
	var sound := game.archer._sound
	var started := Time.get_ticks_msec()
	var times: Array[int] = []
	while Time.get_ticks_msec() - started < 60_000:
		game.wants_shot = true
		await physics_frame
		if sound._last_pickup_ms >= started and (times.is_empty() or sound._last_pickup_ms - started != times.back()):
			times.append(sound._last_pickup_ms - started)
	_check(game.run.collected >= 58 and game.run.arrows == game.run.capacity()
			and game.run.workshop_stock + game.run.collected == 120,
			"One minute of shots refills the quiver even for silent pickups")
	_check(times.size() == 12, "Continuous firing should yield twelve audible pickups")
	for i in range(1, times.size()):
		_check(times[i] - times[i-1] >= 2000 and (i < 2 or times[i] - times[i-2] >= 10000),
				"The live rolling limit holds across every boundary")
	print("60 s: ", game.run.collected, " arrows collected, pickup times (ms) ", times)
	await preload("res://tests/stop_test_audio.gd").drain(game)
	quit(0 if failures.is_empty() else 1)

func _run() -> void:
	change_scene_to_file("res://main.tscn")
	await scene_changed
	game = current_scene
	_pickup_window()
	if "--minute" in OS.get_cmdline_user_args():
		await _pickup_minute()
		return
	var hud := game.hud
	var sound := game.archer._sound
	hud._open_submenu("settings")
	hud._change_tab("audio")
	var common_hit: AudioStream = sound._voices.hit.stream
	var shot := hud.find_child("ShotTimbre", true, false) as OptionButton
	var impact := hud.find_child("ImpactTimbre", true, false) as OptionButton
	var pickup := hud.find_child("PickupTimbre", true, false) as OptionButton
	if not shot or not impact or not pickup:
		printerr("FAIL: missing release, impact or pickup selector")
		quit(1)
		return
	var selectors := {"shot": shot, "arrow_impact": impact, "pickup": pickup}
	var counts := {"shot": 5, "arrow_impact": 7, "pickup": 2}
	_check(pickup.item_count == 2 and pickup.text == "Roce de varillas" and pickup.get_item_text(1) == "Roce de tela",
			"Fresh Spanish profiles offer the two retained pickups and default to wooden shafts")
	for cue: String in selectors:
		var selector: OptionButton = selectors[cue]
		var variants := {}
		for index in selector.item_count:
			var previous := {}
			for other: String in selectors:
				previous[other] = sound._voices[other].stream
			_pick(selector, index)
			var audition: AudioStreamPlayer = sound._preview_voices[cue]
			var live: AudioStreamPlayer = sound._voices[cue]
			variants[live.stream] = true
			_check(paused and audition.can_process() and audition.playing, "Changing a timbre auditions it while paused")
			_check(audition.stream == live.stream and audition.volume_db == live.volume_db, "Audition uses the live stream and gain")
			for other: String in selectors:
				if cue != other:
					_check(sound._voices[other].stream == previous[other], "Selecting " + cue + " preserves " + other)
		_check(variants.size() == counts[cue], "Every timbre has a distinct playable stream for " + cue)
	_pick(shot, 1)
	_pick(impact, 2)
	_pick(pickup, 1)
	var reloaded := Prefs.new()
	reloaded.load_settings()
	_check(reloaded.options.shot_timbre == shot.get_selected_metadata() and
			reloaded.options.impact_timbre == impact.get_selected_metadata() and reloaded.options.pickup_timbre == pickup.get_selected_metadata(),
			"All independent selections survive reloading")
	var world_volume := hud.find_child("VolumeWorld", true, false) as HSlider
	world_volume.value = 0.0
	_check(sound._voices.pickup.volume_db < -90 and sound._preview_voices.pickup.volume_db < -90,
			"The world slider mutes pickups and their preview")
	world_volume.value = 0.85
	var bow_volume := hud.find_child("VolumeBow", true, false) as HSlider
	var impact_level: float = sound._voices.arrow_impact.volume_db
	bow_volume.value = 0.0
	_check(sound._preview_voices.shot.volume_db < -90 and sound._voices.arrow_impact.volume_db == impact_level,
			"Muting bow release preserves the wood impact level")
	bow_volume.value = 1.0
	(hud.find_child("PreviewPair", true, false) as Button).pressed.emit()
	_check(sound._preview_voices.shot.playing and not sound._preview_voices.arrow_impact.playing, "Combined preview starts with a shot")
	await create_timer(0.1, true, false, true).timeout
	_check(sound._preview_voices.arrow_impact.playing, "The impact follows the release even during pause")
	(hud.find_child("PreviewBurst", true, false) as Button).pressed.emit()
	root.focus_exited.emit()
	await create_timer(0.18, true, false, true).timeout
	_check(not sound._preview_voices.shot.playing and not sound._preview_voices.arrow_impact.playing, "Focus loss cancels the entire burst")
	root.focus_entered.emit()
	hud._switch_language()
	shot = hud.find_child("ShotTimbre", true, false) as OptionButton
	pickup = hud.find_child("PickupTimbre", true, false) as OptionButton
	_check(pickup.text == "Fabric brush" and pickup.accessibility_name == "Arrow pickup", "Pickup names change with the language")
	_check(shot.accessibility_name == "String release" and shot.text == "String and fiber (recording)", "English labels keep the selection")
	(hud.find_child("PreviewBurst", true, false) as Button).pressed.emit()
	hud._open_submenu("")
	await create_timer(0.18, true, false, true).timeout
	_check(not sound._preview_voices.shot.playing and not sound._preview_voices.arrow_impact.playing, "Leaving settings cancels pending sounds")
	game._start_campaign()
	game.set_physics_process(false)
	game.archer.restore_pose({"x": -0.3, "z": -1.7})
	await physics_frame
	game._strike()
	_check(sound._voices.branch_hit.playing and sound._voices.branch_wood.playing and not sound._voices.hit.playing,
			"Branch impacts cannot add an unattenuated common hit")
	_check(is_equal_approx(db_to_linear(sound._voices.branch_hit.volume_db + 10.0), 0.25)
			and sound._voices.branch_wood.stream == common_hit
			and is_equal_approx(db_to_linear(sound._voices.branch_wood.volume_db - sound._voices.hit.volume_db), 0.25)
			and is_equal_approx(sound._voices.hit.volume_db, -10.0 + linear_to_db(0.85)),
			"Both branch impact layers drop to a quarter amplitude with the bow and world faders independent")
	game.run.arrows = 0
	game.run.knot_stock = 4
	game.archer.position = Game.Clearing.KNOT_PICKUP
	_check(game._collect_nearby() and game.run.arrows == 4 and sound._voices.pickup.playing
			and sound._voices.pickup.stream == Timbres.CATALOG[Timbres.PICKUP]["fabric"][2], "Ground bundles play the chosen recording")
	sound._voices.pickup.stop()
	game.run.knot_stock = 3
	_check(game._collect_nearby() and game.run.arrows == 7 and not sound._voices.pickup.playing, "Silent pickups still collect")
	sound.preview("pickup")
	_check(sound._preview_voices.pickup.playing, "Pickup previews bypass the live limiter")
	game.archer.play_shot(game.clearing.target_center("body"))
	_check(sound._voices.shot.playing, "The live bow uses the selected release")
	var flight := {"end": Vector3.ZERO, "id": "body", "damage": 1, "weak_damage": 1, "serial": game.run.target_serial}
	flight.source = "sentinel"
	game._land_shot(flight)
	_check(not sound._voices.arrow_impact.playing, "Crossbow hits stay independent")
	flight.erase("source")
	flight.damage = game.run.hp
	game._land_shot(flight)
	_check(game.run.hp == 0 and sound._voices.arrow_impact.playing and sound._voices["break"].playing,
			"The final manual arrow plays both the selected impact and the tree breaking")
	_check(not sound._voices.hit.playing and sound._voices.hit.stream == common_hit, "The common hit keeps its original voice")
	var config := ConfigFile.new()
	config.load(Prefs.FILE)
	for id: String in ["shafts", "fabric", "tap", "leather", "cord", "satchel"]:
		config.set_value("comfort", Timbres.PICKUP, id)
		config.save(Prefs.FILE)
		reloaded.load_settings()
		var expected := "fabric" if id == "fabric" else "shafts"
		_check(reloaded.options.pickup_timbre == expected and reloaded.options.impact_timbre == config.get_value("comfort", Timbres.IMPACT)
				and reloaded.language == "en", "Restore existing audio profiles with pickup " + id)
	config.set_value("comfort", Timbres.SHOT, false)
	config.set_value("comfort", Timbres.IMPACT, "retired_sample")
	config.set_value("comfort", Timbres.PICKUP, 123)
	config.save(Prefs.FILE)
	reloaded.load_settings()
	_check(reloaded.options.shot_timbre == Timbres.DEFAULT_SHOT and reloaded.options.impact_timbre == Timbres.DEFAULT_IMPACT
			and reloaded.options.pickup_timbre == Timbres.DEFAULT_PICKUP,
			"Invalid or retired sample IDs fall back to playable defaults")
	if failures.is_empty():
		print("PASS: Bilingual bow and pickup selectors, distinct recordings, persisted samples, live pickups, previews and focus cancellation.")
	unload_current_scene()
	# The mixer uses wall time even when the test accelerates simulation with --fixed-fps.
	for i in 4:
		await process_frame
		OS.delay_msec(30)
	quit(0 if failures.is_empty() else 1)
