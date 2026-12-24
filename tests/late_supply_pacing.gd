extends SceneTree
## Measure the part of the final tree that the route model spends without arrows.
## Run with --headless --path . --script res://tests/late_supply_pacing.gd.

const Pilot := preload("res://practice/route_pilot.gd")

class SupplyPilot extends Pilot:
	var bundle_levels := 0
	# A zero goal uses the original pilot, which goes to the nearest pile.
	var refill_goal := 0
	var walking := false
	var refilling := false
	var walking_empty := 0.0
	var waiting_empty := 0.0
	var other_empty := 0.0
	var dry_streak := 0.0
	var longest_dry := 0.0
	var dry_spells := 0
	var last_release := -1.0
	var longest_gap := 0.0
	var triple_chain := 0
	var triple_bursts := 0
	var longest_chain := 0

	func _build_plan(route: String) -> void:
		super(route)
		for i in bundle_levels:
			plan.insert(plan.rfind("damage_mult"), "bundles")

	func _walk(to: Vector3) -> void:
		walking = true
		super(to)
		walking = false

	func _refill() -> bool:
		refilling = true
		var ok := true
		if refill_goal > 0 and run.stage == Run.HEALTH.size():
			_collect_nearby()
			while run.arrows < refill_goal and run.hp > 0:
				var goal: Variant = _next_pile()
				if goal == null:
					if run.arrows > 0:
						break
					_advance(0.25)
				else:
					_walk(goal)
		else:
			ok = super()
		refilling = false
		return ok

	# Sizes are visible in the clearing at 1, 6 and 16 arrows. Pick the
	# biggest-looking pile within five extra metres, then the closest tie.
	func _next_pile() -> Variant:
		var nearby := INF
		var piles := {}
		for slot in Run.LANDING_COUNT:
			if run.workshop_piles[slot] > 0:
				piles[Clearing.WORKSHOP_LANDINGS[slot]] = run.workshop_piles[slot]
		if run.knot_stock > 0:
			piles[Clearing.KNOT_PICKUP] = run.knot_stock
		for point: Vector3 in piles:
			nearby = minf(nearby, pos.distance_to(point))
		var target: Variant = null
		var best_size := 0
		var best_distance := INF
		for point: Vector3 in piles:
			var distance := pos.distance_to(point)
			var size := 1 + int(piles[point] >= 6) + int(piles[point] >= 16)
			if distance <= nearby + 5.0 and (size > best_size or (size == best_size and distance < best_distance)):
				target = point
				best_size = size
				best_distance = distance
		return target

	func _tick(seconds: float) -> void:
		if run.stage == Run.HEALTH.size() and run.hp > 0 and run.arrows == 0 and seconds > 0.0000001:
			if dry_streak == 0.0:
				dry_spells += 1
			dry_streak += seconds
			longest_dry = maxf(longest_dry, dry_streak)
			if walking:
				walking_empty += seconds
			elif refilling:
				waiting_empty += seconds
			else:
				other_empty += seconds
		super(seconds)

	func _collect_nearby() -> void:
		super()
		if run.arrows > 0:
			dry_streak = 0.0

	func _shoot() -> void:
		if run.stage == Run.HEALTH.size():
			var on_cadence := run.elapsed - run.last_volley <= maxf(0.35, run.shot_interval() * 1.55)
			var triple := run.volley_size() == 3 and run.arrows > 0
			if not on_cadence or not triple:
				triple_chain = 0
			if triple:
				if triple_chain == 0:
					triple_bursts += 1
				triple_chain += 1
				longest_chain = maxi(longest_chain, triple_chain)
			if last_release >= 0.0:
				longest_gap = maxf(longest_gap, run.elapsed - last_release)
			last_release = run.elapsed
		super()

func _initialize() -> void:
	var first := SupplyPilot.new()
	if not _measure("primera", first):
		return
	var early := Pilot.new()
	if not early.simulate("dano_con_apoyo", 10):
		_fail(early.failure)
		return
	var max_bundles: int = Pilot.Run.TREE.bundles.costs.size()
	for level in range(max_bundles + 1):
		var direct := SupplyPilot.new()
		direct.bundle_levels = level
		if level > 0 and not _measure("primera_atados_%d" % level, direct):
			return
		var replay := SupplyPilot.new()
		replay.run = early.run.prestige_successor(["damage"])
		replay.bundle_levels = level
		if replay.run == null:
			_fail("El primer retiro debe estar disponible después del árbol 10")
			return
		if not _measure("retiro10_atados_%d" % level, replay):
			return
		print("tiempo_con_retiro=", early.total_time + replay.total_time)
	var workshop := SupplyPilot.new()
	workshop.bundle_levels = max_bundles
	if not _measure("taller_atados_%d" % max_bundles, workshop, "taller"):
		return
	for perk: String in first.run.PRESTIGE_PERKS:
		var second := SupplyPilot.new()
		second.run = first.run.prestige_successor([perk])
		if second.run == null:
			_fail("El primer cobro debe poder pagar " + perk)
			return
		if not _measure("retorno_" + perk, second):
			return
	for goal: int in [1, 24]:
		var gather := SupplyPilot.new()
		gather.refill_goal = goal
		if not _measure("primera_atado_mayor_objetivo_%d" % goal, gather):
			return
	print("PASS: cada segundo sin munición del árbol 20 queda atribuido una vez.")
	quit(0)

func _measure(label: String, pilot: SupplyPilot, route := "dano_con_apoyo") -> bool:
	if not pilot.simulate(route):
		return _fail(pilot.failure)
	if pilot.run.rank_of("bundles") != pilot.bundle_levels:
		return _fail("Faltan niveles de Atados abundantes en " + label)
	var tree: Dictionary = pilot.rows.back()
	if not is_equal_approx(tree.empty_s, pilot.walking_empty + pilot.waiting_empty + pilot.other_empty):
		return _fail("Partición incompleta del tiempo sin flechas en " + label)
	print("%s vuelta=%.2f activo20=%.2f vacio=%.2f camina_total=%.2f camina_vacio=%.2f espera_produccion=%.2f otros=%.2f cortes=%d max_vacio=%.2f max_entre_sueltas=%.2f triples=%d sueltas=%d recogidas_flechas=%d max_rafaga=%d media_rafaga=%.2f" % [
		label, pilot.total_time, tree.active_s, tree.empty_s, tree.walking_s, pilot.walking_empty, pilot.waiting_empty,
		pilot.other_empty, pilot.dry_spells, pilot.longest_dry, pilot.longest_gap, tree.triples,
		tree.volleys, tree.workshop_collected, pilot.longest_chain, float(tree.triples) / maxi(1, pilot.triple_bursts)])
	for row: Dictionary in pilot.rows:
		for level in range(1, pilot.bundle_levels + 1):
			if "bundles/%d" % level in row.buys:
				print("  Atados abundantes nivel=", level, " árbol=", row.tree, " saldo_inicial=", row.sap_start,
					" gasto_total=", row.spent, " coste=", Pilot.Run.TREE.bundles.costs[level - 1])
	return true

func _fail(reason: String) -> bool:
	printerr("FAIL: ", reason)
	quit(1)
	return false
