extends SceneTree

const Run := preload("res://scripts/run.gd")
const Save := preload("res://scripts/save_data.gd")
var failures := 0


func _initialize() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		printerr("Use an isolated player profile for the prestige checkpoint test.")
		quit(1)
		return
	var run := Run.new()
	_expect(run.prestige_successor(["damage"]) == null, "The first tree cannot pay prestige")
	_expect(run.next_prestige_stage() == 10, "The first permanent upgrade precedes the eleventh tree")
	run.stage = 10
	run.hp = 1
	_expect(run.pending_prestige_medals() == 0, "The tenth tree must fall before the first award")
	run.hp = 0
	_expect(run.pending_prestige_medals() == 3 and run.prestige_successor(["damage"]) == null,
			"Three medals become available while the tenth-tree card is still pending")
	run.prepare_gifts()
	run.choose_gift(run.gift_offer[0])
	var early: Run = run.prestige_successor(["damage"])
	_expect(early != null and early.prestige_medals == 1 and early.prestige_perks == ["damage"],
			"Choosing the card allows the first retirement at ten")
	_expect(run.next_knot() and run.stage == 11 and run.pending_prestige_medals() == 3,
			"Trying the damage barrier preserves the first award")
	var deferred := Run.new()
	_expect(deferred.restore_state(run.save_state()) and deferred.prestige_successor(["damage"]) != null,
			"A save from the eleventh tree can retire through Brizno")
	run.stage = Run.HEALTH.size()
	run.hp = 10
	run.sap = 130
	run.buy("damage")
	run.buy("workshop")
	run.elapsed = 612.0
	run.pickup_notices = 4
	run.fired_after_collect = true
	_expect(run.pending_prestige_medals() == 3, "The first award can be carried to the last tree")
	run.damage_part(40, "body", "sentinel")
	_expect(run.snapshot().pending_prestige_medals == 3, "Breaking the last tree earns three pending medals")
	_expect(run.prestige_successor(["absent"]) == null, "An unknown choice cannot settle the award")

	var old_save := run.save_state()
	old_save.erase("prestige_perks")
	old_save.erase("prestige_medals")
	old_save.erase("prior_hint_seconds")
	var resumed := Run.new()
	_expect(resumed.restore_state(old_save) and resumed.pending_prestige_medals() == 3,
			"A completed campaign from before prestige can retire")
	_expect(Save.store_campaign({"run": resumed.save_state()}), "The complete previous lap is on disk")
	for perk: String in Run.PRESTIGE_PERKS:
		var successor: Run = resumed.prestige_successor([perk])
		if not _expect(successor != null, "A completed lap can purchase " + perk):
			continue
		var unchanged: Dictionary = Save.load_campaign().run
		_expect(unchanged.stage == 20 and unchanged.prestige_medals == 0 and resumed.workshop,
				"Preparing a successor leaves the old lap intact")
		_expect(successor.stage == 1 and successor.hp == 160 and successor.arrows == 24 and successor.sap == 0
				and successor.ranks.is_empty() and not successor.workshop and successor.observations.is_empty(),
				"The new lap starts clean")
		_expect(successor.prestige_medals == 1 and successor.prestige_perks == [perk]
				and successor.prestige_successor([perk]) == null, "One purchase leaves one medal")
		_expect(successor.hint_elapsed() == 600.0 and successor.elapsed == 0.0
				and successor.pickup_notices == 4 and successor.fired_after_collect, "Learned hints survive the reset")
		_expect(Save.store_campaign({"run": successor.save_state()}), "The new campaign checkpoint commits")
		var played := Run.new()
		_expect(played.restore_state(Save.load_campaign().run), "The committed lap reopens")
		_expect(played.prestige_medals == 1 and played.prestige_perks == [perk] and played.hint_elapsed() == 600.0,
				"Reload restores the same balance, choice and learning clock")
		_expect(played.damage() == (15 if perk == "damage" else 10), "Only the damage choice increases arrow damage")
		_expect(is_equal_approx(1.0 / played.shot_interval(), 1.5 if perk == "rate" else 1.0),
				"Only the rate choice increases shots per second")
		var offer: Dictionary = played.offers().damage
		_expect(offer.current == played.damage() and offer.next == (18 if perk == "damage" else 12),
				"The Atlas previews the actual branch bow damage after prestige")
		played.manual_impact("body", played.damage(), played.damage(true), 0)
		_expect(played.sap == (2 if perk == "sap" else 1), "The sap choice changes the first hit's earnings")
		var replay: Run = played.replay_successor()
		_expect(replay.stage == 1 and replay.hp == 160 and replay.prestige_perks == [perk] and replay.prestige_medals == 1,
				"Starting over after prestige keeps the permanent and the medal")
		played.stage = 20
		played.hp = 0
		_expect(played.pending_prestige_medals() == 4, "Finishing carries all three milestones and a repeat medal")
		var legacy := played.save_state()
		legacy.erase("prestige_perks")
		legacy.prestige_perk = perk
		_expect(played.restore_state(legacy) and played.prestige_perks == [perk], "Migrate a 0.14 permanent")
		var full: Run = played.prestige_successor(Run.PRESTIGE_PERKS)
		full.stage = 20
		full.hp = 0
		_expect(full.pending_prestige_medals() == 1, "Collected intermediate milestones cannot be farmed")
		played.stage = 5
		_expect(played.prestige_successor([perk]) == null, "Choose the card before retiring")
		played.prepare_gifts()
		played.choose_gift(played.gift_offer[0])
		_expect(played.pending_prestige_medals() == 1, "The first returning boss can fund a second branch")
		_expect(played.prestige_successor(["damage", "damage"]) == null and played.prestige_successor(Run.PRESTIGE_PERKS) == null,
				"Reject duplicates and overspending even after reallocation")
		var combined: Run = played.prestige_successor(["damage", "rate"])
		_expect(combined.prestige_medals == 0 and combined.damage() == 15 and is_equal_approx(1.0 / combined.shot_interval(), 1.5),
				"Reassign earlier medals for free and combine both effects")
		var saved_pair := Run.new()
		_expect(saved_pair.restore_state(combined.save_state()) and saved_pair.prestige_perks == ["damage", "rate"]
				and saved_pair.pending_prestige_medals() == 0, "Combined effects persist without another award")
		saved_pair.stage = 5
		saved_pair.hp = 0
		_expect(saved_pair.pending_prestige_medals() == 0, "A second visit to the same milestone earns nothing")
		saved_pair.stage = 11
		saved_pair.hp = saved_pair.max_hp()
		_expect(saved_pair.pending_prestige_medals() == 1 and saved_pair.next_prestige_stage() == 15
				and saved_pair.prestige_successor([perk]) != null,
				"After continuing, Brizno can pay the banked award before the next boss")
		_expect(Save.store_campaign({"run": resumed.save_state()}), "Restore the eligible lap for the next choice")
	var invalid := resumed.save_state()
	invalid.prestige_medals = 3
	_expect(not resumed.restore_state(invalid) and resumed.pending_prestige_medals() == 3,
			"Invalid new fields cannot change an established lap")
	if failures == 0:
		print("PASS: first prestige, three distinct first-tree effects, legacy saves, checkpoint and replay.")
	quit(0 if failures == 0 else 1)


func _expect(ok: bool, description: String) -> bool:
	if not ok:
		printerr("FAIL: ", description)
		failures += 1
	return ok
