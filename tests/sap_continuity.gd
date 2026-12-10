extends SceneTree
## The increasing HP wall must never dilute the N10 exchange rate.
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
	for n in range(10, Run.HEALTH.size() + 1):
		var run := _tree(n)
		for amount in [1, 9, 190, 300, 9500]:
			run.damage_part(amount, "body", "bow")
		_check(run.sap == 509, "10,000 damage pays 509 on tree %d" % n)
		var loaded := Run.new()
		_check(loaded.restore_state(run.save_state()), "Resume after several small payouts")
		if n == 10:
			continue
		loaded.strike_part(347_311, "body")
		_check(loaded.sap == 18_215, "One N10 health bar always pays 18,215 before break")
		loaded.damage_part(loaded.hp, "body", "bow")
		loaded.damage_part(100, "body", "bow")
		@warning_ignore("integer_division")
		var expected := loaded.max_hp() * 20_239 / 357_311
		_check(loaded.sap == expected, "Pay the break remainder once on tree %d" % n)

	# In 0.17, 10,000 damage on N11 earned 7. Preserve what was spent.
	var run := _tree(11)
	run.hp -= 10_000
	run.sap = 2
	var old := run.save_state()
	old.erase("sap_rate_from_ten")
	var loaded := Run.new()
	_check(loaded.restore_state(old) and loaded.sap == 504, "Credit 502 missing units on N11")
	_check(loaded.restore_state(loaded.save_state()) and loaded.sap == 504, "Do not credit twice")
	loaded.damage_part(347_311, "body", "bow")
	_check(loaded.sap == 18_210, "Continue across the old checkpoint without losing the fractional part")

	run = _tree(12)
	run.hp -= 10_000
	run.prestige_perks = ["sap"]
	run.sap = 17
	run.ranks = {"refund": 1, "rate_flat": 1}
	run.paid_prices = {"refund": [6], "rate_flat": [409_600]}
	old = run.save_state()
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
