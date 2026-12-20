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
		row = {"route": "dano_con_apoyo", "fork_options": [], "spent": 0, "buys": [],
			"walking_s": 0.0, "empty_s": 0.0, "saving_s": 0.0}
		if _can_buy_next():
			_visit_shop(run.stage)
		return failure.is_empty() and run.hp == run.max_hp() and shots_due.is_empty()


func _initialize() -> void:
	var folder := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if folder.is_empty() or not OS.get_user_data_dir().begins_with(folder + "/"):
		_fail("The supply trials need an isolated export profile")
		return
	var first := Pilot.new()
	if not first.simulate("dano_con_apoyo", Pilot.Run.FIRST_PRESTIGE_STAGE):
		_fail(first.failure)
		return
	var names := ["atados-base", "atados-intermedio", "atados-comprados"]
	for level in names.size():
		var trial := TrialPilot.new()
		trial.bundle_levels = level
		trial.run = first.run.prestige_successor(["damage"])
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
		if DirAccess.copy_absolute(directory.path_join("campaign-a.save"), folder.path_join(name + ".save")) != OK:
			_fail("Could not package " + name)
			return
		print("PASS: ", name, " tree=", restored.stage, " hp=", restored.hp, " arrows=", restored.arrows,
			" medals=", restored.prestige_medals, " perks=", restored.prestige_perks, " bundles=", restored.rank_of("bundles"))
	quit(0)


func _fail(reason: String) -> void:
	printerr("FAIL: ", reason)
	quit(1)
