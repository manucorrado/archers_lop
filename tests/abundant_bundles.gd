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
	run.sap = 399_999
	_check(not run.buy("bundles"), "The bundle upgrade requires its full price")
	run.sap += 1
	_check(run.buy("bundles") and run.sap == 0, "The first bundle level costs 400,000 sap")
	_check(run.workshop_batch_size() == 6 and is_equal_approx(run.production_rate(), 5.0),
		"With the wheel, six-arrow deliveries must be backed by five arrows per second")
	run.first_gift = "D03"
	_check(is_equal_approx(run.offers().wheel.current, 6.5) and is_equal_approx(run.offers().workshop.current, run.production_rate()),
		"Atlas rates include both the larger delivery and Wellspring")
	run.first_gift = ""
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
	_check(airborne.refund("bundles") and airborne.sap == 400_000,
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
	coarse.sap = 32_000_000
	_check(coarse.buy("bundles"), "Buy the second level before comparing delivery clocks")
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
	_test_second_level_and_old_receipts()
	if failures == 0:
		print("PASS: three, six and nine arrows per delivery, saved production, historical refunds and exact collection.")
	quit(1 if failures else 0)

func _test_second_level_and_old_receipts() -> void:
	var old := _equipped()
	_check(old.buy("bundles"), "Prepare a one-level save")
	var save := old.save_state()
	save.paid_prices.bundles = [2_000_000] # Original 0.20 receipt.
	var run := Run.new()
	_check(run.restore_state(save) and run.workshop_batch_size() == 6,
		"A 0.20 purchase keeps its original six-arrow delivery")
	var offer: Dictionary = run.offers().bundles
	_check(offer.current == 6 and offer.next == 9 and offer.refund_cost == 2_000_000,
		"The new purchase preview and old refund are independent")
	run.sap = 31_999_999
	_check(not run.buy("bundles"), "The second purchase requires the full price")
	run.sap += 1
	_check(run.buy("bundles") and run.sap == 0 and not run.buy("bundles"),
		"The second bundle level costs 32 million sap and completes the node")
	_check(run.workshop_batch_size() == 9 and is_equal_approx(run.production_rate(), 7.5),
		"The same wheel now sends nine arrows every 1.2 seconds")
	run.tick(1.15)
	var reloaded := Run.new()
	_check(reloaded.restore_state(run.save_state()) and reloaded.workshop_buffer == 8,
		"Resume eight stored arrows before the next nine-arrow dispatch")
	reloaded.tick(0.1)
	_check(reloaded.workshop_flights.size() == 1 and reloaded.workshop_flights[0].count == 9,
		"The next dispatch carries all nine arrows")
	_check(reloaded.refund("bundles") and reloaded.sap == 32_000_000 and reloaded.workshop_batch_size() == 6,
		"Refunding the new level restores the six-arrow rate")
	_check(reloaded.refund("bundles") and reloaded.sap == 34_000_000 and reloaded.workshop_batch_size() == 3,
		"Refunding the original level returns the two million actually paid")
	reloaded.tick(0.8)
	_check(reloaded.workshop_stock == 9, "Refunds cannot reduce a nine-arrow shipment in flight")
	_check(run.refund("bundles") and reloaded.restore_state(run.save_state()),
		"Refund while the nine-arrow batch is partly made and resume with the smaller size")
	reloaded.tick(0.1)
	_check(is_equal_approx(_produced(reloaded), 9.125), "The saved buffer is neither lost nor produced twice")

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
