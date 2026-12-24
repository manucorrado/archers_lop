extends SceneTree
## godot --headless --path . --script res://practice/compare_adjustments.gd [-- --write]
## No player profile or recorded run is required. Each branch owns its Run.

const Pilot := preload("res://practice/route_pilot.gd")
const Run := preload("res://scripts/run.gd")
const RESULT := "res://practice/results/ajustes-021.csv"
const COLUMNS := ["variant", "route", "lap", "mode", "tree", "active_s", "total_s", "walking_s",
	"waiting_s", "prep_s", "empty_s", "empty_count", "volleys", "triples", "longest_chain",
	"direct", "secondary", "paid", "volleys_s", "direct_s", "paid_s", "produced_s", "dispatches",
	"sent", "landed", "workshop", "knot", "seeds", "quiver_start", "quiver_end", "piles_start",
	"piles_end", "airborne_start", "airborne_end", "sap_start", "spent", "sap_end", "levels",
	"visits", "top_three_pct", "max_buy_gap_s", "bundles_available", "buys", "card"]
var lines := PackedStringArray([",".join(COLUMNS)])


class Trial extends Pilot:
	var workshop_first := false
	var last_useful_buy := 0.0
	var seen_buys := 0
	var samples: Array[Dictionary] = []

	func _apply_controls(variant: String) -> void:
		# A through D isolate price and ammo effects on the 0.21 opening.
		# E and F repeat B and D with 0.23 mechanics, including after a reset.
		var current := variant in ["E", "F"]
		run.legacy_volley_cost = variant == "A"
		run.legacy_seeds = not current
		run.gift_trial = 64 if current else 0
		run.fork_trial = 1 if current else 0

	func _build_plan(route: String) -> void:
		super(route)
		if workshop_first:
			# Same nine bearings as the original workshop-first route,
			# followed by the same combat and cheapest-level policy as Atlas.
			var supply := ["wheel", "capacity", "capacity", "pickup"]
			for id: String in supply:
				plan.erase(id)
			for index in range(1, 10):
				supply.append("wheel_step_%02d" % index)
			for i in supply.size():
				plan.insert(2 + i, supply[i])

	func _start_row(route: String) -> Dictionary:
		var data := super(route)
		data.merge({"mode": "ruta", "prep_s": 0.0, "visits": [], "prices": [],
			"max_buy_gap_s": 0.0, "bundles_available": []})
		return data

	func _visit_shop(tree: int) -> void:
		var before := next_buy
		super(tree)
		row.visits.append(str(next_buy - before))

	func _menu_time(seconds: float) -> void:
		super(seconds)
		if row.mode != "ruta":
			return
		row.max_buy_gap_s = maxf(row.max_buy_gap_s, run.elapsed - last_useful_buy)
		if next_buy > seen_buys:
			seen_buys = next_buy
			var id := plan[next_buy - 1]
			row.prices.append(run.paid_prices[id].back())
			# These three do not change the simulated shots, walks or supply.
			if id not in ["refund", "leap", "pet"]:
				last_useful_buy = run.elapsed
		var rank := run.rank_of("bundles")
		var bundle: Dictionary = Run.TREE.bundles
		if run.stage >= bundle.stage and run.rank_of(bundle.parent) > 0 and rank < bundle.costs.size() \
				and run.sap >= bundle.costs[rank] and str(rank + 1) not in row.bundles_available:
			row.bundles_available.append(str(rank + 1))

	func _fight(finish_cost: int) -> bool:
		if row.mode == "ruta" and run.stage in [9, 11, 15, 18, 20]:
			for mode in ["vacio", "reserva"]:
				var sample_pilot := Trial.new()
				if not sample_pilot._sample(self, mode):
					failure = sample_pilot.failure
					return false
				samples.append(sample_pilot.row)
		return super(finish_cost)

	func _sample(source: Trial, mode: String) -> bool:
		# Branch after buying. Keep the quiver, flights, aim and pickup point.
		# Clear ONLY the four piles in the empty control. Neither branch buys.
		if not run.restore_state(source.run.save_state()) or not run.workshop:
			failure = "No se pudo restaurar el corte del árbol %d" % source.run.stage
			return false
		# These two comparison flags are not part of a campaign save.
		run.legacy_volley_cost = source.run.legacy_volley_cost
		run.legacy_seeds = source.run.legacy_seeds
		pos = source.pos
		next_shot = source.next_shot
		var slot := run.workshop_piles.find(run.workshop_piles.max())
		if mode == "vacio":
			run.workshop_stock = 0
		row = _start_row("atlas")
		row.mode = mode
		var start := run.elapsed
		_walk(Clearing.WORKSHOP_LANDINGS[slot])
		if mode == "reserva":
			# Aim for twenty seconds of fire at the actual 60 Hz cadence,
			# capped at a body-only estimate of the remaining fight.
			var interval := ceilf(60.0 * run.shot_interval() - 0.000001) / 60.0
			var direct := run.damage() * run.volley_size()
			var power := direct * (4 if run.rank_of("rain") > 0 else 1)
			var goal := mini(ceili(20.0 / interval), ceili(float(run.hp) / power))
			if run.legacy_volley_cost:
				goal *= run.volley_size()
			while run.arrows + run.workshop_piles[slot] < goal:
				_advance(0.25)
				row.prep_s += 0.25
				if row.prep_s > 3600.0:
					failure = "Reserva inalcanzable en el árbol %d" % run.stage
					return false
		if not _fight(0):
			return false
		row.active_s = run.elapsed - start
		row.total_s = total_time
		row.sap_end = run.sap
		row.supply_end = _supply_snapshot()
		return true


func _initialize() -> void:
	var original := Run.TREE
	var ok := _compare()
	Run.TREE = original
	if not ok:
		quit(1)
		return
	var contents := "\n".join(lines) + "\n"
	if "--write" in OS.get_cmdline_user_args():
		var file := FileAccess.open(RESULT, FileAccess.WRITE)
		if not file or not file.store_string(contents):
			printerr("FAIL: no se pudo guardar " + RESULT)
			quit(1)
			return
		file.close()
	elif FileAccess.get_file_as_string(RESULT) != contents:
		printerr("FAIL: cambiaron los resultados de la comparación A–F")
		quit(1)
		return
	print("PASS: %d filas de rutas y reservas en A–F." % (lines.size() - 1))
	quit(0)


func _compare() -> bool:
	for variant in ["A", "B", "C", "C-taller", "D", "E", "F"]:
		if variant in ["D", "F"]:
			Run.TREE = Run.Paths.build_trial_d()
		else:
			Run.TREE = Run.Paths.build_tree(variant in ["C", "C-taller"])
		if variant == "C-taller":
			# Follow-up only. The strict nine-bearing opening waits for
			# these four connectors before investing in bow damage.
			var original := Run.Paths.build_tree()
			for index in range(6, 10):
				var id := "wheel_step_%02d" % index
				Run.TREE[id].costs = original[id].costs
		for route in ["dano_con_apoyo", "taller"]:
			var early := Trial.new()
			early.workshop_first = route == "taller"
			early._apply_controls(variant)
			if not early.simulate("atlas", 10):
				printerr("FAIL: ", early.failure)
				return false
			for lap in ["primera", "regreso"]:
				var pilot := Trial.new()
				pilot.workshop_first = early.workshop_first
				if lap == "regreso":
					pilot.run = early.run.prestige_successor(["sap"])
				if not pilot.run:
					printerr("FAIL: no se pudo reiniciar tras el 10")
					return false
				pilot._apply_controls(variant)
				if not pilot.simulate("atlas"):
					printerr("FAIL: ", pilot.failure)
					return false
				for data: Dictionary in pilot.rows + pilot.samples:
					if not _record(variant, route, lap, data):
						return false
				print("%s %s %s  %.1f s  %d niveles" % [variant, route, lap, pilot.total_time, pilot.next_buy])
	return true


func _record(variant: String, route: String, lap: String, data: Dictionary) -> bool:
	var a: Dictionary = data.supply_start
	var b: Dictionary = data.supply_end
	var paid: int = b.spent - a.spent
	var direct: int = b.direct - a.direct
	var seconds: float = data.active_s
	var picked := 0
	for source in a.pickups:
		data[source] = b.pickups[source] - a.pickups[source]
		picked += data[source]
	var landed: int = b.stock - a.stock + data.workshop
	var sent: int = landed + b.airborne - a.airborne
	data.prices.sort()
	var top := 0
	for price: int in data.prices.slice(-3):
		top += price
	if paid != (direct if variant == "A" else data.volleys) or b.arrows != a.arrows + picked - paid \
			or data.prices.size() != data.buys.size() or landed < 0 or sent < 0:
		printerr("FAIL: inventario o compras en %s %s %s árbol %d" % [variant, route, lap, data.tree])
		return false
	data.merge({"variant": variant, "route": route, "lap": lap, "direct": direct,
		"secondary": b.secondary - a.secondary, "paid": paid, "volleys_s": data.volleys / seconds,
		"direct_s": direct / seconds, "paid_s": paid / seconds, "produced_s": (sent + b.buffer - a.buffer) / seconds,
		"dispatches": b.sent - a.sent, "sent": sent, "landed": landed,
		"quiver_start": a.arrows, "quiver_end": b.arrows, "piles_start": a.piles, "piles_end": b.piles,
		"airborne_start": a.airborne, "airborne_end": b.airborne, "levels": data.buys.size(),
		"top_three_pct": 100.0 * top / maxi(1, data.spent)}, true)
	var values := PackedStringArray()
	for column: String in COLUMNS:
		var value: Variant = data[column]
		if value is float:
			values.append("%.3f" % value)
		elif value is Array:
			values.append("|".join(value))
		else:
			values.append(str(value))
	lines.append(",".join(values))
	return true
