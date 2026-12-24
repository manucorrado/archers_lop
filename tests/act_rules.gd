extends SceneTree
## Comprueba las reglas de los dos actos sin depender del perfil del jugador.

const Run := preload("res://scripts/run.gd")
var failures := 0


func _initialize() -> void:
	_test_build_and_combo()
	_test_damage_to_sap()
	_test_fracture_order()
	_test_encounters()
	_test_boss_and_gifts()
	_test_spark_at_boss_threshold()
	_test_gift_effects()
	_test_observed_session()
	_test_empty_return()
	_test_workshop_scatter()
	_test_wheel_deliveries()
	_test_tree_costs()
	_test_refunds()
	_test_volley_and_cadence()
	_test_precise_and_steady()
	_test_second_act()
	_test_dark_timber_acts()
	_test_required_core()
	if failures == 0:
		print("PASS: four acts, rank purchases and refunds, volley and precision, scattered arrows, save migration, bosses and rewards.")
	quit(1 if failures > 0 else 0)


func _expect(condition: bool, description: String) -> void:
	if not condition:
		printerr("FAIL: ", description)
		failures += 1


func _test_build_and_combo() -> void:
	var run := Run.new()
	for i in 6:
		run.begin_volley()
		run.note_shot()
		run.manual_impact("body", run.damage(), run.damage(true), 0)
	_expect(run.sap == 6 and run.hp == 100, "Six 10-damage arrows earn six of the first combat budget")
	_expect(is_equal_approx(run.combo, 1.0) and run.combo_grace == 0, "Body hits cannot build a locked combo")
	_expect(run.buy("damage") and run.damage() == 12, "The first purchase changes the next shot")
	run.damage_part(100, "body")
	run.next_knot()
	run.sap = 350
	_expect(not run.buy("recurve") and not run.buy("spark"), "Sap alone cannot skip a parent purchase")
	_expect(run.buy("workshop"), "Damage opens the workshop")
	run.damage_part(run.hp, "body")
	run.next_knot()
	_expect(run.buy("weak") and run.buy("spark") and run.buy("combo"), "Precision opens both spark and combo")
	var post_purchase_hits := run.hits
	for i in 7:
		var impact := run.manual_impact("body", run.damage(), run.damage(true), 0)
		_expect(impact.spark == 0, "Chispa waits for its eighth primary hit")
	var discharge := run.manual_impact("body", run.damage(), run.damage(true), 0)
	_expect(discharge.spark == 20 and run.hits == post_purchase_hits + 8,
		"Chispa pays damage without increasing manual hits")
	var before := run.combo
	run.tick(run.combo_delay())
	_expect(is_equal_approx(before, run.combo), "Combo holds during the grace period")
	run.tick(0.4)
	_expect(is_equal_approx(run.combo, before - 0.2), "Combo decays by half a unit per second")
	run.damage_part(run.hp, "body")
	run.next_knot()
	_expect(run.buy("rate"), "Rate opens the next bow")
	var balance := run.sap
	var arrows := run.arrows
	_expect(run.buy("recurve") and run.sap == balance - 100, "Recurve costs 100")
	_expect(run.bow == "recurve" and is_equal_approx(1.0 / run.shot_interval(), 2.8), "First rate rank adds 12% of the recurve's base rate")
	_expect(run.equip("branch") and run.arrows == arrows and is_equal_approx(1.0 / run.shot_interval(), 1.12),
		"Changing bows preserves the quiver and changes cadence")


func _test_damage_to_sap() -> void:
	var one := Run.new()
	one.damage_part(63, "body")
	var many := Run.new()
	for amount in [1, 16, 8, 13, 9, 16]:
		many.damage_part(amount, "body")
	_expect(one.sap == 7 and one.sap == many.sap, "Splitting damage never changes its base payment")
	var resumed := Run.new()
	_expect(resumed.restore_state(many.save_state()), "Partial progress survives a checkpoint")
	resumed.strike_part(89, "body")
	_expect(resumed.sap == 17, "Workshop becomes affordable after 152 damage")
	resumed.damage_part(7, "body")
	_expect(resumed.sap == 17, "The final combat unit and break reward are still pending")
	resumed.damage_part(9999, "body")
	resumed.damage_part(9999, "body")
	_expect(resumed.sap == 20, "Breaking pays the last combat unit and two more exactly once")
	resumed.next_knot()
	resumed.damage_part(269, "body")
	_expect(resumed.sap == 29, "The second tree has a separate budget of 20 combat and three break sap")
	resumed.damage_part(resumed.hp, "body")
	_expect(resumed.sap == 43, "Each tree pays its whole budget")
	resumed.next_knot()
	var old := resumed.save_state()
	old.erase("sap_budget_rule")
	old.sap_remainder = 7
	old.combo = 3.0
	old.combo_grace = 2.4
	_expect(one.restore_state(old) and one.sap == resumed.sap
		and one.combo == 1.0 and one.combo_grace == 0, "A legacy profile keeps its wallet and cannot retain a locked streak")
	one.sap += 190
	_expect(one.buy("damage") and one.buy("weak") and one.buy("combo") and one.buy("refund"), "A fresh combo purchase starts a streak")
	one.manual_impact("body", 10, 15, 0)
	_expect(one.combo > 1 and one.refund("combo") and one.combo == 1.0 and one.combo_grace == 0, "Refunding the combo clears it immediately")
	var saved_sap := one.sap
	one.manual_impact("body", 40, 60, 0)
	_expect(one.sap == saved_sap + 2 and one.combo == 1.0, "Refunded combo no longer grows")
	var last := Run.new()
	last.stage = 20
	last.hp = last.max_hp()
	last.prestige_perks = ["sap"]
	last.damage_part(last.hp - 1, "body")
	_expect(last.sap == 2 * 341_554_326, "Cumulative damage preserves the final combat budget until the last point")
	last.strike_part(100, "body")
	_expect(last.sap == 2 * 379_504_969, "Permanent income doubles the combat and break portions")
	var streak := Run.new()
	streak.ranks.combo = 1
	var volley := {}
	streak.manual_impact("body", 1, 2, 0, volley)
	streak.tick(0.1)
	streak._offer_target()
	streak.manual_impact("target", 1, 2, streak.target_serial, volley)
	streak.manual_impact("body", 1, 2, 0, volley)
	_expect(streak.combo == 1.5 and is_equal_approx(streak.combo_grace, 3.4),
		"A late precision hit replaces the ordinary gain without refreshing the same release twice")
	var old_streak := streak.save_state()
	old_streak.bonus_fraction = 0.99
	old_streak.max_combo = 6.0
	_expect(streak.restore_state(old_streak) and streak.combo == 1.5 and streak.max_combo == 1.5,
		"Only the active streak carries over from the old sap rule")
	for i in 20:
		streak.manual_impact("body", 1, 2, 0)
	_expect(streak.combo == 6.0 and streak.volley_damage() == 15 and streak.rain_damage() == 10,
		"Repeated releases reach the 50 percent cap for direct arrows only")
	streak.damage_part(160, "body", "bow")
	_expect(streak.sap == 20, "Even a full streak pays only the tree's fixed budget")
	streak.next_knot()
	streak.tick(streak.combo_delay() + 10.1)
	_expect(streak.combo == 1.0 and streak.volley_damage() == streak.damage(), "The bonus expires after grace and decay")


func _test_fracture_order() -> void:
	var run := Run.new()
	for stage in range(1, Run.HEALTH.size() + 1):
		run.stage = stage
		_expect(run.snapshot().fracture_variant == 1 + (stage - 1) % 2, "Alternate breaks within a lap")
	run.hp = 0
	var next: Run = run.prestige_successor(["damage"])
	_expect(next.fracture_variant() == 2, "First prestige reverses the order")
	var saved := next.save_state()
	var loaded := Run.new()
	_expect(loaded.restore_state(saved) and loaded.fracture_variant() == 2, "Keep the order through saves")
	loaded.stage = 5
	_expect(loaded.fracture_variant() == 2, "The next split boss uses the other animation")
	loaded.split = true
	_expect(loaded.replay_successor().fracture_variant() == 1, "Replay after the split reverses the order again")
	saved.erase("reverse_fractures")
	_expect(loaded.restore_state(saved) and loaded.fracture_variant() == 1, "Legacy saves start in the default order")
	saved.reverse_fractures = "bad"
	_expect(not loaded.restore_state(saved), "Reject a malformed order")


func _test_encounters() -> void:
	var run := Run.new()
	run.run_seed = 492
	run.sap = 8
	run.buy("damage")
	run.damage_part(run.hp, "body")
	run.next_knot()
	run.tick(2.0)
	_expect(run.target_active and run.target_serial == 1, "The first diana is shown during N2")
	var impact := run.manual_impact("target", run.damage(), run.damage(true), run.target_serial)
	_expect(impact.weak_spot and impact.direct == run.damage(true) and run.combo == 1.0, "A diana rewards a precise hit before combo is purchased")
	_expect(not run.manual_impact("body", run.damage(), run.damage(true), 0).weak_spot,
		"A regular body hit does not emit weak-point feedback")
	run.tick(8)
	_expect(run.seeds.is_empty() and run.event_serial == 0, "Dianas alone never unlock the seed harvest")
	run.sap = 250
	_expect(run.buy("workshop") and run.buy("wheel") and run.buy(Run.Paths.SEED_NODE), "The workshop wheel unlocks the seed purchase")
	_expect(is_equal_approx(run.production_rate(), 2.525), "Seed ownership retains the workshop gear's production")
	run.tick(8)
	_expect(run.seeds.size() == 3, "The first seed rain displays its targets")
	_expect(run.seeds[0].duration != run.seeds[1].duration and run.seeds[1].duration != run.seeds[2].duration,
		"The three falls have individual durations")
	impact = run.manual_impact("seed_0", run.damage(), run.damage(true), run.event_serial)
	_expect(impact.hit and impact.direct == 0 and run.seed_drops == {"seed_0": 20, "seed_0_outer": 20},
		"A seed scatters forty arrows in two distinct bundles")
	_expect(not run.manual_impact("seed_0", 10, 15, run.event_serial).hit, "A second hit cannot collect the same reward")
	run.arrows = run.capacity() - 1
	_expect(run.collect_seeds("seed_0") == 1 and run.seed_drops.seed_0 == 19, "Partial collection leaves the remainder")
	var restored := Run.new()
	_expect(restored.restore_state(run.save_state()), "An active event can be restored")
	_expect(restored.save_state() == run.save_state(), "RNG, event, combo and drops survive restore")
	var full := Run.new()
	full.restore_state(restored.save_state())
	var token := full.event_serial
	_expect(full.manual_impact("seed_1", 10, 15, token).hit and full.seed_drops.seed_1 == 20
		and full.seed_drops.get("seed_1_outer") == 20, "The second hit adds forty arrows")
	_expect(full.manual_impact("seed_2", 10, 15, token).hit and full.seed_drops.seed_2 == 80
		and full.seed_drops.get("seed_2_outer") == 80 and full.snapshot().seed_bonus == 240
		and full.seeds.is_empty(), "The third hit includes the entire harvest bonus exactly once")
	_expect(not full.manual_impact("seed_2", 10, 15, token).hit, "A late volley never repeats the completion bonus")
	_expect(full.collect_seeds("seed_2") == 0 and full.seed_drops.seed_2 == 80, "Even the complete harvest waits for quiver space")
	var old := restored.save_state()
	old.erase("seed_hits")
	old.erase("last_seed_bonus")
	old.ranks.erase(Run.Paths.SEED_NODE)
	old.paid_prices.erase(Run.Paths.SEED_NODE)
	for seed_state: Dictionary in old.seeds:
		seed_state.erase("duration")
		seed_state.remaining = 7.0
	old.event_remaining = 7.0
	var migrated := Run.new()
	_expect(migrated.restore_state(old) and migrated.seed_hits == 1 and migrated.seeds[0].duration == 9.0,
		"An active pre-upgrade wave resumes at its old speed and with its existing hits")
	_expect(migrated.manual_impact("seed_1", 10, 15, token).hit and migrated.manual_impact("seed_2", 10, 15, token).hit,
		"The legacy wave can be finished")
	migrated.seen_target = true
	migrated.event_clock = 0.0
	migrated.tick(0.1)
	_expect(migrated.event_serial == token, "A legacy player must purchase the upgrade for subsequent waves")
	var missed := Run.new()
	missed.restore_state(restored.save_state())
	missed.tick(8.5)
	_expect(missed.seeds.size() == 1 and missed.seed_hits == 1 and missed.event_remaining > 0,
		"The fast seed lands while the slower seed is still hittable")
	var remaining_id: String = missed.seeds[0].id
	_expect(missed.manual_impact(remaining_id, 10, 15, token).hit and missed.seed_drops[remaining_id] == 20
		and missed.seed_drops.get(remaining_id + "_outer") == 20
		and missed.snapshot().seed_bonus == 0, "Two hits and a miss pay eighty arrows before collection")
	var refund := Run.new()
	refund.restore_state(restored.save_state())
	_expect(refund.buy("refund") and refund.refund(Run.Paths.SEED_NODE) and refund.seeds.is_empty()
		and refund.seed_drops.seed_0 == 19 and not refund.manual_impact("seed_1", 10, 15, token).hit,
		"Refunding closes the active wave and keeps already earned physical drops")
	run.tick(11)
	restored.tick(11)
	_expect(run.event_remaining == 0 and run.hp > 0 and restored.save_state() == run.save_state(),
		"Expiring the event leaves identical campaign progress")


func _test_boss_and_gifts() -> void:
	var run := Run.new()
	run.run_seed = 921
	for i in 4:
		run.damage_part(run.hp, "body")
		run.next_knot()
	var budget_before := run.sap
	var first_half := floori(run.max_hp() * 0.5)
	_expect(run.damage_part(run.max_hp() * 2, "body") == first_half, "Overshoot stops at the split")
	_expect(run.split and run.left_hp + run.right_hp == run.hp, "The remaining health belongs to two live roots")
	var checkpoint := Run.new()
	checkpoint.restore_state(run.save_state())
	var left_before := run.left_hp
	_expect(checkpoint.damage_part(100000, "body") == 0, "The old body cannot take split damage")
	run.damage_part(100000, "left")
	checkpoint.damage_part(100000, "left")
	_expect(checkpoint.save_state() == run.save_state() and left_before > 0 and run.hp == run.right_hp,
		"Resuming the split yields the same checkpoint after the first lobe")
	_expect(run.damage_part(100000, "left") == 0 and run.hp > 0, "A destroyed lobe cannot damage the other")
	run.damage_part(100000, "right")
	_expect(run.hp == 0 and run.sap == budget_before + 378, "Boss halves and overshoots only pay for effective damage")
	run.prepare_gifts()
	var offer := run.gift_offer.duplicate()
	_expect(offer.size() == 3 and offer[0] != offer[1] and offer[0] != offer[2] and offer[1] != offer[2],
		"The three offered cards are distinct")
	checkpoint.restore_state(run.save_state())
	checkpoint.prepare_gifts()
	_expect(checkpoint.gift_offer == offer and not offer.has("D03"), "Offer keeps its exact order and excludes the workshop card without a workshop")
	_expect(checkpoint.choose_gift(offer[1]) and not checkpoint.choose_gift(offer[0]), "Exactly one choice can be confirmed")
	run.restore_state(checkpoint.save_state())
	_expect(run.chosen_gift == offer[1] and run.gift_offer.is_empty(), "The confirmed gift survives a second resume")


func _test_spark_at_boss_threshold() -> void:
	var run := Run.new()
	for i in 4:
		run.damage_part(run.hp, "body")
		run.next_knot()
	run.buy("damage")
	run.buy("weak")
	run.buy("spark")
	for i in 7:
		run.manual_impact("body", run.damage(), run.damage(true), 0)
	run.damage_part(run.vulnerability("body") - run.damage() - 10, "body")
	var before := run.save_state()
	var result := run.manual_impact("body", run.damage(), run.damage(true), 0)
	_expect(result.spark == 10 and run.split and run.left_hp + run.right_hp == run.hp,
		"The eighth-hit spark opens the boss split and discards its excess damage")
	var checkpoint := Run.new()
	checkpoint.restore_state(before)
	checkpoint.manual_impact("body", checkpoint.damage(), checkpoint.damage(true), 0)
	_expect(checkpoint.save_state() == run.save_state(), "Replaying a pending threshold hit reproduces the exact same payment")
	var after := run.save_state()
	var repeated := run.manual_impact("body", 100000, 100000, 0)
	_expect(not repeated.hit and after == run.save_state(), "A late hit on the body cannot repeat the split or its payment")


func _test_gift_effects() -> void:
	for id: String in Run.FIRST_GIFTS + Run.LATER_GIFTS + ["D03"]:
		var run := Run.new()
		run.gift_offer = [id]
		run.choose_gift(id)
		match id:
			"D01": _expect(is_equal_approx(run.shot_interval(), 1.0 / 1.5), "Hare's pulse changes cadence")
			"D03": _expect(is_equal_approx(run.production_rate(), 1.625), "Wellspring multiplies workshop output")
			"D04": _expect(run.damage() == 12, "Living bark changes manual damage")
			"D08": _expect(run.capacity() == 48, "Deep quiver holds an extra 24 arrows")
			"D09": _expect(is_equal_approx(run.pickup_radius(), 3.5), "Magnetic leaves extends pickup reach")
			"D14":
				run.ranks.combo = 1
				run.manual_impact("body", 10, 15, 0)
				_expect(is_equal_approx(run.combo_grace, 5.5), "Long breath extends the unlocked combo window")


func _test_observed_session() -> void:
	var run := Run.new()
	run.sample_session(5000000)
	run.tick(6)
	run.sample_session(11000000)
	run.manual_impact("body", 10, 15, 0)
	run.sap = 4
	# Three minutes reading the shop with simulation paused.
	run.sample_session(191000000)
	run.buy("damage")
	_expect(run.observations.first_purchase == 6 and run.session_observations.first_purchase == 186,
		"Time spent reading the shop counts towards the observed 90-second target")
	var data := run.save_state()
	var restored := Run.new()
	restored.restore_state(data)
	restored.sample_session(2000000000)
	restored.sample_session(2003000000)
	restored.mark("after_reopen")
	_expect(restored.session_observations.after_reopen == 189 and restored.observations.after_reopen == 6,
		"Only time in an open session is added after loading into pause")
	for field in ["session_elapsed_us", "session_observations", "at_workshop"]:
		data.erase(field)
	var legacy := Run.new()
	_expect(legacy.restore_state(data), "An older checkpoint without observed times still loads")
	legacy.sample_session(9000000)
	legacy.mark("after_legacy_load")
	_expect(legacy.observations.first_purchase == 6 and legacy.session_observations.is_empty(),
		"An unknown observed duration is never inferred from active campaign time")


func _test_empty_return() -> void:
	var run := Run.new()
	run.ranks["workshop"] = 1
	run.arrows = 0
	run.workshop_stock = 1
	run.observe_workshop_visit(true)
	run.collect(true)
	run.begin_volley()
	run.note_shot()
	run.observe_workshop_visit(true)
	run.workshop_stock = 1
	run.collect(true)
	run.begin_volley()
	run.note_shot()
	var restored := Run.new()
	restored.restore_state(run.save_state())
	restored.observe_workshop_visit(true)
	_expect(not restored.observations.has("returned_empty_to_workshop"),
		"Shooting on the workshop tray and reloading in place are not new visits")
	restored.observe_workshop_visit(false)
	restored.observe_workshop_visit(true)
	_expect(restored.observations.has("returned_empty_to_workshop"),
		"Returning from outside with an empty quiver records a distinct visit")


func _test_workshop_scatter() -> void:
	var run := Run.new()
	run.ranks = {"damage": 1, "workshop": 1}
	run.run_seed = 0
	run.tick(2.5)
	_expect(run.workshop_stock == 0 and run.workshop_flights.size() == 1 and run.workshop_flights[0].count == 3,
		"The first three crafted arrows leave together before they can be picked up")
	var restored := Run.new()
	_expect(restored.restore_state(run.save_state()), "A batch in flight saves and loads")
	for game in [run, restored]:
		game.tick(7.9)
		_expect(game.workshop_piles == [3, 3, 3, 3], "Four batches land in distinct zones")
		game.arrows = 23
		_expect(game.collect(true, 2) == 1 and game.workshop_piles == [3, 3, 2, 3],
			"A partial pickup takes only the landed arrows next to the archer")
		_expect(is_equal_approx(game.workshop_stock + game.collected + game.workshop_buffer + game.workshop_fraction, 13),
			"Ground, quiver, buffer and fractional production account for all thirteen arrows")
	_expect(restored.save_state() == run.save_state(), "Relaunch preserves the batch destination and balances")
	var legacy := run.save_state()
	for field in ["workshop_piles", "workshop_buffer", "workshop_flights", "batches_launched"]:
		legacy.erase(field)
	legacy.workshop_stock = 31
	_expect(restored.restore_state(legacy) and restored.workshop_stock == 31 and restored.workshop_piles == [31, 0, 0, 0],
		"All arrows saved at an H2 tray transfer to a reachable landing zone")


func _test_wheel_deliveries() -> void:
	for upgraded: bool in [false, true]:
		var run := Run.new()
		run.run_seed = 0
		run.sap = 38
		_expect(run.buy("damage") and run.buy("workshop"), "Reach the workshop with the starting bow")
		if upgraded:
			_expect(run.buy("wheel"), "The wheel costs 21 sap")
		var period := 1.2 if upgraded else 2.4
		run.tick(period - 0.01)
		_expect(run.workshop_flights.is_empty(), "No bundle leaves before three arrows are ready")
		run.tick(0.02)
		_expect(run.workshop_flights.size() == 1 and run.workshop_flights[0].count == 3, "Both rates launch exactly three")
		run.tick(3 * period + 0.8)
		_expect(run.workshop_piles == [3, 3, 3, 3], "Four consecutive bundles rotate through all four sectors")

	# A 0.14 save may contain a flying six-pack and enough stock for another launch.
	var old := Run.new()
	old.run_seed = 0
	old.ranks = {"damage": 1, "workshop": 1, "wheel": 1, "refund": 1}
	var state := old.save_state()
	state.erase("sap_budget_rule")
	state.workshop_buffer = 4
	state.batches_launched = 1
	state.workshop_flights = [{"slot": 0, "count": 6, "serial": 1, "duration": 0.8, "remaining": 0.5}]
	var resumed := Run.new()
	_expect(resumed.restore_state(state) and resumed.refund("wheel"), "Load the old buffer and return the wheel")
	resumed.tick(0.4)
	_expect(resumed.workshop_flights.size() == 2 and resumed.workshop_flights[1].count == 3, "Ready stock launches in threes")
	resumed.tick(0.45)
	_expect(resumed.workshop_piles == [6, 3, 0, 0] and resumed.workshop_buffer == 2
		and is_equal_approx(resumed.workshop_fraction, 0.0625), "Legacy and new bundles land intact with no lost stock")


func _test_tree_costs() -> void:
	var run := Run.new()
	run.sap = 5000
	var initial := run.offers()
	for id in initial:
		_expect(initial[id].available == (id == "damage"), "Only damage is initially available")
	_expect(run.buy("damage") and run.sap == 5000, "The root is free even with a positive wallet")
	_expect(run.observations.has("first_purchase") and not run.observations.has("first_paid_purchase"),
		"Claiming the free root is recorded separately from spending sap")
	var first_costs := {"damage": 9, "rate": 14, "weak": 14, "recurve": 100, "longbow": 3200, "workshop": 17,
		"capacity": 7, "wheel": 21, "pickup": 67, "pace": 67, "spark": 18}
	var offers := run.offers()
	var open_children := []
	for id in offers:
		if id != "damage" and offers[id].available:
			open_children.append(id)
	_expect(open_children.size() == 4 and open_children.has("rate") and open_children.has("weak")
		and open_children.has("workshop") and open_children.has("refund"), "The root opens exactly four branches")
	for id in first_costs:
		_expect(offers[id].cost == first_costs[id], "Expected opening price: " + id)
	for i in range(9):
		_expect(run.buy("damage"), "Damage has ten purchasable ranks")
	_expect(run.observations.has("first_paid_purchase"), "The first paid upgrade records a separate playtest time")
	for i in range(10):
		_expect(run.buy("rate"), "Attack speed has ten purchasable ranks")
	_expect(not run.buy("damage") and not run.buy("rate") and run.damage_rank == 10 and run.rank_of("rate") == 10,
		"Buying a completed branch cannot charge an eleventh rank")
	var full_price := 0
	for node: Dictionary in Run.TREE.values():
		for price: int in node.costs:
			full_price += price
	var earned := 0
	for budget: int in Run.SAP_BUDGET:
		earned += budget
	_expect(earned == 711_427_502 and full_price == 772_454_805 and full_price > earned,
		"Twenty trees leave part of the Atlas unbought")
	_expect(Run.TREE.rate_step_01.costs == [67] and Run.TREE.rate_step_02.costs == [134],
		"Opening connectors retain their reference price")
	var extra_shots := 0
	for i in 8:
		var price: int = Run.TREE.rate_flat.costs[i]
		_expect(price == 409_600 + i * 4_096_000, "Extra release prices grow linearly")
		extra_shots += price
	_expect(extra_shots * 4 < full_price, "One node no longer consumes most of the Atlas budget")
	_expect(Run.TREE.damage_mult.costs[1] + Run.TREE.rate_flat.costs[0] < Run.SAP_BUDGET[10],
		"Tree 11 alone funds both the second damage multiplier and the first extra release")
	_expect(Run.TREE.damage.costs[9] == 1600 and Run.TREE.rain.costs == [6400], "Combat milestones have explicit prices")


func _test_refunds() -> void:
	var run := Run.new()
	run.sap = 25000
	for id in ["damage", "damage", "workshop", "capacity", "pickup", "leap", "rate", "recurve", "rate_step_01", "rate_step_02", "longbow"]:
		_expect(run.buy(id), "Purchases alone open " + id)
	_expect(not run.refund("damage") and run.buy("refund") and not run.refund("refund"), "Refunding needs the permanent license")
	var balance := run.sap
	_expect(run.refund("damage") and run.damage_rank == 1 and run.sap == balance + 9, "One right click restores exactly one paid level")
	_expect(run.refund("damage") and run.sap == balance + 9 and not run.refund("damage"), "A free root pays zero and cannot be sold twice")
	_expect(run.workshop and run.rank_of("leap") == 1 and not run.buy("rate"), "Owned descendants still work; missing parents gate new ranks")
	_expect(run.bow == "longbow" and run.refund("longbow") and run.bow == "recurve", "Selling the equipped bow selects the remaining purchased bow")
	run.arrows = run.capacity()
	run.workshop_stock = 3
	run.seed_drops = {"seed_0": 4}
	_expect(run.refund("capacity") and run.arrows == 40 and run.collect(true) == 0 and run.collect_seeds("seed_0") == 0,
		"Shrinking the quiver preserves surplus arrows without draining or duplicating the ground stock")
	run.tick(2.5)
	var held := run.workshop_fraction
	_expect(run.refund("workshop") and run.workshop_flights.size() == 1, "An already launched batch outlives the workshop")
	var reload := Run.new()
	_expect(reload.restore_state(run.save_state()) and reload.save_state() == run.save_state(), "Refund balances and loose ammo survive reload")
	reload.tick(20.0)
	_expect(reload.workshop_stock == 6 and reload.workshop_flights.is_empty() and is_equal_approx(reload.workshop_fraction, held),
		"A sold workshop stops crafting and its last batch still lands exactly once")
	var legacy := Run.new()
	legacy.ranks = {"damage": 2}
	var data := legacy.save_state()
	data.erase("paid_prices")
	data.erase("sap_budget_rule")
	data.erase("workshop_piles")
	_expect(reload.restore_state(data), "A five-target save can migrate its original damage purchase price")
	reload.sap = 6
	reload.buy("refund")
	reload.refund("damage")
	reload.refund("damage")
	_expect(reload.sap == 13, "Legacy damage ranks return their actual four and nine sap")
	reload.buy("damage")
	reload.refund("damage")
	_expect(reload.sap == 13, "Rebuying the free rank never creates extra sap")
	var migrated := legacy.save_state()
	migrated.erase("paid_prices")
	migrated.erase("sap_budget_rule")
	migrated.observations = {"buy_damage": 3.0, "buy_workshop": 40.0}
	_expect(reload.restore_state(migrated) and reload.paid_prices.damage[0] == 4,
		"A legacy root can be recognized after the previous build already migrated the workshop")
	migrated.observations.first_paid_purchase = 40.0
	_expect(reload.restore_state(migrated) and reload.paid_prices.damage == [0, 9],
		"A free root followed by a recorded first purchase keeps its zero refund")
	var previous := Run.new().save_state()
	previous.erase("sap_budget_rule")
	previous.ranks = {"damage": 1, "refund": 1, "rate_flat": 2, "rate_step_01": 1, "rain": 1}
	previous.paid_prices = {"rain": [555]}
	previous.sap = 409_600
	_expect(reload.restore_state(previous) and reload.refund("rate_flat") and reload.refund("rate_step_01")
		and reload.refund("rain") and reload.sap == 409_600 + 320 + 45 + 555,
		"Missing receipts use the previous tariff and explicit receipts take priority")
	_expect(reload.restore_state(reload.save_state()) and reload.offers().rate_flat.refund_cost == 260
		and reload.offers().rate_flat.cost == 4_505_600, "Historical refunds and new purchase prices survive a second load")
	var prior := Run.new().save_state()
	prior.ranks = {"refund": 1, "rate_flat": 4}
	prior.paid_prices = {"refund": [6], "rate_flat": [409_600, 819_200, 1_638_400, 3_276_800]}
	_expect(reload.restore_state(prior) and reload.refund("rate_flat") and reload.sap == 3_276_800
		and reload.offers().rate_flat.cost == 12_697_600, "A 0.15 receipt is refundable at its paid price after repricing")


func _test_volley_and_cadence() -> void:
	var run := Run.new()
	run.sap = 4_000_000
	for i in 9:
		run.buy("damage")
	_expect(run.damage() == 28 and run.volley_size() == 1, "The first nine damage levels each add 20% of the bow's original power")
	_expect(run.buy("refund") and not run.buy("pet"), "Petting opens after maxing damage")
	run.buy("damage")
	_expect(run.damage() == 30 and run.volley_size() == 3, "Damage ten fires three full-strength arrows")
	for id in ["damage_step_13", "damage_step_14", "damage_step_15", "damage_step_16", "pet"]:
		_expect(run.buy(id), "The refund branch reaches " + id)
	run.refund("damage")
	_expect(run.volley_size() == 1 and run.rank_of("pet") == 1, "Selling the capstone removes multishot and preserves the dog interaction")
	for i in 10:
		run.buy("rate")
		_expect(is_equal_approx(1.0 / run.shot_interval(), 1.0 + 0.12 * (i + 1)), "Basic rate levels add 12% of base cadence")
	for id in ["recurve", "rate_step_01", "rate_step_02", "longbow"]:
		_expect(run.buy(id), "The upper string reaches " + id)
	_expect(run.bow == "longbow" and is_equal_approx(1.0 / run.shot_interval(), 2 * 2.24) and run.damage() == 66,
		"The longbow reflects its base rate, both 2% string nodes and four extra points of arrow damage")
	_expect(run.buy("rate_flat") and is_equal_approx(1.0 / run.shot_interval(), 2 * 2.24 + 1),
		"The outer flat cadence upgrade adds exactly one release each second")
	for id in ["weak", "spark", "damage_step_01", "crit", "damage_step_02", "damage_step_03", "damage_step_04"]:
		_expect(run.buy(id), "The arrowhead reaches " + id)
	var before := run.damage()
	_expect(run.buy("damage_mult") and run.damage() == roundi(1.2 * (22 * 2.8 + 8)) and run.damage() > before,
		"The outer multiplier scales all existing power")
	for id in ["workshop", "wheel", "wheel_step_01"]:
		_expect(run.buy(id), "The fletching reaches " + id)
	_expect(is_equal_approx(run.production_rate(), 2.525), "A workshop connector improves physical arrow production")


func _test_precise_and_steady() -> void:
	var run := Run.new()
	run.sap = 1000
	for id in ["damage", "weak", "spark", "damage_step_01", "crit", "combo", "steady"]:
		_expect(run.buy(id), "Precision route purchases " + id)
	run.run_seed = 22
	run.stage = 2
	run.hp = run.max_hp()
	run.tick(2.0)
	_expect(run.damage(true) == 26, "Precision doubles a weak-point hit")
	run.manual_impact("target", run.damage(), run.damage(true), run.target_serial)
	_expect(is_equal_approx(run.combo, 1.5) and is_equal_approx(run.combo_grace, 3.5), "An aimed hit with the combo node earns twice the streak gain and longer grace")
	var saw_critical := false
	var saw_normal := false
	run.arrows = 82
	for i in 80:
		run.tick(1.0)
		run.begin_volley()
		var expected := 13.0
		expected *= 1.0 + 0.1 * (run.combo - 1.0)
		expected *= 1.2 if i >= 3 else 1.0
		expected *= 2.0 if run.volley_critical else 1.0
		saw_critical = saw_critical or run.volley_critical
		saw_normal = saw_normal or not run.volley_critical
		_expect(run.volley_damage() == roundi(expected), "Streak, critical and uninterrupted volley modifiers combine before rounding")
	_expect(saw_critical and saw_normal, "The seeded volley series contains both critical and regular shots")
	var restored := Run.new()
	restored.restore_state(run.save_state())
	run.tick(1.0)
	restored.tick(1.0)
	run.begin_volley()
	restored.begin_volley()
	_expect(restored.volley_damage() == run.volley_damage() and restored.steady_count == 4, "Resuming preserves the next critical roll and firing streak")
	restored.tick(2.0)
	restored.begin_volley()
	_expect(restored.steady_count == 1, "A long break resets the uninterrupted-shot bonus")


func _test_second_act() -> void:
	var original := Run.new()
	original.stage = 5
	original.hp = 0
	original.chosen_gift = "D09"
	original.ranks = {"damage": 2, "workshop": 1}
	var saved := original.save_state()
	for field in ["first_gift", "core_phase", "workshop_piles", "workshop_buffer", "workshop_flights", "batches_launched"]:
		saved.erase(field)
	var run := Run.new()
	_expect(run.restore_state(saved) and run.at_act_summary() and run.snapshot().can_continue_act,
		"A completed H2 save opens the first act result and can continue")
	_expect(run.next_knot() and run.stage == 6 and is_equal_approx(run.pickup_radius(), 3.5) and run.damage_rank == 2,
		"An older card and purchases remain active after continuing")
	while run.stage < 10:
		run.damage_part(run.hp, "body")
		_expect(run.next_knot(), "Targets six through nine advance in the same campaign")
	var total := run.hp
	for phase in 3:
		var active := "core_%d" % phase
		var inactive := "core_%d" % ((phase + 1) % 3)
		var current_hit := run.manual_impact(active, 10, 15, 0)
		var inactive_hit := run.manual_impact(inactive, 10, 15, 0)
		_expect(current_hit.weak_spot and current_hit.direct == 15 and not inactive_hit.weak_spot and inactive_hit.direct == 10,
			"Only the current hollow rewards a precise manual hit")
		var hp_before := run.hp
		var effective := run.damage_part(total, "body")
		_expect(effective == hp_before - run.hp and run.core_phase == mini(phase + 1, 2),
			"Ordinary damage can clear a phase and cannot skip the next cavity")
		var check := Run.new()
		_expect(check.restore_state(run.save_state()) and check.hp == run.hp and check.core_phase == run.core_phase,
			"Reopening during the second boss restores the correct hollow")
	_expect(run.hp == 0 and not run.next_knot(), "N10 waits for the second card before continuing")
	run.prepare_gifts()
	_expect(run.gift_offer.size() == 3 and not run.gift_offer.has("D09"), "The second offer excludes the previous reward")
	var second: String = run.gift_offer[0]
	_expect(run.choose_gift(second) and run.has_gift("D09") and run.has_gift(second) and run.at_act_summary(),
		"The second choice preserves both rewards and reaches the second act result")


func _test_dark_timber_acts() -> void:
	var old := Run.new()
	old.stage = 10
	old.hp = 0
	old.first_gift = "D04"
	old.chosen_gift = "D08"
	old.tenth_entry = {"sap": 1200, "ranks": {}, "paid_prices": {}, "bow": "branch", "gift": "D04"}
	var checkpoint := old.save_state()
	checkpoint.erase("later_gifts")
	checkpoint.erase("gift_trial")
	checkpoint.erase("fork_trial")
	var run := Run.new()
	_expect(run.restore_state(checkpoint) and run.at_act_summary() and run.next_knot(),
		"An existing ten-target ending continues directly to target 11")
	_expect(run.has_gift("D04") and run.capacity() == 48 and run.tenth_entry == old.tenth_entry,
		"Both old cards stay active alongside the historical entry loadout")
	for target in range(11, 16):
		run.damage_part(run.hp, "body")
		if target < 15:
			_expect(run.next_knot(), "Dark timber advances through its proper health budget")
	_expect(not run.next_knot(), "Target 15 waits for a reward")
	run.prepare_gifts()
	var offered := run.gift_offer.duplicate()
	checkpoint = run.save_state()
	for card: String in Run.THIRD_GIFTS:
		var branch := Run.new()
		_expect(branch.restore_state(checkpoint) and branch.gift_offer == offered and branch.gift_offer.has(card),
			"Each third-act card is available in the saved draw and menu order")
		_expect(branch.choose_gift(card) and not branch.choose_gift(card) and branch.next_knot(), "Choose the third card once")
		var loaded := Run.new()
		_expect(loaded.restore_state(branch.save_state()) and loaded.stage == 16 and loaded.has_gift("D04")
			and loaded.has_gift("D08") and loaded.has_gift(card), "Three accumulated cards persist in act four")
		_expect(is_equal_approx(loaded.speed_multiplier(), 1.15 if card == "D10" else 1.0), "Light step affects movement")
		var plain := loaded._arrow_power(false)
		_expect(is_equal_approx(loaded._arrow_power(true) / plain, 2.0 if card == "D05" else 1.5),
			"Owl eye raises weak-spot damage")
		for stage in range(16, 21):
			var before := loaded.knot_stock
			loaded.damage_part(loaded.hp, "body")
			_expect(loaded.knot_stock - before == (16 if card == "D12" else 8), "Double harvest changes actual drops")
			if stage == 20:
				break
			_expect(loaded.next_knot(), "Act four advances normally")
		loaded.prepare_gifts()
		_expect(loaded.at_act_summary() and loaded.gift_offer.is_empty() and not loaded.next_knot()
			and not loaded.snapshot().can_continue_act, "Breaking target 20 is the final result")
		var final_save := loaded.save_state()
		_expect(branch.restore_state(final_save) and branch.at_act_summary() and branch.has_gift(card),
			"The twenty-target summary reopens with the chosen cards")


func _test_required_core() -> void:
	var run := Run.new()
	run.stage = 10
	run.hp = run.max_hp()
	run.arrows = 0
	for phase in 3:
		var current_layer := run.vulnerability("body")
		var hit := run.manual_impact("body", run.max_hp(), run.max_hp(), 0)
		_expect(hit.direct == current_layer - 1 and run.core_phase == phase and run.core_needs_hit(),
			"A body shot alone must leave one point in each layer")
		var before := run.save_state()
		_expect(not run.manual_impact("body", 100, 200, 0).hit and run.save_state() == before,
			"Camping on the trunk cannot farm rewards or pass the required target")
		_expect(not run.manual_impact("root_%d" % phase, 100, 200, 0).hit,
			"Shooting at the foot of the trunk cannot bypass aiming")
		var resumed := Run.new()
		_expect(resumed.restore_state(before) and resumed.core_needs_hit(), "A blocked layer survives reopening")
		if phase == 1:
			var finish := run.manual_impact("core_1", 100, 200, 0)
			_expect(finish.direct == 1, "The matching hollow unlocks the next layer")
		else:
			_expect(run.strike_part(20, "root_%d" % ((phase + 1) % 3)) == 0,
				"Only the root linked to the exposed hollow opens this layer")
			_expect(run.strike_part(20, "root_%d" % phase) == 1 and run.arrows == 0,
				"An archer with no arrows can advance by striking the matching root")
	_expect(run.hp == 0, "Three aimed contacts complete the second boss")
