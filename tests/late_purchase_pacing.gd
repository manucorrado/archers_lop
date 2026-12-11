extends SceneTree
## Inspect purchasing opportunities on the damage and basic supply route.
## Run with --headless --path . --script res://tests/late_purchase_pacing.gd.

const Pilot := preload("res://practice/route_pilot.gd")
const Run := preload("res://scripts/run.gd")


class PurchasePilot extends Pilot:
	var reinvest := false
	var purchase_times: Array[float] = []
	var snapshots := {}
	var active_without_offer := 0.0
	var cheapest_price := INF
	var last_purchase_count := -1

	func _tick(seconds: float) -> void:
		if run.stage >= 13 and run.stage <= 18 and seconds > 0.0000001:
			if not snapshots.has(run.stage):
				var offers := run.offers()
				var available: Array[String] = []
				for id: String in offers:
					if offers[id].available:
						available.append(id)
				snapshots[run.stage] = "sap=%d options=%d combo=%s leap=%s shot=%s" % [
					run.sap, available.size(), offers.combo.available, offers.leap.available,
					offers.rate_flat.available]
			if next_buy != last_purchase_count:
				cheapest_price = INF
				var offers := run.offers()
				for id: String in offers:
					if offers[id].requirement_met and not offers[id].maxed:
						cheapest_price = minf(cheapest_price, offers[id].cost)
				last_purchase_count = next_buy
			if run.hp > 0 and run.sap < cheapest_price:
				active_without_offer += seconds
		super(seconds)

	func _menu_time(seconds: float) -> void:
		# The pilot confirms a purchase before charging its menu time.
		if next_buy > purchase_times.size():
			purchase_times.append(total_time)
		super(seconds)

	func _shoot() -> void:
		if reinvest and run.stage >= 13:
			# The first twelve trees are identical. In the late game, buy the
			# streak, then extra shots before the third damage multiplier.
			if not plan.has("combo"):
				plan.remove_at(plan.rfind("damage_mult"))
				plan.insert(next_buy, "combo")
				plan.append("damage_mult")
			if _can_buy_next():
				_visit_shop(run.stage)
				return
		super()

	func print_window(label: String) -> void:
		var start := 0.0
		var end := 0.0
		for row_data: Dictionary in rows:
			if row_data.tree < 13:
				start += row_data.total_s
			if row_data.tree <= 18:
				end += row_data.total_s
		var latest := start
		var longest := 0.0
		var longest_between_purchases := 0.0
		var previous := 0.0
		var purchases := 0
		for at in purchase_times:
			if previous < end and at > start:
				longest_between_purchases = maxf(longest_between_purchases, at - previous)
			previous = at
			if at >= start and at < end:
				longest = maxf(longest, at - latest)
				latest = at
				purchases += 1
		longest = maxf(longest, end - latest)
		print("%s window=%.1fs purchases=%d longest_gap_in_window=%.1fs longest_purchase_pair_crossing_window=%.1fs active_without_offer=%.1fs total=%.1fs" % [
			label, end - start, purchases, longest, longest_between_purchases, active_without_offer, total_time])
		for stage in range(13, 19):
			print("  N%d %s purchases=%s" % [stage, snapshots[stage], rows[stage - 1].buys])


func _initialize() -> void:
	var baseline := PurchasePilot.new()
	if not _measure("reference", baseline):
		return
	var alternative := PurchasePilot.new()
	alternative.reinvest = true
	if not _measure("change_at_13", alternative):
		return
	for perk in Run.PRESTIGE_PERKS:
		var replay := PurchasePilot.new()
		replay.run = baseline.run.prestige_successor([perk])
		if replay.run == null:
			quit(1)
			return
		if not _measure("return_" + perk, replay):
			return
		if perk == "damage":
			# Model an earlier first award. Both routes still restart at tree 1.
			var time_to_retire := 0.0
			for tree: Dictionary in baseline.rows:
				time_to_retire += tree.total_s
				if tree.tree in [10, 15]:
					print("hypothetical_first_reset tree=%d first_leg=%.1fs return=%.1fs total=%.1fs" % [
						tree.tree, time_to_retire, replay.total_time, time_to_retire + replay.total_time])
	quit(0)


func _measure(label: String, pilot: PurchasePilot) -> bool:
	if not pilot.simulate("dano_con_apoyo"):
		printerr(pilot.failure)
		quit(1)
		return false
	pilot.print_window(label)
	return true
