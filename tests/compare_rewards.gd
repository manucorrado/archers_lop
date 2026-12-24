extends SceneTree
## Optional P1 measurements. Isolated profile, --fixed-fps 60.
const Game := preload("res://scripts/game.gd")
const Pilot := preload("res://practice/route_pilot.gd")
const Wave := Game.Run.ForkWave
const AIM_FRAMES := 24

class Setup extends Pilot:
	func prepare() -> bool:
		if not simulate("atlas", 14) or not run.next_knot():
			return false
		row = _start_row("atlas")
		_visit_shop(15)
		var slot := run.workshop_piles.find(run.workshop_piles.max())
		_walk(Clearing.WORKSHOP_LANDINGS[slot])
		var start := run.elapsed
		while run.workshop_piles[slot] < 650 and run.elapsed < start + 600.0:
			_advance(0.25)
		print("N15 preparación adicional %.2f s, puesto %d, reserva %d, carcaj %d" % [
			run.elapsed - start, slot, run.workshop_piles[slot], run.arrows])
		return failure.is_empty() and run.workshop_piles[slot] >= 650


func _initialize() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		printerr("FAIL: use an isolated QA profile")
		quit(1)
		return
	_run.call_deferred()


func _run() -> void:
	for route in ["dano_con_apoyo", "taller"]:
		for choice in [[0, "D04"], [64, "D10"], [64, "D03"], [64, "D12"], [80, "D12"]]:
			var pilot := Pilot.new()
			pilot.run.gift_trial = choice[0]
			pilot.gift_order = [choice[1], "D09"] + Pilot.GIFT_ORDER
			if not pilot.simulate(route, 11) or pilot.run.first_gift != choice[1] or pilot.run.later_gifts != ["D09"]:
				printerr("FAIL: ", route, " ", choice, " ", pilot.failure)
				quit(1)
				return
			var to_ten := 0.0
			var empty := 0.0
			var dry := 0
			for row in pilot.rows:
				if row.tree <= 10:
					to_ten += row.total_s
				if row.tree >= 5:
					dry += int(row.empty_count)
					empty += row.empty_s
			# Six eligible breaks (6 to 11), including pickups during the last fall.
			var dropped := 40 + (6 * int(choice[0]) if choice[1] == "D12" else 48)
			if dropped != pilot.run.pickups.knot + pilot.run.knot_stock:
				printerr("FAIL: inconsistent ground stock")
				quit(1)
				return
			print("%s %s/%d hasta10=%.2f hasta11=%.2f vaciados=%d vacío=%.2f tronco=%d/%d taller=%d sobrante=%d" % [
				route, choice[1], choice[0], to_ten, pilot.total_time, dry, empty,
				pilot.run.pickups.knot, dropped, pilot.run.pickups.workshop, pilot.run.knot_stock])
	var setup := Setup.new()
	if not setup.prepare():
		printerr("FAIL: ", setup.failure)
		quit(1)
		return
	for test in [[0, false], [0, true], [1, true], [2, true]]:
		if not await _fork(setup, test[0], test[1]):
			printerr("FAIL: encounter did not finish as expected")
			quit(1)
			return
	print("PASS: optional rewards and complete N15 encounters with real collisions.")
	quit(0)


func _fork(setup: Setup, trial: int, divert: bool) -> bool:
	var game := Game.new()
	root.add_child(game)
	if not game.run.restore_state(setup.run.save_state()):
		return false
	game.run.fork_trial = trial
	game.archer.restore_pose({"x": setup.pos.x, "z": setup.pos.z})
	game._redraw_world()
	game._start_campaign()
	game.shot_wait = maxf(0.0, setup.next_shot - setup.run.elapsed)
	var start := game.run.elapsed
	var fired := game.run.volleys
	var aimed := 0
	var hits := 0
	var previous := 0
	var serial := -1
	var target := -1
	var wait := 0
	var attempts := 0
	var empty := 0
	var expected_bar := -1
	var reward_px := 0.0
	var bar_updated := false
	var wave := game.run.fork_wave
	for frame in 60 * 150:
		await physics_frame
		if wave.serial() != serial:
			serial = wave.serial()
			previous = 0
			attempts = 0
		if wave.taken != previous:
			hits += 1
			if trial > 0 and hits == 1:
				var index := 0 if (wave.taken ^ previous) == 1 else 1
				reward_px = game.hud.hp_bar.size.x * wave.rewards[index] / game.run.max_hp()
				expected_bar = game.run.hp
			previous = wave.taken
		if expected_bar >= 0 and game.hud.hp_bar.is_visible_in_tree() and game.hud.hp_bar.value <= expected_bar:
			bar_updated = true
		if game.run.hp == 0:
			break
		if game.run.arrows == 0:
			empty += 1
		if wait > 0:
			wait -= 1
			continue
		if divert and target < 0:
			for i in 2:
				if wave.active(i) and wave.age(i) > 0.65 and not (attempts & (1 << i)):
					attempts |= 1 << i
					wait = AIM_FRAMES - 1
					target = i
					break
			if target >= 0:
				continue
		if game.shot_wait > 1.0 / Engine.physics_ticks_per_second:
			continue
		var point := game.clearing.target_center("body")
		if target >= 0:
			point = game.fork_boss.sprouts[target].global_position
			aimed += 1
			target = -1
		var pose := game.archer.save_pose()
		var direction := game.archer.camera.global_position.direction_to(point)
		pose.yaw = atan2(-direction.x, -direction.z)
		pose.pitch = asin(direction.y)
		game.archer.restore_pose(pose)
		game.wants_shot = true
	var ok := game.run.hp == 0 and empty == 0 and (hits > 0 if divert else hits == 0)
	if trial > 0:
		print("N15 primer premio %.2f px en la barra, actualizada=%s" % [reward_px, bar_updated])
		ok = ok and bar_updated and reward_px >= 1.0
	print("N15 variante=%d desviar=%s activo=%.3f sueltas=%d brotes=%d/%d vacío=%d" % [
		trial, divert, game.run.elapsed - start, game.run.volleys - fired, hits, aimed, empty])
	game.set_physics_process(false)
	await preload("res://tests/stop_test_audio.gd").drain(game)
	game.queue_free()
	await process_frame
	return ok
