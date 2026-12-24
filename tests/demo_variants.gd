extends SceneTree
## New campaign rewards, controlled variants and pre-0.23 checkpoints.
const Run := preload("res://scripts/run.gd")
const Wave := Run.ForkWave
const Game := preload("res://scripts/game.gd")
var failed := false


func _initialize() -> void:
	_check_campaign()
	_check_sprouts()
	_check_offers()
	_check_cards.call_deferred()


func _check(condition: bool, message: String) -> void:
	if not condition:
		failed = true
		printerr("FAIL: ", message)


func _check_campaign() -> void:
	var fresh := Run.new()
	fresh.stage = 5
	fresh.hp = 0
	fresh.ranks.workshop = 1
	fresh.prepare_gifts()
	_check(fresh.gift_offer == ["D10", "D03", "D12"], "A new campaign starts with support cards")
	_check(fresh.choose_gift("D12") and fresh.next_knot(), "Bountiful harvest is playable from tree six")
	var saved := Run.new()
	_check(saved.restore_state(fresh.save_state()), "The new reward survives saving at tree six")
	saved.damage_part(saved.hp, "body")
	_check(saved.knot_stock == 64, "The first eligible tree drops 64 arrows")
	var legacy := fresh.save_state()
	legacy.erase("gift_trial")
	legacy.erase("fork_trial")
	legacy.first_gift = "D01"
	_check(saved.restore_state(legacy) and saved.fork_trial == 0 and saved.gift_trial == 0,
		"A 0.22 save keeps its active lap, even before the next offer")
	saved.stage = 10
	saved.hp = 0
	saved.prepare_gifts()
	_check(saved.choose_gift(saved.gift_offer[0]), "Choose the historical offer")
	for next in [saved.replay_successor(), saved.prestige_successor(["damage"])]:
		_check(next != null and next.gift_trial == 64 and next.fork_trial == 1,
			"A new lap adopts both campaign rules, even if the previous lap was on 0.22")


func _check_sprouts() -> void:
	for trial in [1, 2]:
		var run := Run.new()
		run.stage = 15
		run.hp = run.max_hp()
		run.fork_trial = trial
		run.tick(Wave.FIRST + 0.1)
		# The right sprout appears before damage is bought. The left emerges later.
		run.ranks.damage = 10
		run.ranks.rain = 1
		run.tick(0.7)
		var saved := run.save_state()
		var restored := Run.new()
		_check(restored.restore_state(saved) and restored.fork_trial == trial, "Save rewards between launch and hit")
		var small := 10 if trial == 1 else 15
		var large := 360 if trial == 1 else 540
		_check(restored.manual_impact("sprout_right", 30, 45, 0).direct == 30 + small,
			"The first sprout retains the previous equipment")
		_check(not restored.manual_impact("sprout_right", 30, 45, 0).hit, "Only one arrow earns the reward")
		_check(restored.manual_impact("sprout_left", 30, 45, 0).direct == 30 + large,
			"The second reward includes a triple and its rain, never the first reward")
		for id in Run.TREE:
			restored.ranks[id] = Run.TREE[id].costs.size()
		restored.bow = "longbow"
		restored.prestige_perks = ["damage", "rate"]
		restored.first_gift = "D04"
		restored.later_gifts = ["D01"]
		restored.tick(Wave.PERIOD)
		var limit := 42116 if trial == 1 else 52645
		_check(restored.manual_impact("sprout_right", 1, 2, 1).direct == 1 + limit, "Reward has an absolute health cap")
		saved.fork_wave.rewards = [1, -1]
		_check(not run.restore_state(saved), "Corrupt rewards cannot be collected")


func _check_offers() -> void:
	for amount in [64, 80]:
		for workshop in [false, true]:
			var first := Run.new()
			first.stage = 5
			first.hp = 0
			first.gift_trial = amount
			if workshop:
				first.ranks.workshop = 1
			first.prepare_gifts()
			_check(first.gift_offer == ["D10", "D03" if workshop else "D08", "D12"], "Valid support choices at five")
			for card in first.gift_offer:
				for combo in [false, true]:
					for later_workshop in [false, true]:
						var second := Run.new()
						_check(second.restore_state(first.save_state()) and second.choose_gift(card) and second.next_knot(), "Keep the first offer")
						second.stage = 10
						second.hp = 0
						second.ranks = {"workshop": int(later_workshop), "combo": int(combo)}
						second.prepare_gifts()
						var offer := second.gift_offer.duplicate()
						if later_workshop and not workshop and not combo:
							_check("D03" in offer, "A newly built workshop unlocks Wellspring as a substitute")
						_check(offer.size() == 3 and not offer.has(card) and offer.has("D09") and offer.has("D14") == combo,
							"Offer at ten has three eligible choices, omitting the previous card")
						for id in offer:
							_check(offer.count(id) == 1 and id in ["D08", "D09", "D14", "D10", "D12", "D03"]
								and (id != "D03" or later_workshop), "No duplicates or unavailable cards")
						_check(second.restore_state(second.save_state()), "Keep the offer across reloads")
						second.prepare_gifts()
						_check(second.gift_offer == offer and second.choose_gift(offer[0]) and second.next_knot(), "No reshuffle on continue")
						second.stage = 15
						second.hp = 0
						second.prepare_gifts()
						_check(second.gift_offer == ["D04", "D01", "D05"], "Offensive cards move to fifteen")
		var run := Run.new()
		run.stage = 10
		run.hp = run.max_hp()
		run.first_gift = "D12"
		run.gift_trial = amount
		for i in 3:
			run.manual_impact("core_%d" % i, run.max_hp(), run.max_hp(), 0)
			_check(run.knot_stock == (amount if i == 2 else 0), "Only the last layer drops ammunition")
		run.damage_part(100, "body")
		_check(run.knot_stock == amount, "Delayed shots cannot duplicate a harvest")
	var old := Run.new()
	old.stage = 15
	old.hp = 0
	old.gift_offer = ["D12", "D10", "D05"]
	var saved := old.save_state()
	saved.erase("gift_trial")
	saved.erase("fork_trial")
	_check(old.restore_state(saved), "Load the 0.21 third offer")
	old.prepare_gifts()
	_check(old.gift_offer == saved.gift_offer and old.choose_gift("D12") and old.next_knot(), "Old order survives")
	old.damage_part(old.hp, "body")
	_check(old.knot_stock == 16, "Old double harvest retains its effect")


func _check_cards() -> void:
	var game := Game.new()
	root.add_child(game)
	for language in ["es", "en"]:
		game.hud.language = language
		for amount in [64, 80]:
			game.run = Run.new()
			game.run.stage = 5
			game.run.hp = 0
			game.run.gift_trial = amount
			game.run.prepare_gifts()
			game._set_view("gift")
			await process_frame
			var buttons := game.hud.gift_buttons
			_check(buttons.size() == 3 and buttons.D12.accessibility_name.contains(str(amount))
				and buttons.D12.accessibility_name.contains("flechas" if language == "es" else "arrows"),
				"The bilingual reward states the actual amount")
			for card: Button in buttons.values():
				var icons := card.find_children("*", "TextureRect", true, false)
				_check(icons.size() == 1 and icons[0].texture is AtlasTexture, "All cards have their own pictogram")
	game.queue_free()
	await process_frame
	if not failed:
		print("PASS: new campaign and legacy cards, sprout rewards, caps and both languages.")
	quit(1 if failed else 0)
