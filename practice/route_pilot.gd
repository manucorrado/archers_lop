extends RefCounted
## Deterministic player model. Combat, prices, gifts, production and loot use Run.
## Walking and aiming are modelled; this runner does not measure human dexterity.

const Run := preload("res://scripts/run.gd")
const Clearing := preload("res://scripts/clearing.gd")
const Archer := preload("res://scripts/archer.gd")
const SPAWN := Vector3(0.0, 0.0, 5.0)
const SEED := 1129
const SAMPLE_TREE := 8
const GIFT_ORDER := ["D01", "D03", "D09", "D04", "D12", "D08", "D05", "D10", "D14"]

var run := Run.new()
var gift_order := GIFT_ORDER.duplicate()
var pos := SPAWN
var shots_due: Array[Dictionary] = []
var next_shot := 0.0
var total_time := 0.0
var plan: Array[String] = []
var next_buy := 0
var rows: Array[Dictionary] = []
var sample := {}
var row := {}
var failure := ""


func simulate(route: String, last_tree: int = Run.HEALTH.size()) -> bool:
	run.run_seed = SEED
	run.sample_session(0)
	_build_plan(route)
	for tree in range(1, last_tree + 1):
		var active_start := run.elapsed
		var total_start := total_time
		var starting_sap := run.sap
		var starting_shots := run.shots
		var starting_collected := run.collected
		var prior_damage := run.damage_by_source.duplicate()
		row = _start_row(route)
		if _can_buy_next():
			_visit_shop(tree)
		if not failure.is_empty():
			return false
		row.opening_arrows = run.arrows
		row.production_per_s = run.production_rate() if run.workshop else 0.0
		row.release_per_s = 1.0 / run.shot_interval()
		if tree == SAMPLE_TREE:
			var aim := pos.direction_to(Clearing.TARGET_POSITION)
			sample = {"version": 1, "label": "%s   árbol %d" % [
				"Taller" if route == "taller" else "Daño", tree], "run": run.save_state(),
				"pose": {"x": pos.x, "y": pos.y, "z": pos.z, "yaw": atan2(-aim.x, -aim.z), "pitch": 0.0},
				"shot_wait": maxf(0.0, next_shot - run.elapsed)}
		# The final tree can fund the last purchases before it falls. Visit once
		# when the entire outstanding basket is affordable, in both Atlas runs.
		var finish_cost := _unbought_cost() if route == "atlas" and tree == Run.HEALTH.size() else 0
		if not _fight(finish_cost):
			return false
		if tree < Run.HEALTH.size():
			_advance(Clearing.BREAK_DURATION)  # The next encounter waits for the fall.
		if tree in Run.GIFT_STAGES:
			run.prepare_gifts()
			for id: String in gift_order:
				if run.gift_offer.has(id):
					_menu_time(2.0)
					if not run.choose_gift(id):
						failure = "Carta rechazada en árbol %d" % tree
						return false
					row.card = id
					break
		row.active_s = run.elapsed - active_start
		row.total_s = total_time - total_start
		row.arrows_shot = run.shots - starting_shots
		row.workshop_collected = run.collected - starting_collected
		row.bow_damage = int(run.damage_by_source.bow) - int(prior_damage.bow)
		row.spark_damage = int(run.damage_by_source.spark) - int(prior_damage.spark)
		if row.bow_damage + row.spark_damage != run.max_hp():
			failure = "El daño atribuido no cuadra con la vida del árbol %d" % tree
			return false
		row.sap_end = run.sap
		row.earned = run.sap - starting_sap + int(row.spent)
		row.supply_end = _supply_snapshot()
		rows.append(row)
		if tree < last_tree and not run.next_knot():
			failure = "No se pudo pasar del árbol %d" % tree
			return false
		shots_due.clear()  # Impacts aimed at an old stage cannot hurt a new one.
	return true


func _start_row(route: String) -> Dictionary:
	return {"tree": run.stage, "route": route, "sap_start": run.sap, "supply_start": _supply_snapshot(),
		"empty_s": 0.0, "walking_s": 0.0, "saving_s": 0.0, "waiting_s": 0.0, "spent": 0,
		"volleys": 0, "triples": 0, "empty_count": 0, "chain": 0, "longest_chain": 0,
		"buys": [], "fork_options": [], "card": ""}


func _supply_snapshot() -> Dictionary:
	var in_flight := 0
	for flight: Dictionary in run.workshop_flights:
		in_flight += int(flight.count)
	return {"arrows": run.arrows, "piles": run.workshop_piles.duplicate(), "stock": run.workshop_stock,
		"sent": run.batches_launched, "airborne": in_flight, "buffer": run.workshop_buffer + run.workshop_fraction,
		"spent": run.arrows_spent, "direct": run.shots, "secondary": run.secondary_shots,
		"pickups": run.pickups.duplicate()}


func _fight(finish_cost: int) -> bool:
	var started := run.elapsed
	while run.hp > 0:
		if finish_cost > 0 and run.sap >= finish_cost:
			_visit_shop(run.stage)
			if not failure.is_empty():
				return false
			finish_cost = 0
			continue
		if run.elapsed - started > 7.0 * 86400.0:
			failure = "Árbol %d sin terminar tras siete días simulados" % run.stage
			return false
		if run.arrows == 0:
			if not _refill():
				return false
		elif next_shot > run.elapsed + 0.000001:
			_advance(next_shot - run.elapsed)
		else:
			_shoot()
	return true


func _build_plan(route: String) -> void:
	_append_levels("damage", 1)
	_append_levels("workshop", 1)
	if route == "taller":
		_append_levels("wheel", 1)
		_append_levels("capacity", 2)
		_append_levels("pickup", 1)
		for i in range(1, 10):
			_append_levels("wheel_step_%02d" % i, 1)
		_append_levels("damage", 9)
		_append_levels("rate", 1)
		_append_levels("recurve", 1)
	else:
		_append_levels("damage", 9)
		_append_levels("rate", 1)
		_append_levels("recurve", 1)
	# Both mixed routes address supply once triples put pressure on the quiver.
	if route in ["dano_con_apoyo", "atlas"]:
		_append_levels("wheel", 1)
		_append_levels("capacity", 2)
		_append_levels("pickup", 1)
	_append_levels("weak", 1)
	if route == "atlas":
		_append_levels("combo", 1)
	_append_levels("spark", 1)
	_append_levels("damage_step_01", 1)
	_append_levels("crit", 1)
	for i in range(2, 5):
		_append_levels("damage_step_%02d" % i, 1)
	_append_levels("damage_mult", 1)
	for i in range(1, 3):
		_append_levels("rate_step_%02d" % i, 1)
	_append_levels("longbow", 1)
	_append_levels("rain", 1)
	if route == "atlas":
		return
	_append_levels("rate", 9)
	_append_levels("damage_mult", 2)
	_append_levels("rate_flat", 8)


func _unbought_cost() -> int:
	var total := 0
	for id: String in Run.TREE:
		var costs: Array = Run.TREE[id].costs
		for i in range(run.rank_of(id), costs.size()):
			total += int(costs[i])
	return total


func _plan_cheapest_level() -> void:
	# Keep the cheapest unlocked level as the next goal even if we must save.
	var offers := run.offers()
	var cheapest := ""
	for id: String in offers:
		if offers[id].maxed or not offers[id].requirement_met:
			continue
		if cheapest.is_empty() or offers[id].cost < offers[cheapest].cost \
				or (offers[id].cost == offers[cheapest].cost and id < cheapest):
			cheapest = id
	if not cheapest.is_empty():
		plan.append(cheapest)


func _append_levels(id: String, levels: int) -> void:
	for i in levels:
		plan.append(id)


func _can_buy_next() -> bool:
	if next_buy >= plan.size():
		return false
	var id := plan[next_buy]
	return run.sap >= int(Run.TREE[id].costs[run.rank_of(id)])


func _visit_shop(tree: int) -> void:
	_walk(Clearing.DOG_POSITION)
	if tree == 3:
		var offers := run.offers()
		for id: String in offers:
			if offers[id].available:
				row.fork_options.append(id)
	_menu_time(0.8)
	while _can_buy_next():
		var id := plan[next_buy]
		var before := run.sap
		if not run.buy(id):
			failure = "Compra inválida de %s en árbol %d" % [id, tree]
			return
		row.spent += before - run.sap
		row.buys.append("%s/%d" % [id, run.rank_of(id)])
		next_buy += 1
		if row.route == "atlas" and next_buy == plan.size():
			_plan_cheapest_level()
		_menu_time(0.4)
	_walk(SPAWN)


func _menu_time(seconds: float) -> void:
	total_time += seconds
	run.sample_session(roundi(total_time * 1000000.0))


func _walk(to: Vector3) -> void:
	while pos.distance_to(to) > 0.001:
		var speed := Archer.WALK_SPEED * run.speed_multiplier()
		var dt := minf(0.25, pos.distance_to(to) / speed)
		var started := run.elapsed
		_advance(dt)
		var walked := run.elapsed - started
		row.walking_s += walked
		pos = pos.move_toward(to, speed * walked)
		_collect_nearby()
		if run.hp == 0:
			return


func _collect_nearby() -> void:
	var radius := run.pickup_radius()
	var at_workshop := false
	for slot in Run.LANDING_COUNT:
		if pos.distance_to(Clearing.WORKSHOP_LANDINGS[slot]) <= radius:
			at_workshop = true
	run.observe_workshop_visit(at_workshop)
	var initial := run.arrows
	for slot in Run.LANDING_COUNT:
		if pos.distance_to(Clearing.WORKSHOP_LANDINGS[slot]) <= radius:
			run.collect(true, slot)
	if pos.distance_to(Clearing.KNOT_PICKUP) <= radius:
		run.collect(false)
	if run.arrows > initial:
		run.take_pickup_notice()


func _refill() -> bool:
	_collect_nearby()
	if run.arrows > 0:
		return true
	var nearest := INF
	var destination := Vector3.ZERO
	if run.knot_stock > 0:
		nearest = pos.distance_to(Clearing.KNOT_PICKUP)
		destination = Clearing.KNOT_PICKUP
	for slot in Run.LANDING_COUNT:
		var landing := Clearing.WORKSHOP_LANDINGS[slot]
		var distance := pos.distance_to(landing)
		if run.workshop_piles[slot] > 0 and distance < nearest:
			nearest = distance
			destination = landing
	if nearest < INF:
		_walk(destination)
	elif run.workshop:
		var before := run.elapsed
		_advance(0.25)
		row.waiting_s += run.elapsed - before
	else:
		failure = "Sin abastecimiento en árbol %d" % run.stage
		return false
	return true


func _shoot() -> void:
	var gap := run.elapsed - run.last_volley
	var count := run.begin_volley()
	var body := "body"
	if run.split:
		body = "left" if run.left_hp > 0 else "right"
	var center := body
	if run.stage == 10:
		center = "core_%d" % run.core_phase
	elif run.target_active:
		center = "target"
	var damage := run.volley_damage()
	var weak := run.volley_damage(true)
	var rain_damage := run.rain_damage() if run.rank_of("rain") > 0 else 0
	var volley := {}
	var distance := (pos + Vector3.UP * Archer.EYE_HEIGHT).distance_to(Clearing.TARGET_POSITION)
	var flight := clampf(distance / 59.0, 0.045, 0.55)
	next_shot = run.elapsed + ceilf(60.0 * run.shot_interval() - 0.000001) / 60.0
	row.volleys += 1
	if run.arrows == 0:
		row.empty_count += 1
	if count != 3 or gap > maxf(0.35, run.shot_interval() * 1.55):
		row.chain = 0
	if count == 3:
		row.triples += 1
		row.chain += 1
		row.longest_chain = maxi(row.longest_chain, row.chain)
	for index in count:
		run.note_shot()
		var target := center if index == 0 else body
		shots_due.append({"at": run.elapsed + flight, "order": run.shots * 4, "id": target, "damage": damage,
			"weak": weak, "serial": run.target_serial, "rain": false, "volley": volley})
		if rain_damage > 0:
			run.secondary_shots += 3
			for i in 3:
				# Rain starts halfway to the target plus a small overhead/side offset.
				var fall := clampf(Vector2(distance * 0.45, 2.6).length() / 36.0, 0.13, 0.4)
				shots_due.append({"at": run.elapsed + flight + fall + i * 0.055, "order": run.shots * 4 + i + 1,
					"id": target, "damage": rain_damage, "rain": true})
	# Sort by release order as well: a lateral arrow arriving at the same time
	# must not reach a boss threshold before its center arrow.
	shots_due.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return a.order < b.order if a.at == b.at else a.at < b.at)


func _advance(seconds: float) -> void:
	var until := run.elapsed + seconds
	while not shots_due.is_empty() and float(shots_due.front().at) <= until:
		var hit: Dictionary = shots_due.pop_front()
		_tick(maxf(0.0, float(hit.at) - run.elapsed))
		if run.hp > 0:
			if hit.rain:
				run.damage_part(hit.damage, hit.id, "bow")
			else:
				run.manual_impact(hit.id, hit.damage, hit.weak, hit.serial, hit.volley)
			if run.hp == 0:
				# The break animation starts on impact, even mid-walk or mid-cooldown.
				return
	_tick(maxf(0.0, until - run.elapsed))


func _tick(seconds: float) -> void:
	if seconds <= 0.0000001 or (run.stage == Run.HEALTH.size() and run.hp == 0):
		return
	if run.arrows == 0 and run.hp > 0:
		row.empty_s += seconds
	if next_buy < plan.size() and not _can_buy_next():
		row.saving_s += seconds
	run.tick(seconds)
	_menu_time(seconds)
	_collect_nearby()
