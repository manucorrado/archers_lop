extends SceneTree
## Real-time comparison with the 0.21 gains. Use --headless --max-fps 90,
## without --fixed-fps. Add -- --wav to save the A/B pairs for listening.

const Game := preload("res://scripts/game.gd")
var capture := AudioEffectCapture.new()
var recording := PackedVector2Array()
var game: Game
var failed := false

func _initialize() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		printerr("Use an isolated QA profile for the audio comparison.")
		quit(1)
		return
	_run.call_deferred()

func _read_level() -> float:
	await create_timer(0.55).timeout
	var buffer := capture.get_buffer(capture.get_frames_available())
	if "--wav" in OS.get_cmdline_user_args():
		recording.append_array(buffer)
	# Compare the energy of the whole cue, independent of trailing silence.
	var energy := 0.0
	for frame in buffer:
		energy += frame.length_squared()
	return linear_to_db(sqrt(energy))

func _compare(label: String, delta: float, expected: float) -> void:
	print("%s %+.2f dB" % [label, delta])
	if not is_finite(delta) or absf(delta - expected) > 0.5:
		failed = true
		printerr("FAIL: unexpected trim for ", label)

func _run() -> void:
	change_scene_to_file("res://main.tscn")
	await scene_changed
	game = current_scene
	game._start_campaign()
	game.set_physics_process(false)
	game.archer.set_physics_process(false)
	var xbow := game.clearing.sentinel
	var speaker: AudioStreamPlayer3D = xbow._sounds.shot
	game.run.ranks[Game.Run.Paths.SENTINEL_NODE] = 1
	game.run.sentinel_ammo = 10
	game._sync()
	game._apply_settings({"volume_world": 1.0, "volume_bow": 1.0})
	print(AudioServer.get_driver_name(), " at ", AudioServer.get_mix_rate(), " Hz")
	capture.buffer_length = 1.2
	var effect_index := AudioServer.get_bus_effect_count(0)
	AudioServer.add_bus_effect(0, capture)
	await create_timer(0.35).timeout
	for dist in [1.25, 2.0, 9.0]:
		game.archer.position = xbow.position + Vector3.BACK * dist
		await create_timer(0.1).timeout
		speaker.volume_db = -9.0
		speaker.max_db = 3.0
		capture.clear_buffer()
		xbow.release(game.clearing.target_center("body"), false)
		var before := await _read_level()
		xbow.set_volume(1.0)
		capture.clear_buffer()
		xbow.release(game.clearing.target_center("body"), false)
		var after := await _read_level()
		_compare("Crossbow %.2f m" % dist, after - before, -6.0)
	game.archer.restore_pose({"x": -0.3, "z": -1.7})
	await physics_frame
	var voices := game.archer._sound._voices
	for swing in [false, true]:
		voices.branch.volume_db = -10.0 if swing else -100.0
		voices.branch_hit.volume_db = -10.0
		voices.branch_wood.volume_db = -10.0
		capture.clear_buffer()
		game._strike()
		var before := await _read_level()
		game._apply_settings({"volume_world": 1.0, "volume_bow": 1.0})
		if not swing:
			voices.branch.volume_db = -100.0
		capture.clear_buffer()
		game._strike()
		var after := await _read_level()
		if swing:
			print("Branch including unchanged swing %+.2f dB" % (after - before))
		else:
			_compare("Both branch impact layers", after - before, -12.04)
	AudioServer.remove_bus_effect(0, effect_index)
	if not recording.is_empty():
		_save_recording()
	quit(1 if failed else 0)

func _save_recording() -> void:
	var clip := AudioStreamWAV.new()
	clip.mix_rate = int(AudioServer.get_mix_rate())
	clip.format = AudioStreamWAV.FORMAT_16_BITS
	var pcm := PackedByteArray()
	pcm.resize(recording.size() * 2)
	for i in recording.size():
		var sample := (recording[i].x + recording[i].y) * 0.5
		pcm.encode_s16(i * 2, roundi(clampf(sample, -1.0, 1.0) * 32767.0))
	clip.data = pcm
	var path := OS.get_environment("ARCHER_QA_DIR").path_join("mezcla.wav")
	if clip.save_to_wav(path) != OK:
		printerr("FAIL: unable to save ", path)
		failed = true
