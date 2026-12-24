extends SceneTree

const Game := preload("res://scripts/game.gd")
var failed := false


func _initialize() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		printerr("Use an isolated profile for the final rain test.")
		quit(1)
		return
	test.call_deferred()


func check(condition: bool, message: String) -> void:
	if not condition:
		printerr("FAIL: ", message)
		failed = true


func test() -> void:
	change_scene_to_file("res://main.tscn")
	await scene_changed
	var game := current_scene as Game
	game._start_campaign()
	game.set_physics_process(false)
	game.run.stage = 8
	game.run.hp = game.run.max_hp()
	game._redraw_world()
	for i in 3:
		await physics_frame
	game._shoot()
	check(game.in_flight.size() == 1, "The eighth target has ordinary shots")
	game._tick_flights(1.0)
	game.run.hp = 0
	game._next_knot()
	check(game.run.stage == 9 and game.run.rank_of("rain") == 0, "Reaching target nine keeps rain locked in a new run")
	game.run.sap = 20000
	for id in ["damage", "rate", "recurve", "rate_step_01", "rate_step_02", "longbow"]:
		check(game.run.buy(id), "Unlocking rain's parent via " + id)
	game.run.sap = 6399
	game._set_view("shop")
	game._change_upgrade("rain", false)
	check(game.run.rank_of("rain") == 0, "Rain must be paid for even with the bow equipped")
	game.run.sap = 6400
	game._change_upgrade("rain", false)
	check(game.run.rank_of("rain") == 1 and game.run.sap == 0 and game.hud.notice_es.contains("Lluvia") and game.hud.notice_en.contains("rain"),
			"Buying arrow rain spends its advertised price and announces the unlock")
	game._resume_play()
	game.run.equip("branch")
	game.run.arrows = 1
	game.run.ranks["spark"] = 1
	for i in 3:
		await physics_frame
	game._shoot()
	check(game.in_flight.size() == 4 and game.run.arrows == 0, "One remaining arrow calls three free arrows")
	check(game.hud.ammo_text.get_parent().get_child_count() == 1 and not game.hud.combo_panel.visible,
			"The ammunition corner contains just the count and combo is hidden until purchased")
	var direct: Dictionary = game.in_flight[0]
	check(direct.id == "body", "The original shot was aimed at the tree")
	var damage: int = direct.damage
	var initial_hp := game.run.hp
	var initial_hits := game.run.hits
	game._tick_flights(direct.duration + 0.028)
	check(game.run.hp == initial_hp - damage and game.in_flight.size() == 3, "The original arrow hits before the rain")
	check(game.archer._rain.multimesh.visible_instance_count == 1, "Only the first falling arrow has appeared")
	check(game._save_campaign(), "A partly resolved volley can be saved")
	game._resume_campaign()
	check(game.view == "pause" and game.in_flight.size() == 3 and game.archer._rain.multimesh.visible_instance_count == 1,
			"Restore reproduces the same falling and pending arrows")
	game._resume_play()
	var bow_credit: int = game.run.damage_by_source.bow
	game._tick_flights(1.0)
	check(game.run.hp == initial_hp - 4 * damage and game.run.damage_by_source.bow == bow_credit + 3 * damage,
			"Rain applies each snapshotted arrow's damage once and credits the bow")
	check(game.run.hits == initial_hits + 1 and game.run.spark_hits == 1 and game.run.arrows == 0,
			"Extra projectiles do not count as precision hits or ignite extra sparks")

	game._set_view("shop")
	game.run.sap = 5000
	check(game.run.buy("weak"), "Precision opens the combo purchase")
	var before_power := game.run.sap
	game._change_upgrade("combo", false)
	check(game.run.sap == before_power - 100 and game.hud.shop_notice.text.contains("Combo"), "The shop announces the purchased combo")
	for i in 8:
		game.run.buy("damage")
	check(game.run.volley_size() == 1, "Nine damage ranks still release single arrows")
	before_power = game.run.sap
	game._change_upgrade("damage", false)
	check(game.run.sap == before_power - 1600 and game.hud.notice_es.contains("Disparo triple") and game.hud.notice_en.contains("Triple shot"),
			"The tenth damage rank unlocks and names triple shot in both languages")
	game._resume_play()
	check(game.hud.combo_panel.is_visible_in_tree() and game.hud.combo_hint.text == "Listo", "Combo is visible and ready before the first bought streak")
	game.run.manual_impact("body", 5, 10, 0)
	game._sync()
	check(game.hud.combo_text.text == "Daño +2,5 %" and game.hud.combo_hint.text == "Baja en 3,5 s",
			"A landed arrow shows the bonus and the countdown before it fades")
	game.run.arrows = 2
	var pose := game.archer.save_pose()
	pose.yaw += PI
	game.archer.restore_pose(pose)
	game._shoot()
	initial_hp = game.run.hp
	check(game.hud.ammo_text.text == "1 / %d" % game.run.capacity(),
			"The compact counter reflects the single arrow spent on a triple")
	check(game.in_flight.size() == 12 and game.run.arrows == 1, "Two arrows allow a full triple and leave one in reserve")
	game._tick_flights(1.5)
	check(game.run.hp == initial_hp, "A volley aimed away from the target misses with every copy")
	pose.yaw -= PI
	game.archer.restore_pose(pose)
	check_volley_totals(game)
	check_legacy_flights(game)

	game.run.stage = 10
	game.run.hp = game.run.max_hp()
	game._redraw_world()
	var hits: Array[Dictionary] = [{"id":"core_0", "damage":game.run.hp, "end":game.clearing.target_center("core_0")}]
	game._land_arrow_rain(hits)
	game._land_arrow_rain(hits)
	check(game.run.core_phase == 0 and game.run.core_needs_hit() and not game.run.core_hit, "Rain cannot unlock a boss hollow")
	game.run.manual_impact("core_0", 10, 15, 0)
	check(game.run.core_phase == 1, "A player arrow at the active hollow still advances the boss")
	var legacy := game.run.save_state()
	legacy.erase("purchased_rain_rule")
	legacy.erase("sap_budget_rule")
	legacy.ranks.erase("rain")
	legacy.ranks.combo = 1
	legacy.ranks.refund = 1
	legacy.paid_prices.clear()
	var migrated := Game.Run.new()
	check(migrated.restore_state(legacy), "A pre-purchase-rule run can resume")
	var old_offers := migrated.offers()
	check(migrated.rank_of("rain") == 1 and old_offers.rain.refund_cost == 0 and old_offers.combo.refund_cost == 19 and old_offers.damage.refund_cost == 154,
			"Legacy auto-rain and the original combo and triple-shot prices survive migration")
	check(migrated.refund("rain") and migrated.restore_state(migrated.save_state()) and migrated.rank_of("rain") == 0,
			"An already migrated game can sell rain without regaining it on every load")
	check_release_cost(game)
	for voice: AudioStreamPlayer in game.find_children("*", "AudioStreamPlayer", true, false):
		voice.stop()
	unload_current_scene()
	for i in 4:
		await process_frame
		OS.delay_msec(30)
	if not failed:
		print("PASS: final arrow rain, ammunition, saved flights, bow damage, aim and boss phases.")
	quit(1 if failed else 0)


func check_volley_totals(game: Game) -> void:
	var numbers := game.hud.impact_numbers
	numbers.stamps.clear()
	game.hud.options.group_damage = false
	game.run.arrows = 1
	var hp_before := game.run.hp
	var paid_before := game.run.arrows_spent
	var prior_shots := game.run.shots
	var prior_rain := game.run.secondary_shots
	var prior_volleys := game.run.volleys
	game._shoot()
	check(game.run.arrows == 0 and game.in_flight.size() == 12, "One arrow launches all twelve projectiles")
	# Stagger the direct arrivals and put their anchors farther apart than the
	# optional nearby-hit grouping radius. Save after only the first has landed.
	var direct := game.in_flight.filter(func(f): return f.has("volley"))
	check(direct.size() == 3, "All three direct flights carry the release identity")
	if direct.size() != 3:
		return
	var point: Vector3 = direct[0].end
	var amount: int = direct[0].damage
	var streak_before := game.run.combo
	check(amount > game.run.damage() and game.in_flight[1].damage == game.run.damage(),
		"The streak strengthens the next manual release but leaves its rain unchanged")
	for i in 3:
		direct[i].remaining = 0.01 + i * 0.03
		direct[i].end = point + Vector3.RIGHT * i
	game._tick_flights(0.02)
	check(numbers.stamps.size() == 1 and numbers.stamps[0].amount == amount, "First arrow starts the running total")
	check(game._save_campaign(), "A partially landed triple can be saved")
	numbers.stamps.clear()
	for load_index in 2:
		game._resume_campaign()
		check(game.run.hp == hp_before - amount and game.in_flight.size() == 11 and game.run.arrows == 0,
			"Reloading neither charges again nor duplicates the first impact")
		check(game.run.shots == prior_shots + 3 and game.run.secondary_shots == prior_rain + 9
			and game.run.volleys == prior_volleys + 1 and game.run.arrows_spent == paid_before + 1,
			"The checkpoint distinguishes one release and one payment from three directs and nine secondary shots")
	game._resume_play()
	game._tick_flights(0.06)
	check(game.run.combo == streak_before + 0.25, "A triple counts once even when restored between hits")
	check(numbers.stamps.size() == 1 and numbers.stamps[0].amount == 3 * amount and numbers.stamps[0].point == point,
		"Separated hits share one total at the first hit, including damage from before reload")
	game.hud.options.group_damage = true
	game.run.arrows = 1
	game._shoot()
	game._tick_flights(1.0)
	var volleys := numbers.stamps.filter(func(stamp): return stamp.volley_id != 0)
	check(game.run.combo == streak_before + 0.5, "Another triple adds one gain and falling arrows add none")
	check(volleys.size() == 2 and volleys[0].amount == 3 * amount,
		"Nearby releases stay distinct even with optional grouping enabled")
	check(numbers.stamps.any(func(stamp): return stamp.source in ["rain", "rain_critical"] and stamp.volley_id == 0),
		"Falling arrows keep a separate damage label")


func check_legacy_flights(game: Game) -> void:
	# Record a real two-arrow volley with the old tariff, without the new fields.
	game.run.legacy_volley_cost = true
	game.run.arrows = 2
	var hp_before := game.run.hp
	game._shoot()
	var data := game._campaign_data()
	for key in ["volleys", "arrows_spent", "secondary_shots", "pickups", "supply_history_complete", "sentinel_stats"]:
		data.run.erase(key)
	check(data.in_flight.size() == 8 and data.run.last_volley_size == 2, "Old partial volley fixture")
	check(game._store_checkpoint(data), "Old flights saved without new counters")
	for load_index in 2:
		game._resume_campaign()
		check(game.run.arrows == 0 and game.in_flight.size() == 8 and game.run.hp == hp_before
			and not game.run.supply_history_complete, "An old save restores only the flights already paid for")
	game._resume_play()
	game._tick_flights(2.0)
	var damage := 0
	for flight in data.in_flight:
		damage += int(flight.damage)
	check(game.run.hp == hp_before - damage and game.run.volleys == 0 and game.run.arrows_spent == 0,
		"All eight old flights land once without new charges")
	check(game._save_campaign(), "The migrated campaign can be saved")
	game._resume_campaign()
	game._resume_play()
	game._tick_flights(2.0)
	check(game.run.hp == hp_before - damage and game.in_flight.is_empty(), "Settled legacy flights stay settled")


func check_release_cost(game: Game) -> void:
	game.run.ranks.crit = 1
	game.run.ranks.refund = 1
	for rank in [10, 9]:
		if rank == 9:
			check(game.run.refund("damage"), "Selling rank ten removes triple shot")
		for stock in 4:
			game.run.arrows = stock
			var before := game.run.save_state()
			game._shoot()
			var expected := 0 if stock == 0 else (3 if rank == 10 else 1)
			check(game.run.arrows == maxi(0, stock - 1) and game.run.shots - before.shots == expected
				and game.in_flight.size() == 4 * expected, "Direct count and cost for rank %d, stock %d" % [rank, stock])
			if stock == 0:
				check(game.run.save_state() == before and game.shot_wait == 0.5, "Dry fire changes neither streak nor random draw")
			else:
				check(game.run.draw_counter == before.draw_counter + 1, "Each release rolls for a critical once")
			game._tick_flights(2.0)
	game.run.arrows = 0
	game.run.workshop_stock = 5
	game.run.knot_stock = 3
	game.run.seed_drops = {"seed_0": 4}
	game.run.collect(true)
	game.run.collect(false)
	game.run.collect_seeds("seed_0")
	var restored := Game.Run.new()
	check(restored.restore_state(game.run.save_state()) and restored.pickups == {"workshop": 5, "knot": 3, "seeds": 4}
		and not restored.supply_history_complete, "Pickup counters retain their source and span across saves")
