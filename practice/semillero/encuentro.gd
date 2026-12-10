extends Node3D
## Encuentro aislado: las dos pautas comparten el mismo arquero, árbol y reloj.

signal health_changed(value: int, maximum: int)
signal finished(stats: Dictionary)

const Clearing := preload("res://scripts/clearing.gd")
const Archer := preload("res://scripts/archer.gd")
const Preferences := preload("res://scripts/play_preferences.gd")
const Wave := preload("res://scripts/fork_wave.gd")
const Pods := preload("res://scripts/fork_pods.gd")
const Vaina := preload("res://practice/semillero/vaina/brote.gd")
const Horquilla := preload("res://practice/semillero/horquilla/brote.gd")
const HP := 180
const DAMAGE := 10
const CADENCE := 0.55
const FIRST_WAVE := Wave.FIRST
const WAVE_PERIOD := Wave.PERIOD
const PAIR_DELAY := Wave.DELAY
const SPROUT_RADIUS := 0.41
const PULSE_DURATION := 0.46
const BIRTH_DURATION := 0.42

var clearing := Clearing.new()
var archer := Archer.new()
var sprouts: Array[Node3D] = []
var elapsed := 0.0
var health := HP
var playing := false
var mode := ""
var stats: Dictionary
var _lane := Node3D.new()
var _effects := Node3D.new()
var _pods := Pods.new()
var _arrows: Array[Dictionary] = []
var _pulses: Array[Dictionary] = []
var _next_wave := FIRST_WAVE
var _next_sibling := INF
var _wave_index := 0
var _next_shot := 0.0
var _sap_recoil := 0.0
var _last_birth := -INF
var _finished := false
var _fracture_variant := 1
var _break_wait := 0.0


func _ready() -> void:
	Preferences.new().apply_bindings()
	add_child(clearing)
	add_child(archer)
	archer.apply_settings(Preferences.DEFAULTS)
	archer.shot_requested.connect(_shoot)
	# Front face of the scaled N15 roots: both shoots emerge where a shot can reach them.
	_lane.position = Vector3(Clearing.TARGET_POSITION.x, 0, Clearing.TARGET_POSITION.z + 0.52)
	add_child(_lane)
	add_child(_effects)
	_lane.add_child(_pods)
	_sync_trunk()
	archer.restore_pose({"z": 7.2, "pitch": 0.072})
	archer.set_active(false)


func _sync_trunk() -> void:
	clearing.sync_encounter({"stage": 15, "hp": health, "max_hp": HP,
		"fracture_variant": _fracture_variant, "break_wait": _break_wait})


func _pod_index() -> int:
	return 0 if mode == "vaina" else maxi(0, _wave_index - 1) % _pods.pods.size()


func trunk_point() -> Vector3:
	return _lane.to_global(_pods.point(_pod_index()))


func _pose_pod() -> void:
	var warning := smoothstep(0.0, 1.0, 1.0 - (_next_wave - elapsed) / 0.50)
	var opening := 1.0 - smoothstep(0.04, 0.53, elapsed - _last_birth)
	var index := _pod_index()
	if warning > 0 and mode == "horquilla":
		index = _wave_index % _pods.pods.size()
	_pods.pose(index, warning, opening, _sap_recoil, mode == "vaina")


func start_round(next_mode: String) -> void:
	if next_mode not in ["vaina", "horquilla"]:
		push_error("Variante de Semillero desconocida: " + next_mode)
		return
	for node: Node3D in _lane.get_children():
		if node != _pods:
			node.hide()
			node.queue_free()
	for node: Node3D in _effects.get_children():
		node.hide()
		node.queue_free()
	sprouts.clear()
	_arrows.clear()
	_pulses.clear()
	archer.clear_flights()
	if _finished:
		_fracture_variant = 3 - _fracture_variant
	_break_wait = 0.0
	clearing.reset_fracture({})
	_finished = false
	mode = next_mode
	# Keep the separate single-pod study at its original height.
	_pods.pods[0].position = Vector3(0, 1.28, 0.98) if mode == "vaina" else Pods.POSITIONS[0]
	elapsed = 0
	health = HP
	stats = {"time": 0.0, "shots": 0, "body_hits": 0, "sprout_hits": 0, "escaped": 0, "first_sprout_s": -1.0}
	_next_wave = FIRST_WAVE
	_next_sibling = INF
	_next_shot = 0
	_wave_index = 0
	_sap_recoil = 0
	_last_birth = -INF
	_pose_pod()
	_pods.show()
	archer.restore_pose({"z": 7.2, "pitch": 0.072})
	_sync_trunk()
	set_playing(true)
	health_changed.emit(health, HP)


func set_playing(active: bool) -> void:
	playing = active and not _finished and not mode.is_empty()
	archer.set_active(playing)
	archer.process_mode = Node.PROCESS_MODE_INHERIT if playing else Node.PROCESS_MODE_DISABLED
	clearing.process_mode = Node.PROCESS_MODE_INHERIT if playing or _finished else Node.PROCESS_MODE_DISABLED


func _physics_process(delta: float) -> void:
	if _break_wait > 0:
		_break_wait = maxf(0.0, _break_wait - delta)
		clearing.set_break_wait(_break_wait)
		if _break_wait <= 0.0:
			finished.emit(stats.duplicate())
	if not playing:
		return
	elapsed += delta
	if elapsed >= _next_wave:
		_wave_index += 1
		_spawn(1 if _wave_index % 2 == 1 else -1, _next_wave)
		if mode == "horquilla":
			_next_sibling = _next_wave + PAIR_DELAY
		_next_wave += WAVE_PERIOD
	if elapsed >= _next_sibling:
		_spawn(-1 if _wave_index % 2 == 1 else 1, _next_sibling)
		_next_sibling = INF
	for i in range(sprouts.size() - 1, -1, -1):
		var sprout := sprouts[i]
		var age := elapsed - float(sprout.get_meta("birth"))
		if age >= sprout.get_script().LIFETIME:
			sprouts.remove_at(i)
			sprout.queue_free()
			stats.escaped += 1
		else:
			_sample_sprout(sprout, age)
	_tick_arrows()
	if not playing:
		return
	_tick_pulses()
	_sap_recoil = maxf(0, _sap_recoil - delta * 3.8)
	_pose_pod()


func _spawn(side: int, birth: float) -> void:
	var sprout: Node3D = Vaina.new() if mode == "vaina" else Horquilla.new()
	_lane.add_child(sprout)
	sprout.set_meta("birth", birth)
	sprout.set_meta("side", side)
	_last_birth = birth
	_sample_sprout(sprout, elapsed - birth)
	sprouts.append(sprout)


func _sample_sprout(sprout: Node3D, age: float) -> void:
	if mode == "horquilla":
		sprout.call("launch", age, sprout.get_meta("side"), _pods.point(_pod_index()))
		return
	sprout.call("sample", age, sprout.get_meta("side"))
	var emergence := smoothstep(0.0, BIRTH_DURATION, age)
	if emergence < 1:
		var takeoff := _lane.to_local(trunk_point())
		sprout.position = takeoff.lerp(sprout.position, emergence) + Vector3.UP * sin(emergence * PI) * 0.32
	sprout.scale = Vector3.ONE * lerpf(0.20, 1.0, emergence)


func _shoot() -> void:
	if not playing or elapsed + 0.00001 < _next_shot:
		return
	_next_shot = elapsed + CADENCE
	stats.shots += 1
	var origin := archer.camera.global_position
	var direction := archer.shot_direction()
	var ray := archer.aim_hit()
	var endpoint: Vector3 = ray.get("position", origin + direction * 50)
	var body := clearing.target_id(ray.get("collider"), endpoint) == "body"
	var target: Node3D
	# Compare the front of each moving hit volume with the actual wall/bark ray.
	var nearest := origin.distance_to(endpoint)
	for sprout: Node3D in sprouts:
		# The kernel stays a body target while the bud is still attached to it.
		if elapsed - float(sprout.get_meta("birth")) < Wave.DETACHED:
			continue
		var hit := Geometry3D.segment_intersects_sphere(origin, origin + direction * 50, sprout.global_position, SPROUT_RADIUS * sprout.scale.x)
		if not hit.is_empty():
			var distance := origin.distance_to(hit[0])
			if distance < nearest:
				nearest = distance
				endpoint = hit[0]
				target = sprout
	var multiplier := 1
	if target:
		multiplier = target.call("multiplier", elapsed - float(target.get_meta("birth")))
		sprouts.erase(target)
	archer.play_shot(endpoint)
	_arrows.append({"arrival": elapsed + archer.flight_duration(endpoint), "point": endpoint,
		"body": body, "sprout": target, "damage": DAMAGE * multiplier})


func _tick_arrows() -> void:
	while not _arrows.is_empty() and elapsed >= float(_arrows[0].arrival):
		var arrow: Dictionary = _arrows.pop_front()
		if is_instance_valid(arrow.sprout):
			var origin: Vector3 = arrow.sprout.global_position
			arrow.sprout.queue_free()
			stats.sprout_hits += 1
			if stats.first_sprout_s < 0:
				stats.first_sprout_s = elapsed
			clearing.hit_feedback(origin)
			archer.play_cue("hit")
			_send_pulse(origin, arrow.damage)
		elif arrow.body:
			stats.body_hits += 1
			_damage(arrow.damage, arrow.point)
			if _finished:
				return
		else:
			archer.play_cue("miss")


func _send_pulse(origin: Vector3, damage: int) -> void:
	var ribbon := _pods.ribbon()
	_effects.add_child(ribbon)
	_pulses.append({"origin": origin, "destination": trunk_point(), "ribbon": ribbon, "start": elapsed, "damage": damage})


func _tick_pulses() -> void:
	for i in range(_pulses.size() - 1, -1, -1):
		var pulse: Dictionary = _pulses[i]
		var progress := (elapsed - float(pulse.start)) / PULSE_DURATION
		if progress >= 1.0:
			pulse.ribbon.queue_free()
			_pulses.remove_at(i)
			_sap_recoil = 1
			_damage(pulse.damage, pulse.destination)
			if _finished:
				return
		else:
			Pods.trace(pulse.ribbon, pulse.origin, pulse.destination, progress)


func _damage(amount: int, point: Vector3) -> void:
	health = maxi(0, health - amount)
	clearing.hit_feedback(point)
	archer.play_cue("arrow_impact")
	if health == 0:
		_break_wait = Clearing.BREAK_DURATION
	_sync_trunk()
	health_changed.emit(health, HP)
	if health == 0:
		_finished = true
		set_playing(false)
		_pods.hide()
		for node: Node3D in _lane.get_children():
			node.hide()
		for node: Node3D in _effects.get_children():
			node.hide()
		clearing.break_feedback()
		archer.play_cue("break")
		stats.time = elapsed
