extends "res://scripts/game.gd"
## Editor-only host for the same world, rules, checkpoints and input as the campaign.

const DIRECTORY := "user://practice"
const WAITS := ["shot_wait", "branch_wait", "recovery_wait", "break_wait"]
var panel_open := false
var _return_view := "play"
var _starting_snapshot: Dictionary = {}


func _ready() -> void:
	profile_directory = DIRECTORY
	DirAccess.make_dir_recursive_absolute(DIRECTORY)
	super._ready()
	if not campaign_started:
		campaign_started = true
		_resume_play()
	_starting_snapshot = capture_snapshot("Inicio")
	show_practice_panel(true)


func show_practice_panel(open: bool) -> void:
	if open == panel_open:
		return
	panel_open = open
	if open:
		_return_view = view
		view = "practice"
		get_tree().paused = true
		wants_shot = false
		wants_branch = false
		archer.set_active(false)
		run.set_session_focus(false, Time.get_ticks_usec())
		hud.set_process_input(false)
		hud.hide()
		dialogue.hide()
	else:
		hud.show()
		hud.set_process_input(true)
		_set_view(_return_view)


func _input(event: InputEvent) -> void:
	if not panel_open:
		super._input(event)


func _focus_lost() -> void:
	if panel_open:
		_window_focused = false
	else:
		super._focus_lost()


func _focus_returned() -> void:
	if panel_open:
		_window_focused = true
	else:
		super._focus_returned()


func capture_snapshot(label: String) -> Dictionary:
	run.sample_session(Time.get_ticks_usec())
	var data := _campaign_data()
	data.version = 1
	data.label = label
	data.view = _return_view if panel_open else view
	var landing: Variant = data.pose.get("supply_landing")
	if landing is Vector3:
		data.pose.supply_landing = [landing.x, landing.y, landing.z]
	for flight: Dictionary in data.in_flight:
		for field: String in ["origin", "end"]:
			var point: Vector3 = flight[field]
			flight[field] = [point.x, point.y, point.z]
	return data


func _finite_number(value: Variant) -> bool:
	return (value is int or value is float) and is_finite(float(value))


func _point(value: Variant) -> Variant:
	if value is Vector3 and value.is_finite():
		return value
	if value is Array and value.size() == 3 and _finite_number(value[0]) and _finite_number(value[1]) and _finite_number(value[2]):
		return Vector3(value[0], value[1], value[2])
	return null


func _decode_world(data: Dictionary) -> bool:
	var pose: Variant = data.get("pose", {})
	if not pose is Dictionary:
		return false
	for field: String in ["x", "y", "z", "yaw", "pitch", "vertical_speed", "leap_speed"]:
		if pose.has(field) and not _finite_number(pose[field]):
			return false
	if pose.get("supply_landing") != null:
		pose.supply_landing = _point(pose.supply_landing)
		if pose.supply_landing == null:
			return false
	data.pose = pose
	for field: String in WAITS:
		var wait: Variant = data.get(field, 0.0)
		if not _finite_number(wait) or wait < 0:
			return false
		data[field] = float(wait)
	var flights: Variant = data.get("in_flight", [])
	if not flights is Array:
		return false
	for flight: Variant in flights:
		if not flight is Dictionary or not flight.get("stage") is int or not flight.get("id") is String or not flight.get("damage") is int:
			return false
		if not _finite_number(flight.get("duration")) or flight.duration <= 0 or not _finite_number(flight.get("remaining")) or flight.remaining < 0:
			return false
		if flight.get("source", "") not in ["", "rain", "sentinel"]:
			return false
		if flight.get("source", "") == "" and (not flight.get("weak_damage") is int or not flight.get("serial") is int):
			return false
		if flight.has("volley"):
			var volley: Variant = flight.volley
			if not volley is Dictionary or not volley.get("id") is int or volley.id < 1:
				return false
			if not volley.get("amount") is int or volley.amount < 0:
				return false
			if volley.get("combo_gain", 0.0) not in [0.0, 0.25, 0.5]:
				return false
			if volley.amount > 0 and (not volley.get("point") is Array or _point(volley.point) == null
					or volley.get("source") not in ["manual", "weak", "critical"]):
				return false
		for field: String in ["origin", "end"]:
			flight[field] = _point(flight.get(field))
			if flight[field] == null:
				return false
	data.in_flight = flights
	return true


func apply_snapshot(snapshot: Dictionary) -> bool:
	if snapshot.get("version") != 1 or not snapshot.get("label") is String or not snapshot.get("run") is Dictionary:
		return false
	var restored := Run.new()
	var data := snapshot.duplicate(true)
	if not restored.restore_state(data.run) or not _decode_world(data):
		return false
	checkpoint_due = false
	wants_shot = false
	wants_branch = false
	archer.clear_flights()
	_restore_checkpoint(data, restored)
	var resume_at: String = str(data.get("view", "play"))
	if break_wait > 0:
		resume_at = "play"
	elif run.at_act_summary():
		resume_at = "end"
	elif not run.gift_offer.is_empty():
		resume_at = "gift"
	elif resume_at == "dialogue" and dialogue.topic.is_empty():
		resume_at = "play"
	elif resume_at not in ["play", "shop", "pause", "dialogue"]:
		resume_at = "play"
	_return_view = resume_at
	if panel_open:
		run.set_session_focus(false, Time.get_ticks_usec())
	else:
		_set_view(resume_at)
	_starting_snapshot = snapshot.duplicate(true)
	return true


func set_practice_resources(sap: int, arrows: int) -> bool:
	if sap < 0 or arrows < 0 or arrows > run.capacity():
		return false
	run.sap = sap
	run.arrows = arrows
	_sync()
	return true


func set_practice_stage(stage: int, variant := 0) -> bool:
	if stage < 1 or stage > Run.HEALTH.size() or variant not in [0, 1, 2]:
		return false
	# Preserve the build and its accumulated resources. Restart encounter-local
	# state at a full tree, including discarded missiles and pending rewards.
	var current := capture_snapshot("")
	var fresh := Run.new().save_state()
	var state: Dictionary = current.run
	for field: String in ["split", "left_hp", "right_hp", "core_phase", "core_hit", "chosen_gift", "gift_offer",
			"target_active", "target_side", "target_clock", "seen_target", "event_clock", "event_remaining",
			"seeds", "seed_drops", "seed_hits", "last_seed_bonus"]:
		state[field] = fresh[field]
	state.stage = stage
	if variant != 0:
		state.reverse_fractures = variant != (1 + (stage - 1) % 2)
	current.erase("fracture_pose")
	state.erase("fork_wave")
	state.erase("migrated_combat_paid")
	state.hp = Run.HEALTH[stage - 1]
	state.target_max_hp = state.hp
	if stage <= 5:
		state.first_gift = ""
	var completed_later_gifts := int(stage > 10) + int(stage > 15)
	state.later_gifts = state.later_gifts.slice(0, completed_later_gifts)
	if stage < 10:
		state.tenth_entry = {}
	elif stage == 10:
		state.tenth_entry = {"sap": state.sap, "ranks": state.ranks.duplicate(), "paid_prices": state.paid_prices.duplicate(true),
			"bow": state.bow, "gift": state.first_gift}
	current.in_flight = []
	current.view = "play"
	current.brizno.open = false
	for field: String in WAITS:
		current[field] = 0.0
	return apply_snapshot(current)


func set_practice_rank(id: String, level: int) -> bool:
	if not Run.TREE.has(id) or level < 0 or level > Run.TREE[id].costs.size():
		return false
	if level == run.rank_of(id):
		return true
	if level > run.rank_of(id):
		_grant_with_requirements(id, level)
		if id in ["recurve", "longbow"]:
			run.equip(id)
	else:
		_write_level(id, level)
		# Parents occur before children in the Atlas, including extra prerequisites.
		for node: String in Run.TREE:
			var rule: Dictionary = Run.TREE[node]
			var missing_parent: bool = not rule.parent.is_empty() and run.rank_of(rule.parent) == 0
			var missing_extra := run.rank_of(rule.get("extra_parent", "")) < int(rule.get("extra_rank", 0))
			if run.rank_of(node) > 0 and (missing_parent or missing_extra):
				_write_level(node, 0)
		run.arrows = mini(run.arrows, run.capacity())
	_redraw_world()
	return true


func _grant_with_requirements(id: String, level: int) -> void:
	if id.is_empty() or run.rank_of(id) >= level:
		return
	var rule: Dictionary = Run.TREE[id]
	_grant_with_requirements(rule.parent, 1)
	_grant_with_requirements(rule.get("extra_parent", ""), rule.get("extra_rank", 0))
	_write_level(id, level)


func _write_level(id: String, level: int) -> void:
	if level == 0:
		run.ranks.erase(id)
		run.paid_prices.erase(id)
		run.reconcile_removed_upgrade(id)
		if id == "workshop":
			run.workshop_flights.clear()
			run.workshop_fraction = 0.0
			run.workshop_buffer = 0
		if id == "spark":
			run.spark_hits = 0
		if id == "steady":
			run.steady_count = 0
		if id in ["rain", Run.Paths.SENTINEL_NODE]:
			var source := "rain" if id == "rain" else "sentinel"
			in_flight = in_flight.filter(func(arrow: Dictionary): return arrow.get("source") != source)
			archer.clear_flights()
			_draw_checkpoint_flights()
		return
	var prices := []
	for index in level:
		prices.append(run._price_paid(id, index))
	run.ranks[id] = level
	run.paid_prices[id] = prices


func _restart() -> void:
	apply_snapshot(_starting_snapshot)


func _start_next_run(next_run: Run, story: Dictionary) -> void:
	var snapshot := {"version": 1, "label": "Nueva vuelta", "run": next_run.save_state(),
		"pose": {}, "brizno": {"heard": story.get("heard", {})}, "in_flight": []}
	for field: String in WAITS:
		snapshot[field] = 0.0
	if _store_checkpoint(snapshot):
		apply_snapshot(snapshot)
