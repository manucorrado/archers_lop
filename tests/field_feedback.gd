extends SceneTree

const Game := preload("res://scripts/game.gd")
const Run := preload("res://scripts/run.gd")
const Preferences := preload("res://scripts/play_preferences.gd")
const AmountFormat := preload("res://scripts/amount_format.gd")
var failures := 0

func _initialize() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		quit(1)
		return
	exercise.call_deferred()

func check(condition: bool, message: String) -> void:
	if not condition:
		failures += 1
		printerr("FAIL: ", message)

func exercise() -> void:
	for pair: Array in [[0,"0"], [850,"850"], [12500,"12,500"], [99999,"99,999"],
			[100000,"100K"], [9999999,"9999K"], [10000000,"10M"],
			[9999999999,"9999M"], [10000000000,"10B"], [83825374000,"83B"],
			[9223372036854775807,"9223Qa"], ["1" + "0".repeat(64),"10Vg"],
			["9".repeat(67),"9999Vg"], ["1" + "0".repeat(67),"1e67"]]:
		check(AmountFormat.short(pair[0], "en") == pair[1], "Truncated damage display " + str(pair[0]))
	check(AmountFormat.short(99999, "es") == "99.999", "Use local grouping for full amounts")
	for group in range(2, AmountFormat.SUFFIXES.size()):
		var boundary := "1" + "0".repeat(group * 3 + 1)
		check(AmountFormat.short(boundary) == "10" + AmountFormat.SUFFIXES[group], "First two-digit amount per suffix")
	var run := Run.new()
	for i in 3:
		check(run.take_pickup_notice(), "First pickups are announced")
	var restored := Run.new()
	check(restored.restore_state(run.save_state()), "Reload pickup counter")
	check(restored.take_pickup_notice() and restored.take_pickup_notice() and not restored.take_pickup_notice(),
			"Only two pickup notices remain after save")
	var former := [343971,682439,1241118,2224036,5675221,5405481,10656062,19868582,35171092,83825374]
	for i in former.size():
		run.stage = 11 + i
		var factor := 1000 if run.stage == 20 else 100
		var old := run.save_state()
		old.hp = int(former[i]) / 2
		old.erase("target_max_hp")
		old.erase("sap_budget_rule")
		old.erase("sap_rate_from_ten")
		check(restored.restore_state(old) and restored.hp == roundi(float(old.hp) * restored.max_hp() / former[i]),
				"Keep the damaged fraction of an old target %d" % run.stage)
		old.target_max_hp = former[i] * factor
		old.sap_budget_rule = true
		old.hp = old.target_max_hp / 2
		old.sap = 987
		check(restored.restore_state(old) and restored.hp == roundi(restored.max_hp() / 2.0) and restored.sap > 987,
				"0.15 keeps half health and recovers missing sap on target %d" % run.stage)
		var remaining := restored.hp
		check(restored.restore_state(restored.save_state()) and restored.hp == remaining, "Scale only once")
		old.hp = 1
		check(restored.restore_state(old) and restored.hp == 1 and restored.pending_prestige_medals() == 3,
				"Migration preserves the live tree and the first award earned at tree 10")
		old.hp = 0
		check(restored.restore_state(old) and restored.hp == 0, "Completed trees stay broken")
	var boundary := run.save_state()
	boundary.erase("sap_rate_from_ten")
	boundary.target_max_hp = 83_825_374_000
	boundary.hp = boundary.target_max_hp - 9475
	boundary.sap = 2
	check(restored.restore_state(boundary), "Resume just after the second sap payout on the former final tree")
	restored.damage_part(restored.hp, "body")
	check(restored.sap == 379_504_969 + (711_427_502 - 379_504_969) - (57_890_883 - 19_660_800),
			"Migration pays prior shortfalls and exactly one full final tree despite health rounding")
	var legacy := run.save_state()
	legacy.hp = 0
	legacy.erase("target_max_hp")
	legacy.erase("sap_budget_rule")
	legacy.ranks = {"longbow": 1, "recurve": 1, "refund": 1}
	legacy.paid_prices = {}
	check(restored.restore_state(legacy) and restored.hp == 0 and restored.refund("longbow") and restored.refund("recurve")
			and restored.sap == legacy.sap + 1670 + 37, "Completed runs and historical bow refunds survive")
	run.stage = 20
	run.hp = run.max_hp()
	var balance := run.sap
	check(run.damage_part(83825374000, "body") == 2_349_885 and run.hp == 0 and run.sap == balance + 379_504_969,
			"Final tree pays its fixed budget even on a 64-bit overkill")
	var game := Game.new()
	root.add_child(game)
	await process_frame
	game._start_campaign()
	var marker := game.trail_marker
	game.run.hits = 1
	game.run.elapsed = 89.0
	game._sync()
	check(marker.show_dog_guide and game.hud.guide_text.text.contains("huella"), "Early dog bearing")
	game.run.elapsed = 90.0
	game._sync()
	check(not marker.show_dog_guide and game.hud.guide_text.text.contains("pino"),
			"After the bearing expires the hint points to a permanent landmark")
	game.run.elapsed = 1.0
	game._set_view("shop")
	check(game.hud.shop_notice.text.contains("gratis"), "First visit identifies the free center node")
	game._change_upgrade("damage", false)
	check(not game.hud.shop_notice.text.contains("gratis"), "Buying replaces the first hint")
	game._set_view("play")
	check(not marker.show_dog_guide, "Finding the first purchase ends the bearing early")
	var point := game.clearing.target_center("body")
	var numbers := game.hud.impact_numbers
	check(not numbers.PREFIX.has("weak"), "Weak hits display the damage without a caption")
	game.hud.show_damage(12, point)
	game.hud.show_damage(8, point + Vector3.RIGHT * 0.1)
	game.hud.show_damage(7, point + Vector3.LEFT * 2)
	check(numbers.stamps.size() == 2 and numbers.stamps[0].amount == 20 and numbers.stamps[1].point == point + Vector3.LEFT * 2,
			"Group only nearby world-space impacts")
	var camera := game.archer.camera
	var before := camera.unproject_position(point)
	game.archer.rotate_y(0.2)
	check(before.distance_to(camera.unproject_position(point)) > 5.0 and numbers.stamps[0].point == point + Vector3.RIGHT * 0.1,
			"Turning moves the projected label, leaving its anchor on the tree")
	game.hud.options.damage_opacity = 0.0
	game.hud.show_damage(20, point, "sentinel")
	check(numbers.stamps.size() == 2, "Hidden damage numbers stay hidden")
	check_atlas_preferences(game)
	await check_empty_quiver(game)
	await preload("res://tests/stop_test_audio.gd").drain(game)
	if failures == 0:
		print("PASS: world impacts, first purchase, empty quiver recovery, five pickups, historical bow prices, 64-bit late health and persisted atlas finish.")
	quit(1 if failures else 0)

func check_empty_quiver(game: Game) -> void:
	game._set_view("play")
	game.set_physics_process(false)
	game.run.arrows = 0
	game.hud.preferences.bindings.strike = KEY_G
	game._sync()
	check(game.hud.guide_text.text.begins_with("G ") and game.hud.guide_text.text.contains("4 flechas"),
			"The first empty quiver shows the bound action and what it drops")
	game.run.fired_after_collect = true
	game.archer.restore_pose({"x": -0.3, "z": -1.7})
	await physics_frame
	game._shoot()
	game._sync()
	check(game.hud.toast_remaining == 0 and not game.hud.guide_panel.visible and game.hud.ammo_text.text.begins_with("0 /"),
			"After recovery has been learned, empty shots use the quiver counter and sound")
	game._strike()
	check(game.run.knot_stock == 4 and game.run.arrows == 0, "A nearby hit drops four arrows on the ground")
	game.archer.restore_pose({"x": 0.9, "z": -2.85})
	check(game._collect_nearby() and game.run.arrows == 4, "Walking over the bundle restores ammunition")
	var hp := game.run.hp
	game._shoot()
	game._tick_flights(1.0)
	check(game.run.arrows == 3 and game.run.hp < hp, "A recovered arrow can hit the tree")
	game.hud._process(3.0) # Finish the pickup feedback before the next shot.
	game.hud.options.first_steps = false
	game.run.arrows = 0
	game._shoot()
	check(game.hud.toast_remaining == 0, "Empty shots do not repeat tutorial copy with hints off")

func check_atlas_preferences(game: Game) -> void:
	var hud := game.hud
	check(hud.options.atlas_style == "walnut", "A fresh profile starts with the walnut atlas")
	game._set_view("pause")
	hud.notify("Partida guardada", "Game saved")
	check(hud.overlay_notice.visible and hud.toast_remaining == 0, "Pause notices are not queued again for gameplay")
	hud._open_submenu("settings")
	var picker := hud.overlay.find_child("AtlasStyle", true, false) as OptionButton
	if not picker or picker.item_count != 2:
		check(false, "Readability settings offer both atlas finishes")
		return
	picker.select(1)
	picker.item_selected.emit(1)
	var saved := Preferences.new()
	saved.load_settings()
	check(saved.options.atlas_style == "linen", "The UI saves the linen finish to the profile")
	game._set_view("shop")
	check(hud.upgrade_map.atlas_style == "linen" and hud.upgrade_detail.atlas_style == "linen"
			and game.run.rank_of("damage") == 1, "Reopening uses the saved finish and keeps purchases")
	var config := ConfigFile.new()
	check(config.load(Preferences.FILE) == OK, "Load the saved interface settings")
	config.set_value("comfort", "atlas_style", "unknown")
	check(config.save(Preferences.FILE) == OK, "Write an unrecognized atlas material")
	saved.load_settings()
	check(saved.options.atlas_style == "walnut", "Unknown material falls back to walnut")
