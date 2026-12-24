extends SceneTree
## Optional balance experiment. Use an isolated profile and --fixed-fps 60.
## Reproduction and interpretation in docs/ritmo-demo.md.

const Game := preload("res://scripts/game.gd")
const Pilot := preload("res://practice/route_pilot.gd")
const TestAudio := preload("res://tests/stop_test_audio.gd")


# Each pair keeps its route, seed, combat and movement. Starting at tree 11,
# a mid-tree visit can replace a release.
class TimingPilot extends Pilot:
	var buy_now := false
	var use_combo := false
	var rate_first := false

	func _build_plan(route: String) -> void:
		super(route)
		if use_combo:
			plan.insert(plan.find("longbow"), "combo")
		if rate_first:
			plan.remove_at(plan.rfind("damage_mult"))
			plan.append("damage_mult")

	func _shoot() -> void:
		if buy_now and failure.is_empty() and run.stage >= 11 and _can_buy_next():
			_visit_shop(run.stage)
			return
		super()


# Keep the starting stock honest. Earn the first eight trees, buy every
# upgrade at its real price and walk to the first pile before opening fire.
class ReservePilot extends Pilot:
	var use_combo := false

	func _build_plan(route: String) -> void:
		super(route)
		plan.erase("wheel")
		plan.insert(2, "wheel")
		# With offensive cards held until tree 15, earn four shots/s at
		# tree 9 by buying five 12% rate levels for the 2.5/s recurve.
		for i in 4:
			plan.remove_at(plan.rfind("rate"))
			plan.insert(plan.find("recurve") + 1, "rate")
		if use_combo:
			plan.insert(plan.find("crit"), "combo")

	func prepare() -> bool:
		if not simulate("dano_con_apoyo", 8) or not run.next_knot():
			return false
		row = _start_row("dano_con_apoyo")
		_visit_shop(9)
		_walk(Clearing.WORKSHOP_LANDINGS[0])
		return failure.is_empty() and run.rank_of("combo") == int(use_combo)


func _initialize() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		printerr("FAIL: use a temporary ARCHER_QA_DIR and APPDATA under it.")
		quit(1)
		return
	_run.call_deferred()


func _run() -> void:
	if "--prepare-nine" in OS.get_cmdline_user_args():
		if Game.SaveData.has_campaign("user://"):
			printerr("FAIL: choose a fresh directory for the playable checkpoint.")
			quit(1)
			return
		var game := _start_nine(true)
		if not game or not game.has_save:
			printerr("FAIL: could not save the playable checkpoint.")
			quit(1)
			return
		print("PASS: ready to continue from tree 9 in ", OS.get_user_data_dir())
		game.queue_free()
		quit(0)
		return
	for policy: String in ["base", "immediate", "rate_first", "combo", "atlas", "atlas_now"]:
		var pilot := TimingPilot.new()
		pilot.buy_now = policy not in ["base", "atlas"]
		pilot.rate_first = policy == "rate_first"
		pilot.use_combo = policy == "combo"
		if not pilot.simulate("atlas" if policy.begins_with("atlas") else "dano_con_apoyo") or not pilot.failure.is_empty():
			printerr("FAIL: ", pilot.failure)
			quit(1)
			return
		print(policy, " total_s=", snappedf(pilot.total_time, 0.01), " sap_end=", pilot.run.sap,
			" levels=", pilot.next_buy)
		for row: Dictionary in pilot.rows:
			if row.tree >= 10:
				print("  N%d %.2fs empty=%.2fs saving=%.2fs spent=%d earned=%d buys=%s" % [
					row.tree, row.total_s, row.empty_s, row.saving_s, row.spent, row.earned, row.buys])
	var baseline := await _whole_tree(false)
	var boosted := await _whole_tree(true)
	if baseline <= 0 or boosted <= 0 or boosted >= baseline:
		printerr("FAIL: expected two uninterrupted trees and a faster finish with the streak.")
		quit(1)
		return
	print("PASS: purchase routes and full-tree triples with real collisions and pickups.")
	quit(0)


func _start_nine(use_combo: bool) -> Game:
	var pilot := ReservePilot.new()
	pilot.use_combo = use_combo
	if not pilot.prepare():
		printerr("FAIL: could not earn the setup. ", pilot.failure)
		return null
	var game := Game.new()
	root.add_child(game)
	var run := Game.Run.new()
	if not run.restore_state(pilot.run.save_state()) or run.hp != run.max_hp():
		game.queue_free()
		return null
	game.run = run
	var aim := pilot.pos.direction_to(Game.Clearing.TARGET_POSITION)
	game.archer.restore_pose({"x": pilot.pos.x, "z": pilot.pos.z, "yaw": atan2(-aim.x, -aim.z)})
	game._redraw_world()
	game._start_campaign()
	return game


func _whole_tree(use_combo: bool) -> int:
	var game := _start_nine(use_combo)
	if not game:
		return 0
	var run := game.run
	await physics_frame
	var first := run.shots
	var stock := int(run.workshop_piles[0])
	var collected := run.collected
	var start := run.elapsed
	var volleys := 0
	var last := -1
	var max_gap := 0
	var uninterrupted := true
	Input.action_press("shoot")
	for frame in 60 * 45:
		var before := run.shots
		await physics_frame
		if run.shots > before:
			volleys += 1
			if last >= 0:
				max_gap = maxi(max_gap, frame - last)
			last = frame
			uninterrupted = uninterrupted and run.shots - before == 3
		uninterrupted = uninterrupted and run.arrows > 0
		if run.hp == 0:
			break
	Input.action_release("shoot")
	print("N9 combo=%s stock=%d volleys=%d arrows=%d collected=%d max_gap_frames=%d elapsed=%.3fs peak=%.2f" % [
		use_combo, stock, volleys, run.shots - first, run.collected - collected, max_gap, run.elapsed - start, run.max_combo])
	var expected_gap := ceili(Engine.physics_ticks_per_second * run.shot_interval() - 0.000001)
	var passed := run.hp == 0 and uninterrupted and max_gap == expected_gap and max_gap == 15 and run.collected > collected
	await TestAudio.drain(game)
	game.queue_free()
	await process_frame
	return volleys if passed else 0
