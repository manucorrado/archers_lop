extends SceneTree
## Earn all three tree-20 trial states through the same route and first retirement.
## Run from the isolated export source before packaging the campaign.

const Pilot := preload("res://practice/route_pilot.gd")
const Save := preload("res://scripts/save_data.gd")

class TrialPilot extends Pilot:
	var bundle_levels := 0

	func _build_plan(route: String) -> void:
		super(route)
		for i in bundle_levels:
			plan.insert(plan.rfind("damage_mult"), "bundles")

	func open_final_tree() -> bool:
		if not run.next_knot():
			return false
		row = _start_row("dano_con_apoyo")
		if _can_buy_next():
			_visit_shop(run.stage)
		return failure.is_empty() and run.hp == run.max_hp() and shots_due.is_empty()


func _initialize() -> void:
	var folder := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if folder.is_empty() or not OS.get_user_data_dir().begins_with(folder + "/"):
		_fail("The supply trials need an isolated export profile")
		return
	var first := Pilot.new()
	var args := OS.get_cmdline_user_args()
	if not args.is_empty():
		if args[0] not in ["A", "B", "C"]:
			_fail("Expected supply variant A, B or C")
			return
		folder = folder.path_join(args[0])
		first.run.legacy_volley_cost = args[0] == "A"
		first.run.gift_trial = 0
		first.run.fork_trial = 0
		Pilot.Run.TREE = Pilot.Run.Paths.build_tree(args[0] == "C")
	if not first.simulate("dano_con_apoyo", Pilot.Run.FIRST_PRESTIGE_STAGE):
		_fail(first.failure)
		return
	var names := ["atados-base", "atados-intermedio", "atados-comprados"]
	for level in names.size():
		var trial := TrialPilot.new()
		trial.bundle_levels = level
		trial.run = first.run.prestige_successor(["damage"])
		if trial.run != null and not args.is_empty():
			trial.run.gift_trial = 0
			trial.run.fork_trial = 0
		if trial.run == null or not trial.simulate("dano_con_apoyo", 19) or not trial.open_final_tree():
			_fail("Could not earn a tree-20 checkpoint through the first retirement")
			return
		if trial.run.rank_of("bundles") != level or trial.run.paid_prices.get("bundles", []) != Pilot.Run.TREE.bundles.costs.slice(0, level):
			_fail("The trial did not purchase its assigned supply upgrade")
			return
		var name: String = names[level]
		var directory := folder.path_join(name)
		var aim := trial.pos.direction_to(Pilot.Clearing.TARGET_POSITION)
		var checkpoint := {"run": trial.run.save_state(),
			"pose": {"x": trial.pos.x, "z": trial.pos.z, "yaw": atan2(-aim.x, -aim.z), "pitch": 0.0},
			"brizno": {}, "shot_wait": maxf(0.0, trial.next_shot - trial.run.elapsed),
			"branch_wait": 0.0, "recovery_wait": 0.0, "break_wait": 0.0, "in_flight": []}
		if DirAccess.make_dir_recursive_absolute(directory) != OK or not Save.store_campaign(checkpoint, directory):
			_fail("Could not save " + name)
			return
		var restored := Pilot.Run.new()
		if not restored.restore_state(Save.load_campaign(directory).get("run", {})):
			_fail("Could not reload " + name)
			return
		var source: String = Save._latest(Save._profile_slots(Save.SLOTS, directory)).slot
		if DirAccess.copy_absolute(source, folder.path_join(name + ".save")) != OK:
			_fail("Could not package " + name)
			return
		print("PASS: ", name, " tree=", restored.stage, " hp=", restored.hp, " arrows=", restored.arrows,
			" medals=", restored.prestige_medals, " perks=", restored.prestige_perks, " bundles=", restored.rank_of("bundles"))
	quit(0)


func _fail(reason: String) -> void:
	printerr("FAIL: ", reason)
	quit(1)
