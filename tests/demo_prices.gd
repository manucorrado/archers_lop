extends SceneTree
## Compare the optional price schedules in a separate process, including
## purchases made under the previous schedule and restored under the new one.

const Run := preload("res://scripts/run.gd")
var failures := 0


func _initialize() -> void:
	var original := Run.TREE
	var trial := Run.Paths.build_tree(true)
	var trial_d := Run.Paths.build_trial_d()
	_check(_catalogue(original) == [143, 105, 141_205, 710_608_000, 772_454_805], "Default prices changed")
	_check(_catalogue(trial) == [143, 74, 36_132, 613_710_400, 772_469_732], "Trial prices differ from proposal C")
	_check(original.size() == 114 and original.keys() == trial.keys(), "Both maps must have the same 114 nodes")
	var changes := 0
	for id: String in original:
		if original[id].costs != trial[id].costs:
			changes += 1
			_check(not Run.Paths.COSTS.has(id) and id not in Run.Paths.TRIAL_EXCEPTIONS, "Protected price changed for " + id)
	_check(changes == 56, "Only 56 automatic prices should change")
	_check(_catalogue(trial_d) == [143, 69, 49_094, 650_380_111, 772_454_805], "D changed the planned budget")
	_check(original.keys() == trial_d.keys(), "D must keep the original map")
	changes = 0
	for id: String in original:
		if original[id].costs != trial_d[id].costs:
			changes += 1
			_check(not Run.Paths.COSTS.has(id) and id not in Run.Paths.TRIAL_EXCEPTIONS, "Protected price changed in D for " + id)
	_check(changes == 62, "D must change exactly 62 automatic prices")
	for index in range(1, 10):
		var id := "wheel_step_%02d" % index
		_check(original[id].costs == trial_d[id].costs, "Workshop opening changed in D for " + id)
	_budget([116, 119, 120, 123, 127, 129, 133, 137, 141, 143], 18)
	# Save the original price of the first automatic level after the fork.
	var old := Run.new()
	old.sap = 2_000_000
	for id: String in ["damage", "refund", "weak", "combo", "steady", "damage_step_07", "damage_step_08"]:
		_check(old.buy(id), "Failed to buy " + id)
	var before := old.sap
	_check(old.buy("damage_step_09") and before - old.sap == 534, "Charge the original depth-five price")
	Run.TREE = trial
	_refunds(old.save_state(), before, 200_000)
	_budget([87, 96, 104, 110, 119, 123, 129, 135, 141, 143], 19)
	Run.TREE = trial_d
	_refunds(old.save_state(), before, 1_100_000)
	_budget([80, 88, 97, 108, 120, 126, 132, 137, 141, 143], 18, 19)
	Run.TREE = original
	if "--recording" in OS.get_cmdline_user_args():
		_check_openings(original, trial, 131_957_805)
		_check_openings(original, trial_d, 120_219_002)
	if failures == 0:
		print("PASS: optional price curve, budget cuts, bundle priority and historical receipts.")
	quit(1 if failures else 0)


func _check_openings(original: Dictionary, trial: Dictionary, expected_total: int) -> void:
	# Only for the original local trace. Never copy or include player data.
	var path := "res://build/versiones/0.21.0/partida-completa/metricas/partida.jsonl"
	var file := FileAccess.open(path, FileAccess.READ)
	if not file:
		_check(false, "The original 0.21 recording is unavailable")
		return
	var counts := {}
	var prior := {}
	var old_total := 0
	var new_total := 0
	var purchases := 0
	while file.get_position() < file.get_length():
		var event: Dictionary = JSON.parse_string(file.get_line())
		if event.evento != "mejoras":
			continue
		if not counts.has(event.vuelta):
			prior = {}
			counts[event.vuelta] = 0
		for id: String in event.mejoras:
			var rank := int(event.mejoras[id])
			if prior.get(id, 0) == rank:
				continue
			_check(rank == prior.get(id, 0) + 1, "Unexpected change in the recorded levels")
			prior[id] = rank
			var old_cost: int = original[id].costs[rank - 1]
			var new_cost: int = trial[id].costs[rank - 1]
			if event.arbol <= 10:
				counts[event.vuelta] += 1
				_check(old_cost == new_cost, "Opening price changed for " + id)
			if counts.size() == 4 and event.arbol == 15:
				purchases += 1
				old_total += old_cost
				new_total += new_cost
	_check(counts.values() == [34, 50, 31, 58], "All 173 recorded opening levels must match")
	_check(purchases == 53 and old_total == 67_398_078 and new_total == expected_total,
		"Unexpected price of the tree 15 basket")
	print("Checked 173 opening levels and all 53 purchases on tree 15 in the last lap.")


func _catalogue(tree: Dictionary) -> Array:
	var prices := []
	for rule: Dictionary in tree.values():
		prices.append_array(rule.costs)
	prices.sort()
	var small := prices.filter(func(cost): return cost <= 8000)
	return [prices.size(), small.size(), small.reduce(_add), prices.slice(-17).reduce(_add), prices.reduce(_add)]


func _add(a: int, b: int) -> int:
	return a + b


func _refunds(saved: Dictionary, before: int, replacement: int) -> void:
	for paid: int in [534, replacement]:
		var run := Run.new()
		_check(run.restore_state(saved), "Failed to load the previous receipt")
		var offer: Dictionary = run.offers().damage_step_09
		_check(offer.refund_cost == paid and offer.cost == replacement, "Receipt and replacement price must be independent")
		_check(run.refund("damage_step_09") and run.sap == before, "Refund must return only the receipt")
		var resumed := Run.new()
		_check(resumed.restore_state(run.save_state()) and not resumed.refund("damage_step_09")
			and resumed.sap == before, "A saved refund must not be repeatable")
		_check(resumed.buy("damage_step_09") and resumed.sap == before - replacement, "Rebuy at the new price")
		saved = resumed.save_state()


func _budget(expected: Array, second_bundle: int, single_bundle := 0) -> void:
	for policy: String in ["cheapest", "bundles", "single"]:
		var run := Run.new()
		var levels := 0
		var cuts := []
		var purchased_at := 0
		for tree in range(1, Run.SAP_BUDGET.size() + 1):
			run.stage = tree
			run.sap += Run.SAP_BUDGET[tree - 1] * (1 if policy == "single" else 2)
			var offers := run.offers()
			while true:
				var id := _cheapest(offers)
				if policy == "bundles" and offers.bundles.available:
					id = "bundles"
				if id.is_empty():
					break
				if not run.buy(id):
					_check(false, "Purchase rejected for " + id)
					return
				levels += 1
				if id == "bundles" and run.rank_of("bundles") == 2:
					purchased_at = tree
				offers = run.offers()
			if tree >= 11:
				cuts.append(levels)
		if policy == "cheapest":
			_check(cuts == expected and purchased_at == second_bundle, "Wrong budget cuts or bundle date: %s, %d" % [cuts, purchased_at])
		elif policy == "bundles":
			_check(purchased_at == 15, "Prioritizing the second bundle must unlock it by the end of tree 15")
		else:
			_check(levels == 142, "Single income supports 142 levels")
			if single_bundle:
				_check(purchased_at == single_bundle, "Single income should still buy both bundle levels before the final tree")


func _cheapest(offers: Dictionary) -> String:
	var next := ""
	for id: String in offers:
		if offers[id].available and (next.is_empty() or offers[id].cost < offers[next].cost
				or (offers[id].cost == offers[next].cost and id < next)):
			next = id
	return next


func _check(condition: bool, message: String) -> void:
	if not condition:
		failures += 1
		printerr("FAIL: ", message)
