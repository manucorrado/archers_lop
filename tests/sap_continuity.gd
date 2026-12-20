extends SceneTree
## Identical equipment gives identical damage. Each tree pays its whole budget.
const Run := preload("res://scripts/run.gd")
var failures := 0


func _check(ok: bool, message: String) -> void:
	if not ok:
		printerr("FAIL: ", message)
		failures += 1


func _tree(n: int) -> Run:
	var run := Run.new()
	run.stage = n
	run.hp = run.max_hp()
	return run


func _initialize() -> void:
	_test_opening()
	_test_legacy_boss_progress()
	var previous_income := 0
	for n in range(10, Run.HEALTH.size() + 1):
		var run := _tree(n)
		for amount in [1, 9, 190, 300, 500]:
			run.damage_part(amount, "body", "bow")
		_check(run.sap >= previous_income and (n != 10 or run.sap == 2_207),
			"1,000 effective damage never earns less after tree 10, at tree %d" % n)
		previous_income = run.sap
		var single := _tree(n)
		single.damage_part(1000, "body", "bow")
		_check(single.sap == run.sap and single.sap_progress() == run.sap_progress(),
			"Splitting hits does not discard fractional sap at tree %d" % n)
		var loaded := Run.new()
		_check(loaded.restore_state(run.save_state()), "Resume after several small payouts")
		for phase in (3 if n == 10 else 1):
			loaded.strike_part(loaded.hp, "root_%d" % phase if n == 10 else "body")
		loaded.damage_part(100, "body", "bow")
		_check(loaded.sap == Run.SAP_BUDGET[n - 1] and loaded.sap_progress() == 0,
			"Pay the break remainder once on tree %d" % n)

	# In 0.17, 10,000 damage on N11 earned 7. Preserve what was spent.
	var run := _tree(11)
	run.sap = 2
	var old := run.save_state()
	old.target_max_hp = 34_397_100
	old.hp = old.target_max_hp - 10_000
	old.erase("sap_rate_from_ten")
	var loaded := Run.new()
	_check(loaded.restore_state(old) and loaded.sap == 504, "Credit 502 missing units on N11")
	_check(loaded.restore_state(loaded.save_state()) and loaded.sap == 504, "Do not credit twice")
	loaded.damage_part(loaded.hp, "body", "bow")
	_check(loaded.sap == 1_948_338 - 5, "Finish a converted tree without double payment after spending five sap")

	run = _tree(12)
	run.prestige_perks = ["sap"]
	run.sap = 17
	run.ranks = {"refund": 1, "rate_flat": 1}
	run.paid_prices = {"refund": [6], "rate_flat": [409_600]}
	old = run.save_state()
	old.target_max_hp = 58_000_000
	old.hp = old.target_max_hp - 10_000
	old.erase("sap_rate_from_ten")
	var due := 2 * ((1_948_338 - 26_880) + (509 - 8))
	_check(loaded.restore_state(old) and loaded.sap == 17 + due, "Double both completed and partial differences")
	_check(loaded.refund("rate_flat") and loaded.sap == 17 + due + 409_600, "Refund the historical receipt")

	run = _tree(20)
	run.hp = 0
	run.sap = 12
	old = run.save_state()
	old.erase("sap_rate_from_ten")
	_check(loaded.restore_state(old) and loaded.sap == 12 + 653_536_619, "Include the last break on a finished run")
	var successor: Run = loaded.prestige_successor(["damage"])
	_check(successor != null and successor.sap == 0, "Compensation belongs to the old lap")
	old.erase("sap_budget_rule")
	_check(loaded.restore_state(old) and loaded.sap == 12, "Do not apply budget compensation to pre-budget saves")
	if failures == 0:
		print("PASS: N10–20 sap continuity, rounding, last hits, one-time migration, permanent income and refunds.")
	quit(1 if failures else 0)


func _test_opening() -> void:
	var first := _tree(10)
	first.hp = 0
	first.chosen_gift = "D08"
	for perk in ["", "rate", "damage", "sap"]:
		var run: Run = Run.new() if perk == "" else first.prestige_successor([perk])
		var base := 15 if perk == "damage" else 10
		for n in range(1, Run.HEALTH.size() + 1):
			run.stage = n
			run.hp = run.max_hp()
			_check(run.damage() == base and run.volley_damage() == base and run.rain_damage() == base,
				"An unmodified bow stays constant on tree %d with '%s'" % [n, perk])
		run.stage = 2
		run.hp = run.max_hp()
		_check(run.buy("damage"), "The free root is available after a reset")
		var shot := 18 if perk == "damage" else 12
		for i in 3:
			var impact := run.manual_impact("body", run.volley_damage(), run.volley_damage(true), 0)
			_check(impact.direct == shot, "Only the damage branch raises arrow strength")
			if i == 0:
				var progress := run.sap_progress()
				_check(run.sap == 0 and is_equal_approx(progress, shot / 27.0), "First partial reward is visible")
				var next := Run.new()
				_check(next.restore_state(run.save_state()) and next.snapshot().sap_progress == progress,
					"Closing between payouts preserves the earned fraction")
				run = next
		_check(run.sap == (2 if perk in ["damage", "sap"] else 1), "Three normal hits award the expected sap")
		for n in [3, 4]:
			run.damage_part(run.hp, "body")
			_check(run.next_knot() and run.stage == n and run.damage() == shot,
				"Entering the next tree alone never improves damage")


func _test_legacy_boss_progress() -> void:
	var restored := Run.new()
	var old := _tree(5).save_state()
	old.target_max_hp = 19_430
	old.hp = 9716
	_check(restored.restore_state(old) and restored.vulnerability("body") == 1,
		"One point before the old split stays one point before the new split")
	old.split = true
	old.hp = 1
	old.left_hp = 0
	old.right_hp = 1
	_check(restored.restore_state(old) and restored.left_hp == 0 and restored.right_hp == 1 and restored.hp == 1,
		"An old split does not revive the broken side or kill the remaining one")
	old = _tree(10).save_state()
	old.target_max_hp = 357_311
	for phase in 3:
		old.core_phase = phase
		old.hp = floori(old.target_max_hp * (2 - phase) / 3.0) + 1
		_check(restored.restore_state(old) and restored.core_needs_hit() and restored.vulnerability("body") == 1,
			"The old required hollow remains playable after conversion")
	old = _tree(20).save_state()
	old.target_max_hp = 6_700_000_000
	old.hp = old.target_max_hp / 2
	old.sap = 170_776_298
	_check(restored.restore_state(old) and restored.sap == old.sap and restored.hp == 1_174_943,
		"A 0.20 campaign retains both the old wallet and the relative remaining health")
	_check(restored.restore_state(restored.save_state()), "A second save retains the old combat payment")
	restored.damage_part(restored.hp, "body")
	_check(restored.sap == 379_504_969, "The old and new scales pay the same total at the final break")
