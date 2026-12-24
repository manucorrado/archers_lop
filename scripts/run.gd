extends RefCounted
## Reglas y estado de los cuatro actos del claro.

# Encounter length belongs to the target, never to the weapon. These values
# approximate the previous hit counts without granting free damage on each tree.
const HEALTH := [160, 540, 900, 1_440, 3_640, 2_520, 3_400, 3_990, 5_060, 8_250,
	522_500, 579_627, 618_023, 713_703, 1_052_911, 771_336, 918_843, 1_183_074,
	1_343_433, 2_349_885]
const SAP_BUDGET := [20, 23, 53, 120, 378, 587, 1_280, 2_773, 5_973, 20_239,
	1_948_338, 3_285_266, 5_324_398, 9_346_017, 20_957_737, 23_336_723,
	42_255_329, 82_698_097, 142_739_182, 379_504_969]
# Through 0.20 all attacks were multiplied by 1.52 for every tree passed.
# These original units are only needed to convert old saves.
const LEGACY_HEALTH := [160, 821, 2079, 5057, 19430, 20446, 41932, 74796, 144178, 357311,
	34_397_100, 58_000_000, 94_000_000, 165_000_000, 370_000_000, 412_000_000,
	746_000_000, 1_460_000_000, 2_520_000_000, 6_700_000_000]
# Targets 11–20 originally had these values. The next revision multiplied
# them by 100 (1000 on the final tree). Both generations can still resume.
const ORIGINAL_LATE_HEALTH := [343971, 682439, 1241118, 2224036, 5675221, 5405481,
	10656062, 19868582, 35171092, 83825374]
const PICKUP_NOTICE_LIMIT := 5
const LEGACY_LATE_SAP := [26_880, 56_320, 117_760, 245_760, 724_077, 1_064_960,
	5_488_640, 11_141_120, 19_333_120, 19_660_800]
const SHOT_INTERVAL := 1.0
const PICKUP_RADIUS := 1.5
const WORKSHOP_RATE := 1.25
const WORKSHOP_BATCH := 3
const LEGACY_WHEEL_BATCH := 6
const WORKSHOP_FLIGHT := 0.8
const LANDING_COUNT := 4
const SEED_LIFETIMES := [8.0, 9.0, 10.0]
const SEED_IDS := ["seed_0", "seed_1", "seed_2"]
const ARROWS_PER_SEED := 40
const LEGACY_ARROWS_PER_SEED := 4
const ALL_SEEDS_MULTIPLIER := 2
const SENTINEL_CAPACITY := 12
const SENTINEL_INTERVAL := 2.0
const Paths = preload("res://scripts/upgrade_paths.gd")
const ForkWave := preload("res://scripts/fork_wave.gd")
static var TREE := Paths.build_tree()
const FIRST_GIFTS := ["D01", "D04", "D08"]
const LATER_GIFTS := ["D09", "D14"]
const THIRD_GIFTS := ["D05", "D10", "D12"]
const GIFT_STAGES := [5, 10, 15]
const FIRST_PRESTIGE_STAGE := 10
const FIRST_PRESTIGE_REWARD := 3
const REPEAT_PRESTIGE_REWARD := 1
const PRESTIGE_PRICE := 2
const PRESTIGE_PERKS := ["damage", "rate", "sap"]
const SAVE_FIELDS := [
	"stage", "hp", "sap", "arrows", "ranks", "bow", "elapsed", "shots", "hits",
	"collected", "workshop_stock", "workshop_fraction", "knot_stock", "seed_drops",
	"split", "left_hp", "right_hp", "combo", "max_combo", "combo_grace",
	"spark_hits", "run_seed", "draw_counter", "target_active", "target_side",
	"target_serial", "target_clock", "seen_target", "event_clock", "event_remaining",
	"seeds", "event_serial", "gift_offer", "chosen_gift", "fired_after_collect", "observations",
]

var stage := 1
var fork_wave := ForkWave.new()
var hp := 160
var prestige_perks: Array = []
var prestige_medals := 0
# Alternate the visible break by tree. Flip the order after playing the split boss.
var reverse_fractures := false
var _prior_hint_seconds := 0.0
var _farewell_from_prior_lap := false
var sap := 0
# Preserve the exact old payout even when converted HP rounds to a nearby point.
var _migrated_combat_paid := -1
var arrows := 24
var ranks: Dictionary = {}
var paid_prices: Dictionary = {}
var bow := "branch"
var last_volley := -10.0
var last_volley_size := 0
var steady_count := 0
var volley_critical := false
var damage_rank: int:
	get: return rank_of("damage")
var capacity_rank: int:
	get: return rank_of("capacity")
var workshop: bool:
	get: return rank_of("workshop") > 0
var workshop_stock: int:
	get:
		var total := 0
		for quantity: int in workshop_piles:
			total += quantity
		return total
	set(value):
		# H2 stored its entire workshop balance in one place.
		workshop_piles = [value, 0, 0, 0]
var workshop_piles := [0, 0, 0, 0]
var supply_hints := preload("res://scripts/supply_hints.gd").new()
var workshop_buffer := 0
var workshop_flights: Array = []
var batches_launched := 0
var sentinel_ammo := 0
var sentinel_wait := SENTINEL_INTERVAL
var sentinel_stats := {"loaded_seconds": 0.0, "arrows_loaded": 0, "shots": 0}
var knot_stock := 0
var workshop_fraction := 0.0
var elapsed := 0.0
# Only the isolated 0.21 comparison uses the old per-projectile tariff.
var legacy_volley_cost := false
var shots := 0
var volleys := 0
var arrows_spent := 0
var secondary_shots := 0
var pickups := {"workshop": 0, "knot": 0, "seeds": 0}
var supply_history_complete := true
var hits := 0
var collected := 0
var pickup_notices := 0
var fired_after_collect := false
var split := false
var left_hp := 0
var right_hp := 0
var combo := 1.0
var max_combo := 1.0
var combo_grace := 0.0
var spark_hits := 0
var run_seed: int = randi()
var draw_counter := 0
var target_active := false
var target_side := 0
var target_serial := 0
var target_clock := 1.5
var seen_target := false
var event_clock := 8.0
var event_remaining := 0.0
var event_serial := 0
var seeds: Array = []
var seed_hits := 0
var legacy_seeds := false
# Keep the reward of an active wave across updates, including its completion message.
var _wave_reward := ARROWS_PER_SEED
var last_seed_bonus := -10.0
var seed_drops: Dictionary = {}
var gift_offer: Array = []
# New laps use the support deck and the one-second reward. An unversioned
# 0.22 checkpoint keeps the old order and double damage until the next lap.
var gift_trial := 64
var fork_trial := 1
var chosen_gift := ""
var first_gift := ""
var later_gifts: Array = []
var core_phase := 0
var core_hit := false
var observations: Dictionary = {}
var session_observations: Dictionary = {}
var session_elapsed_us := 0
var experience_us := 0
var damage_by_source := {"bow": 0, "sentinel": 0, "branch": 0, "spark": 0, "other": 0}
var damage_history_complete := true
var tenth_entry: Dictionary = {}
var _previous_sample_us := -1
var _session_focused := true
var _at_workshop := false


static func _combat_budget(tree: int) -> int:
	@warning_ignore("integer_division")
	return SAP_BUDGET[tree - 1] * 9 / 10


# Round the cumulative damage payment once. The last hit also earns the
# remaining share of the total (about 10%). No per-hit minimum or lost dust.
static func _sap_for_damage(tree: int, removed: int) -> int:
	@warning_ignore("integer_division")
	return removed * _combat_budget(tree) / HEALTH[tree - 1]


func sap_progress() -> float:
	if hp <= 0:
		return 0.0
	var maximum := max_hp()
	return float(((maximum - hp) * _combat_budget(stage)) % maximum) / maximum


func sample_session(monotonic_us: int) -> void:
	# The monotonic origin belongs to this process. Only its accumulated intervals
	# go on disk. Earlier checkpoints without this clock have no observed total.
	if _session_focused and _previous_sample_us >= 0:
		var interval := maxi(0, monotonic_us - _previous_sample_us)
		if session_elapsed_us >= 0 and not at_act_summary():
			session_elapsed_us += interval
		if experience_us >= 0 and not (stage == HEALTH.size() and hp == 0):
			experience_us += interval
	_previous_sample_us = monotonic_us


func set_session_focus(focused: bool, monotonic_us: int) -> void:
	sample_session(monotonic_us)
	_session_focused = focused


func mark(event: String) -> void:
	if not observations.has(event):
		observations[event] = elapsed
		if session_elapsed_us >= 0 and _previous_sample_us >= 0:
			session_observations[event] = session_elapsed_us / 1000000.0


func rank_of(id: String) -> int:
	return int(ranks.get(id, 0))


func take_pickup_notice() -> bool:
	if pickup_notices >= PICKUP_NOTICE_LIMIT:
		return false
	pickup_notices += 1
	return true


func at_act_summary() -> bool:
	return hp == 0 and (stage == HEALTH.size() or (stage in GIFT_STAGES and not chosen_gift.is_empty()))


func prestige_introduced() -> bool:
	return not prestige_perks.is_empty() or stage > FIRST_PRESTIGE_STAGE \
		or (stage == FIRST_PRESTIGE_STAGE and at_act_summary())


func fracture_variant() -> int:
	return 1 + (stage - 1 + int(reverse_fractures)) % 2


# DEMO ONLY. Replace the three one-off milestones when balancing the full
# permanent tree against the time to finish with and without its upgrades.
func _claimed_milestones() -> int:
	var earned := prestige_medals + prestige_perks.size() * PRESTIGE_PRICE
	return clampi(earned - FIRST_PRESTIGE_REWARD, 0, GIFT_STAGES.size())


func _passed_boss(boss: int) -> bool:
	return stage > boss or (stage == boss and hp == 0)


func next_prestige_stage() -> int:
	if prestige_perks.is_empty():
		return FIRST_PRESTIGE_STAGE
	for i in range(_claimed_milestones(), GIFT_STAGES.size()):
		if not _passed_boss(GIFT_STAGES[i]):
			return GIFT_STAGES[i]
	return HEALTH.size()


func pending_prestige_medals() -> int:
	var finished := stage == HEALTH.size() and hp == 0
	if prestige_perks.is_empty():
		return FIRST_PRESTIGE_REWARD if _passed_boss(FIRST_PRESTIGE_STAGE) else 0
	var pending := REPEAT_PRESTIGE_REWARD if finished else 0
	for i in range(_claimed_milestones(), GIFT_STAGES.size()):
		if _passed_boss(GIFT_STAGES[i]):
			pending += 1
	return pending


func prestige_farewell_unlocked() -> bool:
	return not prestige_perks.is_empty() and (observations.has("broke_1") or _farewell_from_prior_lap)


func hint_elapsed() -> float:
	return _prior_hint_seconds + elapsed


func _new_lap() -> RefCounted:
	var next_run = get_script().new()
	next_run.legacy_volley_cost = legacy_volley_cost
	next_run.legacy_seeds = legacy_seeds
	next_run.reverse_fractures = not reverse_fractures if stage > 5 or split else reverse_fractures
	return next_run


func _new_lap_with_learned_hints() -> RefCounted:
	var next_run = _new_lap()
	next_run._prior_hint_seconds = minf(hint_elapsed(), supply_hints.LEARNING_TIME)
	next_run.pickup_notices = pickup_notices
	next_run.fired_after_collect = fired_after_collect
	return next_run


func replay_successor() -> RefCounted:
	if prestige_perks.is_empty():
		return _new_lap()
	var next_run = _new_lap_with_learned_hints()
	next_run.prestige_perks = prestige_perks.duplicate()
	next_run.prestige_medals = prestige_medals
	next_run._farewell_from_prior_lap = prestige_farewell_unlocked()
	return next_run


static func valid_perks(perks: Array) -> bool:
	for id in perks:
		if id not in PRESTIGE_PERKS or perks.count(id) != 1:
			return false
	return true


func prestige_successor(perks: Array) -> RefCounted:
	# Between laps, previously invested medals are free to reassign.
	var pending := pending_prestige_medals()
	var balance := prestige_medals + pending + (prestige_perks.size() - perks.size()) * PRESTIGE_PRICE
	if (hp <= 0 and not at_act_summary()) or pending == 0 or perks.is_empty() or not valid_perks(perks) or balance < 0:
		return null
	# The caller stores this whole new lap before replacing the current one.
	var next_run = replay_successor() if not prestige_perks.is_empty() else _new_lap_with_learned_hints()
	next_run.prestige_perks = perks.duplicate()
	next_run.prestige_medals = balance
	return next_run


func has_gift(id: String) -> bool:
	return chosen_gift == id or first_gift == id or id in later_gifts


func max_hp() -> int:
	return HEALTH[stage - 1]


func _arrow_power(weak_spot: bool) -> float:
	return _bow_power(bow, damage_rank, weak_spot)


func _bow_power(weapon: String, rank: int, weak_spot := false) -> float:
	var base := 10.0
	if weapon == "longbow":
		base = 22.0
	elif weapon == "recurve":
		base = 11.0
	base *= 1.0 + 0.2 * rank
	base += _family_ranks("damage_step")
	base *= pow(1.2, rank_of("damage_mult"))
	if "damage" in prestige_perks:
		base *= 1.5
	if has_gift("D04"):
		base *= 1.2
	if weak_spot:
		base *= 1.5 + 0.5 * rank_of("weak") + (0.5 if has_gift("D05") else 0.0)
	return base


func damage(weak_spot := false) -> int:
	return roundi(_arrow_power(weak_spot))


func volley_size() -> int:
	return 3 if damage_rank == TREE.damage.costs.size() else 1


func begin_volley() -> int:
	if arrows <= 0:
		return 0
	last_volley_size = mini(arrows, volley_size()) if legacy_volley_cost else volley_size()
	var cost := last_volley_size if legacy_volley_cost else 1
	arrows -= cost
	arrows_spent += cost
	volleys += 1
	var continuous := elapsed - last_volley <= maxf(0.35, shot_interval() * 1.55)
	steady_count = mini(4, steady_count + 1) if continuous else 1
	last_volley = elapsed
	volley_critical = rank_of("crit") > 0 and _draw(0.0, 1.0) < 0.1
	return last_volley_size


func _volley_power(weak_spot: bool) -> float:
	var base := _arrow_power(weak_spot)
	if volley_critical:
		base *= 2.0
	if steady_count >= 4 and rank_of("steady") > 0:
		base *= 1.2
	return base


static func combo_bonus(streak: float) -> float:
	return clampf(streak - 1.0, 0.0, 5.0) * 0.1


func volley_damage(weak_spot := false) -> int:
	# Snapshot at release so no arrow benefits from its own volley.
	return roundi(_volley_power(weak_spot) * (1.0 + combo_bonus(combo)))


func rain_damage() -> int:
	return roundi(_volley_power(false))


func shot_interval() -> float:
	var rate := 1.0
	if bow == "recurve":
		rate = 2.5
	elif bow == "longbow":
		rate = 2.0
	rate *= 1.0 + 0.12 * rank_of("rate") + 0.02 * _family_ranks("rate_step")
	rate += rank_of("rate_flat")
	if "rate" in prestige_perks:
		rate *= 1.5
	if has_gift("D01"):
		rate *= 1.5
	return 1.0 / rate


func capacity() -> int:
	return 24 + 16 * capacity_rank + (24 if has_gift("D08") else 0)


func pickup_radius() -> float:
	return PICKUP_RADIUS + 0.75 * rank_of("pickup") + (2.0 if has_gift("D09") else 0.0)


func production_rate() -> float:
	return _workshop_output(rank_of("wheel"), _gear_count())


func _gear_count() -> int:
	return _family_ranks("wheel_step") + rank_of(Paths.SENTINEL_NODE) + rank_of(Paths.SEED_NODE)


func _workshop_output(wheel_rank: int, gears: int) -> float:
	var base := WORKSHOP_RATE * (1 + wheel_rank) + 0.025 * gears
	return base * (float(workshop_batch_size()) / WORKSHOP_BATCH) * (1.3 if has_gift("D03") else 1.0)


func workshop_batch_size() -> int:
	return _bundle_size(rank_of("bundles"))


static func _bundle_size(rank: int) -> int:
	return WORKSHOP_BATCH * (1 + rank)


func _family_ranks(family: String) -> int:
	var total := 0
	for id: String in ranks:
		if Paths.family(id) == family:
			total += rank_of(id)
	return total


func speed_multiplier() -> float:
	return (1.0 + (0.06 * rank_of("pace") if arrows >= 4 else 0.0)) * (1.15 if has_gift("D10") else 1.0)


func combo_delay() -> float:
	return (4.5 if has_gift("D14") else 2.5) + rank_of("combo")


func _rank_value(id: String, rank: int, gears: int) -> float:
	match Paths.family(id):
		"damage": return roundi(_bow_power("branch", rank))
		"rate": return 12 * rank
		"damage_mult": return pow(1.2, rank)
		"rate_flat", "damage_step": return rank
		"rate_step": return 2 * rank
		"wheel_step": return _workshop_output(rank_of("wheel"), gears + rank - rank_of(id))
		"bundles": return _bundle_size(rank)
		"sentinel": return SENTINEL_CAPACITY * rank
		"seeds": return _seed_reward() * rank
		"weak": return 1.5 + 0.5 * rank + (0.5 if has_gift("D05") else 0.0)
		"recurve": return 1.0 if rank == 0 else 2.5
		"workshop": return _workshop_output(rank_of("wheel"), gears) * rank
		"capacity": return 24 + 16 * rank
		"wheel": return _workshop_output(rank, gears)
		"pickup": return PICKUP_RADIUS + 0.75 * rank
		"pace": return 6 * rank
		"spark": return 20 * rank
		"longbow": return 22 * rank
		"combo": return 2.5 + rank
		"rain": return 3 * rank
		"crit": return 10 * rank
		"steady": return 20 * rank
		"refund", "pet", "leap": return rank
	return 0.0


func offers() -> Dictionary:
	var gears := _gear_count()
	var result := {}
	for id: String in TREE:
		var rule: Dictionary = TREE[id]
		var costs: Array = rule.costs
		var rank := rank_of(id)
		var maxed := rank >= costs.size()
		var cost: int = costs[mini(rank, costs.size() - 1)]
		var req: String = rule.parent
		var extra: String = rule.get("extra_parent", "")
		var extra_rank: int = rule.get("extra_rank", 0)
		var unlock_stage: int = rule.get("stage", 1)
		var allowed := stage >= unlock_stage and (req.is_empty() or rank_of(req) > 0) and rank_of(extra) >= extra_rank
		var refundable := rank > 0 and id != "refund" and rank_of("refund") > 0
		result[id] = {"stage": unlock_stage, "cost": cost, "rank": rank, "max_rank": costs.size(),
			"requires": req, "rank_required": 1, "extra_requires": extra, "extra_rank_required": extra_rank,
			"requirement_met": allowed, "maxed": maxed, "owned": rank > 0, "refundable": refundable,
			"refund_cost": _price_paid(id, rank - 1) if rank > 0 else 0,
			"available": not maxed and allowed and sap >= cost,
			"current": _rank_value(id, rank, gears), "next": _rank_value(id, mini(rank + 1, costs.size()), gears)}
	return result


func _price_paid(id: String, index: int) -> int:
	var history: Array = paid_prices.get(id, [])
	return history[index] if index < history.size() else TREE[id].costs[index]


func _paid_history(id: String) -> Array:
	var prices := []
	for i in rank_of(id):
		prices.append(_price_paid(id, i))
	return prices


func buy(id: String) -> bool:
	var options := offers()
	if not options.has(id) or not options[id].available:
		return false
	var history := _paid_history(id)
	history.append(int(options[id].cost))
	paid_prices[id] = history
	sap -= int(options[id].cost)
	ranks[id] = rank_of(id) + 1
	mark("first_purchase")
	if int(options[id].cost) > 0:
		mark("first_paid_purchase")
	mark("buy_" + id)
	if id in ["recurve", "longbow"]:
		equip(id)
	return true


func refund(id: String) -> bool:
	if not TREE.has(id) or rank_of("refund") == 0 or id == "refund" or rank_of(id) == 0:
		return false
	var history := _paid_history(id)
	sap += int(history.pop_back())
	if history.is_empty():
		ranks.erase(id)
		paid_prices.erase(id)
	else:
		ranks[id] = history.size()
		paid_prices[id] = history
	reconcile_removed_upgrade(id)
	return true


func reconcile_removed_upgrade(id: String) -> void:
	if bow == id and rank_of(id) == 0:
		equip("longbow" if rank_of("longbow") > 0 else ("recurve" if rank_of("recurve") > 0 else "branch"))
	if id == "combo":
		combo = 1.0
		combo_grace = 0.0
	if id == Paths.SEED_NODE and event_remaining > 0:
		seeds.clear()
		_finish_seed_wave()
	if id == Paths.SENTINEL_NODE:
		var carried := mini(sentinel_ammo, maxi(0, capacity() - arrows))
		arrows += carried
		knot_stock += sentinel_ammo - carried
		sentinel_ammo = 0
		sentinel_wait = SENTINEL_INTERVAL


func sentinel_load_size() -> int:
	if rank_of(Paths.SENTINEL_NODE) == 0:
		return 0
	return mini(SENTINEL_CAPACITY - sentinel_ammo, floori(arrows * 0.5))


func load_sentinel() -> int:
	var amount := sentinel_load_size()
	if amount > 0:
		arrows -= amount
		sentinel_ammo += amount
		sentinel_stats.arrows_loaded += amount
		mark("first_sentinel_load")
	return amount


func sentinel_target() -> String:
	if hp <= 0 or core_needs_hit():
		return ""
	if split:
		return "right" if right_hp > 0 else "left"
	return "body"


func tick_sentinel(delta: float) -> String:
	if sentinel_ammo == 0 or hp <= 0 or rank_of(Paths.SENTINEL_NODE) == 0:
		return ""
	# Count loaded play time even while waiting for the archer to open a hollow.
	sentinel_stats.loaded_seconds += delta
	var target := sentinel_target()
	if target.is_empty():
		return ""
	sentinel_wait = maxf(0.0, sentinel_wait - delta)
	if sentinel_wait > 0:
		return ""
	sentinel_wait = SENTINEL_INTERVAL
	sentinel_ammo -= 1
	sentinel_stats.shots += 1
	mark("first_sentinel_shot")
	return target


func equip(id: String) -> bool:
	if id != "branch" and (id not in ["recurve", "longbow"] or rank_of(id) == 0):
		return false
	bow = id
	return true


func note_shot() -> void:
	shots += 1
	if collected > 0:
		fired_after_collect = true
		mark("fired_after_collection")


func lobe_limit(left: bool) -> int:
	var remainder := max_hp() - floori(max_hp() * 0.5)
	var left_share := floori(remainder * 0.5)
	return left_share if left else remainder - left_share


func _begin_split() -> void:
	split = true
	left_hp = lobe_limit(true)
	right_hp = lobe_limit(false)
	mark("boss_split")


func vulnerability(id: String) -> int:
	if stage == 10:
		if id not in ["body", "core_0", "core_1", "core_2", "root_0", "root_1", "root_2"]:
			return 0
		return hp - floori(max_hp() * (2 - core_phase) / 3.0)
	if split:
		match id:
			"left": return left_hp
			"right": return right_hp
		return 0
	if id not in ["body", "target"]:
		return 0
	if stage == 5:
		return hp - lobe_limit(true) - lobe_limit(false)
	return hp


func core_needs_hit() -> bool:
	return stage == 10 and hp > 0 and not core_hit and vulnerability("body") == 1


func strike_part(amount: int, id: String) -> int:
	if stage == 10 and (id == "core_%d" % core_phase or id == "root_%d" % core_phase):
		core_hit = true
	return damage_part(amount, id, "branch")


func _add_combo(opportunity: bool, volley: Dictionary) -> void:
	if rank_of("combo") == 0:
		return
	# A later precision hit upgrades the first hit of this release.
	# The shared volley travels with the remaining arrows through checkpoints.
	var best := 0.5 if opportunity else 0.25
	var credited := float(volley.get("combo_gain", 0.0))
	if best <= credited:
		return
	volley.combo_gain = best
	combo = minf(6.0, combo + best - credited)
	max_combo = maxf(max_combo, combo)
	if credited == 0.0:
		combo_grace = combo_delay()


func damage_part(amount: int, id: String, source := "other") -> int:
	var remaining := vulnerability(id)
	if stage == 10 and not core_hit:
		# Any wood can be damaged. Each layer keeps one point until its hollow was
		# hit with an arrow, or the player struck the matching root with the branch.
		remaining = maxi(0, remaining - 1)
	var effective := mini(amount, remaining)
	if effective <= 0:
		return 0
	# Difference of cumulative entitlements makes rounding independent of the
	# hit size, split limbs and reloads. Even the last product fits in int64.
	var maximum := max_hp()
	var multiplier := 2 if "sap" in prestige_perks else 1
	var before := _migrated_combat_paid if _migrated_combat_paid >= 0 else _sap_for_damage(stage, maximum - hp)
	hp -= effective
	var after: int = SAP_BUDGET[stage - 1] if hp == 0 else _sap_for_damage(stage, maximum - hp)
	sap += multiplier * maxi(0, after - before)
	_migrated_combat_paid = before if before > after else -1
	damage_by_source[source] += effective
	if split:
		if id == "left":
			left_hp -= effective
		else:
			right_hp -= effective
		if hp > 0 and (left_hp == 0 or right_hp == 0):
			mark("first_lobe_broken")
	if stage == 5 and not split and hp == lobe_limit(true) + lobe_limit(false):
		_begin_split()
	if stage == 10 and core_phase < 2 and vulnerability("body") == 0:
		core_phase += 1
		core_hit = false
		mark("core_phase_" + str(core_phase))
	if hp == 0:
		knot_stock += maxi(16, gift_trial) if has_gift("D12") else 8
		mark("broke_" + str(stage))
	return effective


func apply_damage(amount: int) -> void:
	damage_part(amount, "body")


func manual_impact(id: String, shot_damage: int, weak_damage: int, serial: int, volley: Dictionary = {}) -> Dictionary:
	var result := {"hit": false, "weak_spot": false, "direct": 0, "spark": 0,
		"spark_target": ""}
	var diana := id == "target" and target_active and serial == target_serial
	var hollow := stage == 10 and id == "core_%d" % core_phase
	var weak_spot := diana or hollow
	if id in ForkWave.IDS:
		if stage != 15 or hp <= 0 or not fork_wave.hit(id, serial):
			return result
		var reward: int = fork_wave.rewards[ForkWave.IDS.find(id)]
		id = "body"
		weak_spot = true
		weak_damage = shot_damage + reward if reward > 0 else shot_damage * ForkWave.MULTIPLIER
		mark("first_fork_hit")
	var seed_hit := false
	if id.begins_with("seed_"):
		if serial != event_serial:
			return result
		for i in seeds.size():
			if seeds[i].id == id:
				seeds.remove_at(i)
				seed_hits += 1
				_drop_seed_reward(id)
				if seeds.is_empty():
					_finish_seed_wave()
				seed_hit = true
				break
		if not seed_hit:
			return result
	elif vulnerability(id) <= 0 or (core_needs_hit() and not hollow):
		return result
	if hollow:
		core_hit = true
	if diana:
		target_active = false
		target_clock = _draw(15.0, 25.0)
		mark("first_target_hit")
	_add_combo(weak_spot or seed_hit, volley)
	hits += 1
	mark("first_hit")
	result.hit = true
	result.weak_spot = weak_spot
	if not seed_hit:
		result.direct = damage_part(weak_damage if weak_spot else shot_damage, id, "bow")
	if rank_of("spark") > 0:
		spark_hits += 1
		if spark_hits >= 8:
			spark_hits = 0
			var spark_target := "body"
			if split:
				if id in ["left", "right"] and vulnerability(id) > 0:
					spark_target = id
				else:
					spark_target = "left" if left_hp > 0 else "right"
			result.spark = damage_part(20, spark_target, "spark")
			if result.spark > 0:
				result.spark_target = spark_target
				mark("first_spark")
	return result


func next_knot() -> bool:
	if hp > 0 or stage >= HEALTH.size() or (stage in GIFT_STAGES and chosen_gift.is_empty()):
		return false
	if stage == 5:
		first_gift = chosen_gift
		split = false
		left_hp = 0
		right_hp = 0
	elif stage in GIFT_STAGES:
		later_gifts.append(chosen_gift)
	chosen_gift = ""
	stage += 1
	_migrated_combat_paid = -1
	fork_wave = ForkWave.new()
	hp = max_hp()
	if stage == 10:
		tenth_entry = {"ranks": ranks.duplicate(), "paid_prices": paid_prices.duplicate(true),
			"sap": sap, "bow": bow, "gift": first_gift}
	target_active = false
	if stage == 6:
		_offer_target()
	else:
		target_clock = 1.5 if not seen_target else _draw(15.0, 25.0)
	if stage in [5, 10]:
		seeds.clear()
		seed_hits = 0
		event_remaining = 0.0
	return true


func _draw(minimum: float, maximum: float) -> float:
	# A cada sorteo le corresponde un índice persistido, independiente del render.
	var rng := RandomNumberGenerator.new()
	rng.seed = run_seed + 2654435761 * draw_counter
	draw_counter += 1
	return rng.randf_range(minimum, maximum)


func _offer_target() -> void:
	seen_target = true
	target_serial += 1
	target_side = mini(2, floori(_draw(0.0, 3.0)))
	target_active = true
	target_clock = 7.0


func _seed_reward() -> int:
	return LEGACY_ARROWS_PER_SEED if legacy_seeds else ARROWS_PER_SEED


func _drop_seed_reward(id: String) -> void:
	var amount := _wave_reward
	if seed_hits == SEED_IDS.size():
		amount += SEED_IDS.size() * _wave_reward * (ALL_SEEDS_MULTIPLIER - 1)
		last_seed_bonus = elapsed
	# Reuse the same two spots across waves. A legacy bundle stays in its original spot.
	if _wave_reward == ARROWS_PER_SEED:
		var outer := id + "_outer"
		var half := floori(amount * 0.5)
		seed_drops[outer] = int(seed_drops.get(outer, 0)) + half
		amount -= half
	seed_drops[id] = int(seed_drops.get(id, 0)) + amount


func _start_seed_wave() -> void:
	event_serial += 1
	_wave_reward = _seed_reward()
	event_remaining = SEED_LIFETIMES.max()
	seed_hits = 0
	seeds.clear()
	for i in SEED_LIFETIMES.size():
		var duration: float = SEED_LIFETIMES[posmod(i + event_serial, SEED_LIFETIMES.size())]
		seeds.append({"id": SEED_IDS[i], "duration": duration, "remaining": duration})
	mark("first_seed_rain")


func _finish_seed_wave() -> void:
	event_remaining = 0.0
	seed_hits = 0
	event_clock = _draw(45.0, 75.0)


func _opportunities(delta: float) -> void:
	if stage < 2 or stage in [5, 10]:
		return
	if event_remaining > 0:
		event_remaining = 0.0
		for i in range(seeds.size() - 1, -1, -1):
			seeds[i].remaining -= delta
			if seeds[i].remaining <= 0:
				seeds.remove_at(i)
			else:
				event_remaining = maxf(event_remaining, seeds[i].remaining)
		if seeds.is_empty():
			_finish_seed_wave()
		return
	if target_active:
		target_clock -= delta
		if target_clock <= 0:
			target_active = false
			target_clock = _draw(15.0, 25.0)
		return
	if seen_target and rank_of(Paths.SEED_NODE) > 0:
		event_clock -= delta
		if event_clock <= 0:
			_start_seed_wave()
			return
	target_clock -= delta
	if target_clock <= 0:
		_offer_target()


func _sprout_reward() -> int:
	# Expected sustained body damage, without weak points, stored shots,
	# past sprout rewards or idle time. Rain does not inherit the combo.
	var power := _arrow_power(false)
	if rank_of("steady") > 0:
		power *= 1.2
	var direct := power * (1.0 + combo_bonus(combo))
	var rain := 3 * rank_of("rain")
	var average := float(roundi(direct) + rain * roundi(power))
	if rank_of("crit") > 0:
		average = 0.9 * average + 0.1 * (roundi(2 * direct) + rain * roundi(2 * power))
	if rank_of("spark") > 0:
		average += 20.0 / 8.0
	var interval := ceilf(60.0 * shot_interval() - 0.000001) / 60.0
	var dps := average * volley_size() / interval
	var cap := floori(max_hp() * (0.04 if fork_trial == 1 else 0.05))
	return mini(cap, roundi(dps * (1.0 if fork_trial == 1 else 1.5)))


func tick(delta: float) -> void:
	if stage == HEALTH.size() and hp == 0:
		return
	elapsed += delta
	if workshop or not workshop_flights.is_empty():
		_tick_workshop(delta)
	if hp > 0:
		if stage == 15:
			fork_wave.tick(delta)
			if fork_trial > 0:
				for index in ForkWave.IDS.size():
					if fork_wave.active(index) and fork_wave.age(index) < delta:
						fork_wave.rewards[index] = _sprout_reward()
		var decay_delta := maxf(0.0, delta - combo_grace)
		combo_grace = maxf(0.0, combo_grace - delta)
		combo = maxf(1.0, combo - decay_delta * 0.5)
		_opportunities(delta)


func _tick_workshop(delta: float) -> void:
	var rate := production_rate()
	var batch_size := workshop_batch_size()
	var ready_at_start := workshop_buffer + workshop_fraction
	var made := ready_at_start + (delta * rate if workshop else 0.0)
	var batches := floori(made / batch_size) if workshop else 0
	var remainder := made - batches * batch_size
	workshop_buffer = floori(remainder)
	workshop_fraction = remainder - workshop_buffer
	for flight: Dictionary in workshop_flights:
		flight.remaining -= delta
	for batch in batches:
		# A pre-0.15 save can have a whole three-arrow bundle ready to launch.
		var launch_offset := maxf(0.0, ((batch + 1) * batch_size - ready_at_start) / rate)
		var lane := posmod(batches_launched + run_seed, LANDING_COUNT)
		batches_launched += 1
		workshop_flights.append({"slot": lane, "count": batch_size, "serial": batches_launched,
			"duration": WORKSHOP_FLIGHT, "remaining": WORKSHOP_FLIGHT - maxf(0.0, delta - launch_offset)})
	for i in range(workshop_flights.size() - 1, -1, -1):
		var flight: Dictionary = workshop_flights[i]
		if flight.remaining <= 0:
			workshop_piles[flight.slot] += int(flight.count)
			workshop_flights.remove_at(i)


func observe_workshop_visit(inside: bool) -> void:
	if inside and not _at_workshop and workshop and collected > 0 and arrows == 0:
		mark("returned_empty_to_workshop")
	_at_workshop = inside


func collect(from_workshop: bool, slot: int = 0) -> int:
	if from_workshop and (slot < 0 or slot >= workshop_piles.size()):
		return 0
	var stock: int = workshop_piles[slot] if from_workshop else knot_stock
	var transfer := mini(maxi(0, capacity() - arrows), stock)
	arrows += transfer
	pickups["workshop" if from_workshop else "knot"] += transfer
	if from_workshop:
		workshop_piles[slot] -= transfer
		if transfer > 0:
			supply_hints.picked_up(str(slot), workshop_piles[slot], hint_elapsed())
			collected += transfer
			mark("first_production_pickup")
	else:
		knot_stock -= transfer
		if transfer > 0:
			supply_hints.picked_up("knot", knot_stock, hint_elapsed())
	return transfer


func collect_seeds(id: String) -> int:
	var stock := int(seed_drops.get(id, 0))
	var transfer := mini(maxi(0, capacity() - arrows), stock)
	arrows += transfer
	pickups.seeds += transfer
	if stock == transfer:
		seed_drops.erase(id)
	else:
		seed_drops[id] = stock - transfer
	if transfer > 0:
		supply_hints.picked_up(id, stock - transfer, hint_elapsed())
	return transfer


func prepare_gifts() -> void:
	if stage not in GIFT_STAGES or hp > 0 or not gift_offer.is_empty() or not chosen_gift.is_empty():
		return
	if gift_trial > 0:
		_prepare_support_gifts()
		return
	var pool := FIRST_GIFTS.duplicate()
	if stage == 10:
		pool.append_array(LATER_GIFTS)
		if rank_of("combo") == 0:
			pool.erase("D14")
		if workshop:
			pool.append("D03")
		pool.erase(first_gift)
	elif stage == 15:
		pool = THIRD_GIFTS.duplicate()
	var rng := RandomNumberGenerator.new()
	rng.seed = run_seed + stage
	while gift_offer.size() < 3:
		gift_offer.append(pool.pop_at(rng.randi_range(0, pool.size() - 1)))


func _prepare_support_gifts() -> void:
	if stage == 5:
		gift_offer = ["D10", "D03" if workshop else "D08", "D12"]
		return
	# Fill gaps with unchosen support cards. Never reroll a saved offer.
	var priorities := ["D08", "D09", "D14", "D03", "D10", "D12"]
	if stage == 15:
		priorities = ["D04", "D01", "D05"] + priorities
	for id in priorities:
		if has_gift(id) or (id == "D14" and rank_of("combo") == 0) or (id == "D03" and not workshop):
			continue
		gift_offer.append(id)
		if gift_offer.size() == 3:
			return


func choose_gift(id: String) -> bool:
	if not chosen_gift.is_empty() or not gift_offer.has(id):
		return false
	chosen_gift = id
	gift_offer.clear()
	match stage:
		5: mark("chosen_gift")
		10: mark("second_gift")
		15: mark("third_gift")
	return true


func save_state() -> Dictionary:
	var data := {"session_elapsed_us": session_elapsed_us, "sap_budget_rule": true, "sap_rate_from_ten": true,
		"prestige_perks": prestige_perks.duplicate(), "prestige_medals": prestige_medals, "prior_hint_seconds": _prior_hint_seconds,
		"target_max_hp": max_hp(), "pickup_notices": pickup_notices, "reverse_fractures": reverse_fractures,
		"purchased_rain_rule": true, "last_volley_size": last_volley_size,
		"volleys": volleys, "arrows_spent": arrows_spent, "secondary_shots": secondary_shots,
		"pickups": pickups, "supply_history_complete": supply_history_complete, "sentinel_stats": sentinel_stats,
		"seed_hits": seed_hits, "last_seed_bonus": last_seed_bonus, "wave_reward": _wave_reward,
		"experience_us": experience_us, "damage_by_source": damage_by_source,
		"damage_history_complete": damage_history_complete, "tenth_entry": tenth_entry,
		"sentinel_ammo": sentinel_ammo, "sentinel_wait": sentinel_wait,
		"paid_prices": paid_prices, "steady_count": steady_count, "last_volley": last_volley,
		"session_observations": session_observations, "at_workshop": _at_workshop,
		"workshop_piles": workshop_piles, "workshop_flights": workshop_flights, "workshop_buffer": workshop_buffer,
		"batches_launched": batches_launched, "core_phase": core_phase, "core_hit": core_hit, "first_gift": first_gift,
		"supply_hints": supply_hints.checkpoint(), "later_gifts": later_gifts}
	if stage == 15:
		data["fork_wave"] = fork_wave.save_state()
	if gift_trial > 0:
		data.gift_trial = gift_trial
	if fork_trial > 0:
		data.fork_trial = fork_trial
	if _farewell_from_prior_lap:
		data["farewell_from_prior_lap"] = true
	if _migrated_combat_paid >= 0:
		data["migrated_combat_paid"] = _migrated_combat_paid
	for field: String in SAVE_FIELDS:
		data[field] = get(field)
	return data.duplicate(true)


func _valid_workshop_state(data: Dictionary) -> bool:
	var piles = data.get("workshop_piles", [data.workshop_stock, 0, 0, 0])
	var flights = data.get("workshop_flights", [])
	var buffer = data.get("workshop_buffer", 0)
	if not piles is Array or piles.size() != LANDING_COUNT or not flights is Array:
		return false
	# A refunded workshop keeps its produced arrows and in-flight deliveries.
	var largest_batch := maxi(LEGACY_WHEEL_BATCH, _bundle_size(TREE.bundles.costs.size()))
	if not buffer is int or buffer < 0 or buffer >= largest_batch:
		return false
	var total := 0
	for amount in piles:
		if not amount is int or amount < 0:
			return false
		total += amount
	if total != data.workshop_stock:
		return false
	for flight in flights:
		if not flight is Dictionary or not flight.has_all(["slot", "count", "serial", "duration", "remaining"]):
			return false
		if not flight.slot is int or flight.slot < 0 or flight.slot >= LANDING_COUNT:
			return false
		if not flight.count is int or flight.count <= 0 or not flight.serial is int:
			return false
		if not flight.duration is float or not flight.remaining is float or not is_finite(flight.remaining) or not is_finite(flight.duration):
			return false
		if flight.duration <= 0.0 or flight.remaining <= 0.0 or flight.remaining > flight.duration:
			return false
	return true


func _had_paid_root(data: Dictionary) -> bool:
	if not data.has("workshop_piles"):
		return true
	# Profiles begun in the five-target build can already contain the newer workshop fields.
	# A later paid purchase preceding the new spending clock dates the root to that build.
	var marks: Dictionary = data.observations
	var first_spend := float(marks.get("first_paid_purchase", INF))
	var got_damage := float(marks.get("buy_damage", INF))
	for id: String in ["rate", "weak", "recurve", "workshop", "capacity", "wheel", "pickup", "pace", "spark"]:
		var got_other := float(marks.get("buy_" + id, INF))
		if got_damage <= got_other and got_other < first_spend:
			return true
	return false


func _valid_holdings(owned: Dictionary, history: Dictionary) -> bool:
	for id in owned:
		var rank = owned[id]
		if not TREE.has(id) or not rank is int or rank < 0 or rank > TREE[id].costs.size():
			return false
	for id in history:
		var prices = history[id]
		if not owned.has(id) or not prices is Array or prices.size() != owned[id]:
			return false
		for price in prices:
			if not price is int or price < 0:
				return false
	return true


func _valid_seed_state(data: Dictionary) -> bool:
	var reward = data.get("wave_reward", LEGACY_ARROWS_PER_SEED)
	if not reward is int or reward not in [ARROWS_PER_SEED, LEGACY_ARROWS_PER_SEED]:
		return false
	for spot in data.seed_drops:
		if not spot is String or spot.trim_suffix("_outer") not in SEED_IDS:
			return false
		if not data.seed_drops[spot] is int or data.seed_drops[spot] <= 0:
			return false
	var hits_in_wave = data.get("seed_hits", 0)
	if not hits_in_wave is int or hits_in_wave < 0 or hits_in_wave + data.seeds.size() > SEED_LIFETIMES.size():
		return false
	var last_bonus = data.get("last_seed_bonus", -10.0)
	if not last_bonus is float or not is_finite(last_bonus) or last_bonus > data.elapsed:
		return false
	var visited := {}
	for seed_state in data.seeds:
		if not seed_state is Dictionary or not seed_state.has_all(["id", "remaining"]):
			return false
		var id = seed_state.id
		if id not in SEED_IDS or visited.has(id):
			return false
		visited[id] = true
		var duration = seed_state.get("duration", 9.0)
		var remaining = seed_state.remaining
		if duration not in SEED_LIFETIMES or not remaining is float or not is_finite(remaining) or remaining <= 0 or remaining > duration:
			return false
	return true


func _valid_observed_run(data: Dictionary) -> bool:
	for key in ["volleys", "arrows_spent", "secondary_shots"]:
		if not data.get(key, 0) is int or data.get(key, 0) < 0:
			return false
	if not data.get("supply_history_complete", false) is bool:
		return false
	for key in ["pickups", "sentinel_stats"]:
		var counters = data.get(key, {})
		if not counters is Dictionary:
			return false
		var defaults: Dictionary = get(key)
		for source in counters:
			if not defaults.has(source) or typeof(counters[source]) != typeof(defaults[source]):
				return false
			if counters[source] < 0 or not is_finite(counters[source]):
				return false
	var duration = data.get("experience_us", -1)
	var totals = data.get("damage_by_source", {})
	if not duration is int or duration < -1 or not totals is Dictionary or not data.get("damage_history_complete", false) is bool:
		return false
	for source in totals:
		if not damage_by_source.has(source) or not totals[source] is int or totals[source] < 0:
			return false
	var entry = data.get("tenth_entry", {})
	if not entry is Dictionary:
		return false
	if entry.is_empty():
		return true
	if data.stage < 10 or not entry.has_all(["sap", "ranks", "paid_prices", "bow", "gift"]):
		return false
	if not entry.sap is int or entry.sap < 0 or entry.bow not in ["branch", "recurve", "longbow"] or not entry.gift is String:
		return false
	return entry.ranks is Dictionary and entry.paid_prices is Dictionary and _valid_holdings(entry.ranks, entry.paid_prices)


# Keep the active part of a boss alive, even one point before a threshold.
func _convert_health(data: Dictionary, saved_max: int) -> void:
	var maximum := max_hp()
	if stage == 5 and split:
		var old_lobes := ceili(saved_max * 0.5)
		var old_left := floori(old_lobes * 0.5)
		left_hp = maxi(1, roundi(float(left_hp) * lobe_limit(true) / old_left)) if left_hp > 0 else 0
		right_hp = maxi(1, roundi(float(right_hp) * lobe_limit(false) / (old_lobes - old_left))) if right_hp > 0 else 0
		hp = left_hp + right_hp
		return
	hp = maxi(1, roundi(float(hp) * maximum / saved_max))
	if stage == 5:
		hp = maxi(hp, lobe_limit(true) + lobe_limit(false) + 1)
	elif stage == 10:
		var phase: int = data.get("core_phase", 0)
		hp = clampi(hp, floori(maximum * (2 - phase) / 3.0) + 1, floori(maximum * (3 - phase) / 3.0))


func _restore_sap(data: Dictionary, saved_max: int) -> void:
	_migrated_combat_paid = data.get("migrated_combat_paid", -1)
	if not data.has("sap_budget_rule"):
		return
	var old_tariff := not bool(data.get("sap_rate_from_ten", false)) and stage > 10
	var credit := 0
	if old_tariff:
		# 0.15–0.17 paid smaller fixed budgets. Include all completed trees.
		for i in range(10, stage - int(hp > 0)):
			credit += SAP_BUDGET[i] - LEGACY_LATE_SAP[i - 10]
	if hp > 0 and (saved_max != max_hp() or old_tariff):
		var removed: int = saved_max - data.hp
		var paid := 0
		if stage <= 10:
			@warning_ignore("integer_division")
			paid = removed * _combat_budget(stage) / saved_max
		else:
			# The 0.18–0.20 rate used the tenth tree's original units.
			var previous_max: int = LEGACY_HEALTH[stage - 1]
			var old_hp := maxi(1, roundi(float(data.hp) * previous_max / saved_max))
			@warning_ignore("integer_division")
			paid = (previous_max - old_hp) * _combat_budget(10) / LEGACY_HEALTH[9]
			if old_tariff:
				@warning_ignore("integer_division")
				var old_combat: int = LEGACY_LATE_SAP[stage - 11] * 9 / 10
				@warning_ignore("integer_division")
				var received := old_combat * removed / saved_max
				credit += maxi(0, paid - received)
				paid = maxi(paid, received)
		if paid != _sap_for_damage(stage, max_hp() - hp):
			_migrated_combat_paid = paid
	sap += credit * (2 if "sap" in prestige_perks else 1)


func restore_state(data: Dictionary) -> bool:
	if not data.has_all(SAVE_FIELDS):
		return false
	if data.get("gift_trial", 0) not in [0, 64, 80] or data.get("fork_trial", 0) not in [0, 1, 2]:
		return false
	for field: String in SAVE_FIELDS:
		if typeof(data[field]) != typeof(get(field)):
			return false
	if data.stage < 1 or data.stage > HEALTH.size():
		return false
	if not data.get("sap_rate_from_ten", false) is bool or not data.get("reverse_fractures", false) is bool:
		return false
	# 0.14 stored a single permanent choice.
	var legacy = data.get("prestige_perk", "")
	var perks = data.get("prestige_perks", [] if legacy == "" else [legacy])
	var medals = data.get("prestige_medals", 0)
	var prior_farewell = data.get("farewell_from_prior_lap", false)
	var prior_hint_seconds = data.get("prior_hint_seconds", 0.0)
	if not perks is Array or not valid_perks(perks):
		return false
	if not medals is int or medals < 0 or (perks.is_empty() and medals != 0):
		return false
	if not prior_farewell is bool or (prior_farewell and perks.is_empty()):
		return false
	if not prior_hint_seconds is float or not is_finite(prior_hint_seconds) or prior_hint_seconds < 0 or prior_hint_seconds > supply_hints.LEARNING_TIME:
		return false
	var full_hp: int = HEALTH[int(data.stage) - 1]
	var legacy_hp: int = LEGACY_HEALTH[data.stage - 1]
	var old_full_hp: int = ORIGINAL_LATE_HEALTH[data.stage - 11] if data.stage >= 11 else legacy_hp
	var previous_hp := old_full_hp * (1000 if data.stage == 20 else 100 if data.stage >= 11 else 1)
	var saved_max: Variant = data.get("target_max_hp", old_full_hp)
	if not saved_max is int or saved_max not in [old_full_hp, previous_hp, legacy_hp, full_hp] or data.hp < 0 or data.hp > saved_max:
		return false
	var paid = data.get("migrated_combat_paid", -1)
	if not paid is int or paid < -1 or paid > SAP_BUDGET[data.stage - 1]:
		return false
	var notices = data.get("pickup_notices", PICKUP_NOTICE_LIMIT if data.fired_after_collect or data.stage > 1 else 0)
	if not notices is int or notices < 0 or notices > PICKUP_NOTICE_LIMIT:
		return false
	var kept = data.get("later_gifts", [])
	if not kept is Array or kept.size() > 2 or not data.get("first_gift", "") is String or not data.get("session_observations", {}) is Dictionary:
		return false
	for id in kept:
		if not id is String or (id not in FIRST_GIFTS and id not in LATER_GIFTS and id not in THIRD_GIFTS and id != "D03"):
			return false
	if data.get("core_phase", 0) not in [0, 1, 2] or not data.get("core_hit", false) is bool or not _valid_workshop_state(data):
		return false
	var history = data.get("paid_prices", {})
	var saved_ammo = data.get("sentinel_ammo", 0)
	var saved_wait = data.get("sentinel_wait", SENTINEL_INTERVAL)
	if not saved_ammo is int or saved_ammo < 0 or saved_ammo > SENTINEL_CAPACITY:
		return false
	if saved_ammo > 0 and data.ranks.get(Paths.SENTINEL_NODE, 0) == 0:
		return false
	if not saved_wait is float or not is_finite(saved_wait) or saved_wait < 0 or saved_wait > SENTINEL_INTERVAL:
		return false
	var saved_streak = data.get("steady_count", 0)
	var saved_last_volley = data.get("last_volley", -10.0)
	var saved_volley_size = data.get("last_volley_size", 0)
	if not saved_volley_size is int or saved_volley_size < 0 or saved_volley_size > 3:
		return false
	if not history is Dictionary or not saved_streak is int or saved_streak < 0 or saved_streak > 4:
		return false
	if not saved_last_volley is float or not is_finite(saved_last_volley):
		return false
	if not _valid_holdings(data.ranks, history) or not _valid_observed_run(data) or not _valid_seed_state(data):
		return false
	var restored_wave := ForkWave.new()
	if data.has("fork_wave") and not restored_wave.restore_state(data.fork_wave):
		return false
	fork_wave = restored_wave
	gift_trial = data.get("gift_trial", 0)
	fork_trial = data.get("fork_trial", 0)
	for field: String in SAVE_FIELDS:
		if data[field] is Array or data[field] is Dictionary:
			set(field, data[field].duplicate(true))
		else:
			set(field, data[field])
	reverse_fractures = data.get("reverse_fractures", false)
	prestige_perks = perks.duplicate()
	prestige_medals = medals
	_farewell_from_prior_lap = prior_farewell
	_prior_hint_seconds = prior_hint_seconds
	sentinel_ammo = saved_ammo
	sentinel_wait = saved_wait
	if rank_of("combo") == 0:
		combo = 1.0
		combo_grace = 0.0
	# Earlier records tracked bonus sap. Only an ongoing streak carries into the damage rule.
	if data.has("bonus_fraction"):
		max_combo = 1.0 if stage == HEALTH.size() and hp == 0 else combo
	pickup_notices = notices
	if saved_max != full_hp and hp > 0:
		_convert_health(data, saved_max)
	_restore_sap(data, saved_max)
	paid_prices = history.duplicate(true)
	# Fill missing receipts at the old tariff before applying older exceptions.
	# An explicit receipt always wins, including a zero-cost unlock.
	var missing_receipts := []
	if not data.has("sap_budget_rule"):
		for id: String in ranks:
			if rank_of(id) > 0 and not paid_prices.has(id):
				missing_receipts.append(id)
				paid_prices[id] = Paths.legacy_prices(id, rank_of(id))
	if not data.has("target_max_hp"):
		for id: String in ["recurve", "longbow"]:
			if id in missing_receipts:
				paid_prices[id] = [37 if id == "recurve" else 1670]
	if not data.has("purchased_rain_rule"):
		# Earlier campaigns earned rain at target nine. Its original refund value was zero.
		if stage >= 9 and rank_of("rain") == 0:
			ranks = ranks.duplicate()
			ranks.rain = 1
			paid_prices.rain = [0]
		if "combo" in missing_receipts:
			paid_prices.combo = [19]
		if damage_rank == 10 and "damage" in missing_receipts:
			var old_prices := _paid_history("damage")
			old_prices[9] = 154
			paid_prices.damage = old_prices
	# The five-target build charged four sap for the root; the following build made it free.
	if not data.has("paid_prices") and damage_rank > 0 and _had_paid_root(data):
		var damage_prices := _paid_history("damage")
		damage_prices[0] = 4
		paid_prices.damage = damage_prices
	last_volley = saved_last_volley
	last_volley_size = saved_volley_size
	# Pre-update saves know the lifetime direct count, but not the number
	# of releases. Keep the new counters on the same, explicitly partial span.
	volleys = data.get("volleys", 0)
	arrows_spent = data.get("arrows_spent", 0)
	secondary_shots = data.get("secondary_shots", 0)
	supply_history_complete = data.get("supply_history_complete", false)
	for source in pickups:
		pickups[source] = data.get("pickups", {}).get(source, 0)
	for key in sentinel_stats:
		sentinel_stats[key] = data.get("sentinel_stats", {}).get(key, 0.0 if key == "loaded_seconds" else 0)
	# Old active waves only lost seeds when hit; they all shared a nine-second fall.
	seed_hits = data.get("seed_hits", SEED_LIFETIMES.size() - seeds.size() if event_remaining > 0 else 0)
	last_seed_bonus = data.get("last_seed_bonus", -10.0)
	_wave_reward = data.get("wave_reward", LEGACY_ARROWS_PER_SEED)
	for seed_info: Dictionary in seeds:
		if not seed_info.has("duration"):
			seed_info.duration = 9.0
	steady_count = saved_streak
	volley_critical = false
	workshop_piles = data.get("workshop_piles", [workshop_stock, 0, 0, 0]).duplicate()
	supply_hints.restore(data.get("supply_hints"), hint_elapsed())
	workshop_flights = data.get("workshop_flights", []).duplicate(true)
	workshop_buffer = data.get("workshop_buffer", 0)
	batches_launched = data.get("batches_launched", 0)
	first_gift = data.get("first_gift", "")
	later_gifts = kept.duplicate()
	core_phase = data.get("core_phase", 0)
	core_hit = data.get("core_hit", false)
	session_elapsed_us = int(data.get("session_elapsed_us", -1))
	experience_us = data.get("experience_us", -1)
	for source: String in damage_by_source:
		damage_by_source[source] = data.get("damage_by_source", {}).get(source, 0)
	damage_history_complete = data.has("damage_by_source") and data.get("damage_history_complete", false)
	tenth_entry = data.get("tenth_entry", {}).duplicate(true)
	session_observations = data.get("session_observations", {}).duplicate()
	_previous_sample_us = -1
	_at_workshop = bool(data.get("at_workshop", true))
	return true


func snapshot() -> Dictionary:
	return {"stage": stage, "fracture_variant": fracture_variant(), "hp": hp, "max_hp": max_hp(),
		"sap": sap, "sap_progress": sap_progress(), "arrows": arrows,
		"prestige_introduced": prestige_introduced(),
		"gift_trial": gift_trial, "legacy_volley_cost": legacy_volley_cost,
		"volleys": volleys, "arrows_spent": arrows_spent, "secondary_shots": secondary_shots,
		"pickups": pickups.duplicate(), "supply_history_complete": supply_history_complete, "sentinel_stats": sentinel_stats.duplicate(),
		"next_prestige_stage": next_prestige_stage(), "pending_prestige_medals": pending_prestige_medals(), "prestige_perks": prestige_perks.duplicate(), "prestige_medals": prestige_medals,
		"recent_volley": last_volley_size if elapsed - last_volley < 0.9 else 0,
		"sentinel_owned": rank_of(Paths.SENTINEL_NODE) > 0, "sentinel_ammo": sentinel_ammo,
		"sentinel_capacity": SENTINEL_CAPACITY, "sentinel_load_size": sentinel_load_size(),
		"stage_count": HEALTH.size(), "can_continue_act": at_act_summary() and stage < HEALTH.size(),
		"first_gift": first_gift, "later_gifts": later_gifts.duplicate(), "core_phase": core_phase,
		"core_needs_hit": core_needs_hit(), "core_hit": core_hit,
		"capacity": capacity(), "damage": damage(), "damage_rank": damage_rank,
		"shot_rate": 1.0 / shot_interval(), "production_rate": production_rate() if workshop else 0.0,
		"pickup_radius": pickup_radius(), "combo_delay": combo_delay(),
		"capacity_rank": capacity_rank, "workshop": workshop, "workshop_stock": workshop_stock,
		"workshop_piles": workshop_piles, "workshop_flights": workshop_flights,
		"knot_stock": knot_stock, "elapsed": elapsed, "shots": shots, "hits": hits,
		"collected": collected, "offers": offers(), "ranks": ranks, "bow": bow,
		"split": split, "left_hp": left_hp, "right_hp": right_hp,
		"left_max": lobe_limit(true), "right_max": lobe_limit(false),
		"combo": combo, "max_combo": max_combo, "combo_grace": combo_grace,
		"spark_hits": spark_hits, "target_active": target_active, "target_side": target_side,
		"seeds": seeds, "seed_drops": seed_drops, "event": "seed_rain" if event_remaining > 0 else "",
		"seed_hits": seed_hits, "seed_count": SEED_LIFETIMES.size(), "seed_multiplier": ALL_SEEDS_MULTIPLIER,
		"legacy_seeds": legacy_seeds,
		"seed_bonus": SEED_IDS.size() * _wave_reward * ALL_SEEDS_MULTIPLIER if elapsed - last_seed_bonus < 2.5 else 0,
		"event_remaining": event_remaining, "gift_offer": gift_offer, "chosen_gift": chosen_gift,
		"fired_after_collect": fired_after_collect, "observations": observations,
		"session_observations": session_observations, "experience_us": experience_us,
		"damage_by_source": damage_by_source, "damage_history_complete": damage_history_complete,
		"tenth_entry": tenth_entry}
