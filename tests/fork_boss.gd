extends SceneTree
## The campaign and the standalone encounter must share the same fleeing pair.

const Game := preload("res://scripts/game.gd")
const Study := preload("res://practice/semillero/encuentro.gd")
const Run := preload("res://scripts/run.gd")
const Wave := preload("res://scripts/fork_wave.gd")
var failed := false


func _initialize() -> void:
	_test.call_deferred()


func _expect(condition: bool, message: String) -> void:
	if not condition:
		failed = true
		printerr("FAIL: ", message)


func _test() -> void:
	var game := Game.new()
	root.add_child(game)
	game.run.stage = 15
	game.run.hp = game.run.max_hp()
	game.run.tick(Wave.FIRST + 1.2)
	game._redraw_world()
	await physics_frame
	await physics_frame
	var boss := game.fork_boss
	_expect(boss.pods.pods.size() == 3 and boss.current == 0, "N15 has three alternating forks")
	var crown := boss.pods.point(0)
	_expect(is_zero_approx(crown.x) and crown.y > 11.0 and crown.y < 12.35,
		"The central fork sits just below the top of the trunk")
	var left := boss.sprouts[0].global_position
	_expect(left.x < -3.5 and boss.sprouts[1].global_position.x > 3.5, "Both shoots rapidly clear the bark")
	var origin := game.archer.camera.global_position
	_expect(boss.intercept(origin, origin.lerp(left, 0.4)).is_empty(), "A closer obstruction blocks the hit")
	var direction := origin.direction_to(left)
	game.archer.restore_pose({"yaw": atan2(-direction.x, -direction.z), "pitch": asin(direction.y)})
	var damage := game.run.damage()
	game._shoot()
	_expect(game.in_flight.front().id == Wave.IDS[0], "The camera can aim at a fleeing sprout")
	game._tick_flights(1.0)
	_expect(game.run.hp == game.run.max_hp() - damage * 2 and game.run.damage_by_source.bow == damage * 2,
		"A hit doubles normal arrow damage once and credits the bow")
	var saved := game.run.save_state()
	var resumed := Run.new()
	_expect(resumed.restore_state(saved), "A partial wave can be restored")
	_expect(resumed.fork_wave.save_state() == game.run.fork_wave.save_state(), "The wave clock and taken sprouts survive")
	_expect(not resumed.manual_impact(Wave.IDS[0], 10, 40, 0).hit, "An already taken sprout cannot pay twice")
	_expect(resumed.manual_impact(Wave.IDS[1], 10, 40, 0).direct == 20, "The sibling stays vulnerable after loading")
	for i in [1, 2]:
		resumed.tick(Wave.PERIOD)
		boss.sync(resumed.fork_wave)
		_expect(boss.current == i and boss.sprouts[0].visible and boss.sprouts[1].visible, "The upper side forks emit new pairs")
		_expect(not resumed.manual_impact(Wave.IDS[0], 10, 40, 0).hit, "A stale arrow cannot hit the next pair")
	resumed.tick(Wave.LIFE - 1.1)
	_expect(not resumed.manual_impact(Wave.IDS[1], 10, 40, 2).hit, "Escaped sprouts cannot be redeemed")
	_expect(resumed.manual_impact("body", 11, 22, 0).direct == 11, "Shooting the trunk remains viable")
	saved.erase("fork_wave")
	_expect(resumed.restore_state(saved) and resumed.fork_wave.time == 0, "Older saves begin with a fresh wave")
	var right := boss.sprouts[1].global_position
	direction = origin.direction_to(right)
	game.archer.restore_pose({"yaw": atan2(-direction.x, -direction.z), "pitch": asin(direction.y)})
	game.run.ranks.rain = 1
	game._shoot()
	game._tick_flights(2.0)
	_expect(game.run.max_hp() - game.run.hp == damage * 7, "The second sprout relays double damage plus three ordinary rain hits")
	game.run.stage = 16
	game._redraw_world()
	_expect(game.fork_boss == null, "The encounter disappears after N15")
	game.queue_free()
	await process_frame
	paused = false
	var study := Study.new()
	root.add_child(study)
	study.start_round("horquilla")
	study._physics_process(Wave.FIRST + 1.2)
	_expect(study.sprouts.size() == 2 and study.sprouts[1].global_position.is_equal_approx(left),
		"The study and campaign use the same gliding path")
	study.start_round("vaina")
	_expect(study._pods.point(0).y < 2.0, "The single pod study keeps its original position")
	study._physics_process(Wave.FIRST + 1.2)
	_expect(study.sprouts.size() == 1 and not study._pods.pods[1].visible, "The alternate study keeps a single pod")
	var results := []
	study.finished.connect(func(stats): results.append(stats))
	study._damage(study.health, study.trunk_point())
	_expect(results.is_empty() and not study.playing, "The result menu waits for the fall")
	study._physics_process(2.0)
	_expect(results.size() == 1, "The study finishes after the animation")
	var previous := study._fracture_variant
	study.start_round("horquilla")
	_expect(study._fracture_variant != previous, "The study alternates the break after a victory")
	await preload("res://tests/stop_test_audio.gd").drain(study)
	study.queue_free()
	await process_frame
	if not failed:
		print("PASS: N15 fork origins, flight, aiming, damage, save continuity and both study variants.")
	quit(1 if failed else 0)
