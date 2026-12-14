extends SceneTree
## Paid late-game supply, including refund and partially produced deliveries.

const Run := preload("res://scripts/run.gd")
var failures := 0

func _initialize() -> void:
	var run := _equipped()
	run.stage = 10
	run.hp = run.max_hp()
	_check(not run.buy("bundles") and run.offers().bundles.stage == 11,
		"The late purchase must wait for tree 11")
	run.stage = 11
	run.hp = run.max_hp()
	run.sap = 1_999_999
	_check(not run.buy("bundles"), "The bundle upgrade requires its full price")
	run.sap += 1
	_check(run.buy("bundles") and run.sap == 0, "The bundle upgrade costs two million sap")
	_check(run.workshop_batch_size() == 6 and is_equal_approx(run.production_rate(), 5.0),
		"With the wheel, six-arrow deliveries must be backed by five arrows per second")
	run.tick(1.1)
	_check(run.workshop_buffer == 5 and is_equal_approx(run.workshop_fraction, 0.5),
		"An unfinished six-arrow delivery keeps five and a half produced arrows")
	var restored := Run.new()
	_check(restored.restore_state(run.save_state()), "Resume an unfinished abundant bundle")
	run.tick(0.2)
	restored.tick(0.2)
	_check(run.workshop_flights.size() == 1 and run.workshop_flights[0].count == 6,
		"The next launch contains six physical arrows")
	var airborne := Run.new()
	_check(airborne.restore_state(run.save_state()), "Resume a six-arrow flight")
	var before := _produced(airborne)
	_check(airborne.refund("bundles") and airborne.sap == 2_000_000,
		"Refund the actual price of the upgrade")
	_check(is_equal_approx(before, _produced(airborne)) and airborne.workshop_flights[0].count == 6,
		"Refund preserves arrows already produced and the existing flight")
	var refunded := Run.new()
	_check(refunded.restore_state(airborne.save_state()), "A refunded flight is still a valid save")
	airborne.tick(3.0)
	refunded.tick(3.0)
	_check(is_equal_approx(_produced(airborne), before + 7.5)
		and is_equal_approx(_produced(airborne), _produced(refunded)),
		"After refund, subsequent production returns to the ordinary wheel rate")
	restored.tick(3.0)
	run.tick(3.0)
	_check(is_equal_approx(_produced(run), _produced(restored)), "Restoration preserves all stock")
	var coarse := _equipped()
	coarse.buy("bundles")
	var fine := Run.new()
	_check(fine.restore_state(coarse.save_state()), "Prepare the equivalent fine-step run")
	coarse.tick(12.37)
	for step in 1237:
		fine.tick(0.01)
	_check(is_equal_approx(_produced(coarse), _produced(fine))
		and coarse.workshop_piles == fine.workshop_piles
		and coarse.batches_launched == fine.batches_launched,
		"Large and small steps conserve production, arrivals and launch order")
	coarse.arrows = coarse.capacity() - 4
	coarse.workshop_piles[0] = 18
	_check(coarse.collect(true, 0) == 4 and coarse.workshop_piles[0] == 14,
		"A nearly full quiver leaves the remaining arrows on the ground")
	var legacy := _equipped()
	var old_save := legacy.save_state()
	var old_run := Run.new()
	_check(old_run.restore_state(old_save) and old_run.workshop_batch_size() == 3,
		"Existing ownership keeps the ordinary three-arrow delivery")
	# A refund before the next tick can leave more than one ordinary batch ready.
	var buffered := _equipped()
	buffered.buy("bundles")
	buffered.tick(1.1)
	buffered.refund("bundles")
	var buffered_reload := Run.new()
	_check(buffered_reload.restore_state(buffered.save_state()), "Refund a partly made larger delivery")
	buffered_reload.tick(0.1)
	_check(is_equal_approx(_produced(buffered_reload), 5.75),
		"Returning to small deliveries cannot duplicate the saved buffer")
	if failures == 0:
		print("PASS: paid abundant bundles, late unlock, saved production, refunds and exact collection.")
	quit(1 if failures else 0)

func _equipped() -> Run:
	var run := Run.new()
	run.stage = 11
	run.hp = run.max_hp()
	run.sap = 3_000_000
	for id: String in ["damage", "workshop", "wheel", "capacity", "pickup", "refund"]:
		_check(run.buy(id), "Can buy prerequisite " + id)
	return run

func _produced(run: Run) -> float:
	var total := float(run.workshop_stock + run.workshop_buffer) + run.workshop_fraction
	for flight: Dictionary in run.workshop_flights:
		total += flight.count
	return total

func _check(condition: bool, message: String) -> void:
	if not condition:
		failures += 1
		printerr("FAIL: ", message)
