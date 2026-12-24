extends "res://practice/compare_adjustments.gd"
## Reproduce the long workshop-first fight, then change only one shop visit.

class Visit extends Trial:
	var extra_visit := false
	var stop_at_rain := false

	func _fight(finish_cost: int) -> bool:
		return super(9600 if extra_visit and run.stage == 11 else finish_cost)

	func _can_buy_next() -> bool:
		if stop_at_rain and run.stage == 11 and run.rank_of("rain") > 0:
			return false
		return super()


func _initialize() -> void:
	var reference := []
	var control := 0.0
	for variant in ["control", "rain", "all"]:
		var pilot := Visit.new()
		pilot.workshop_first = true
		pilot._apply_controls("E")
		pilot.extra_visit = variant != "control"
		pilot.stop_at_rain = variant == "rain"
		if not pilot.simulate("atlas", 12):
			printerr("FAIL: ", pilot.failure)
			quit(1)
			return
		var fight: Dictionary = pilot.rows[10]
		if variant == "control":
			reference = pilot.rows.slice(0, 10)
			control = fight.total_s
		elif reference != pilot.rows.slice(0, 10) or fight.visits.size() != 2 or fight.total_s >= control:
			printerr("FAIL: la visita debe acortar el 11 sin alterar los árboles anteriores.")
			quit(1)
			return
		if variant == "rain" and (fight.visits.back() != "2" or fight.buys.slice(-2) != ["longbow/1", "rain/1"]):
			printerr("FAIL: la segunda visita debía comprar solo Arco largo y Lluvia de flechas.")
			quit(1)
			return
		print("%s N11=%.2f s compras=%s intervalo al N12=%.2f s compras N12=%s" % [
			variant, fight.total_s, fight.visits, pilot.rows[11].max_buy_gap_s, pilot.rows[11].visits])
	print("PASS: compras adicionales en el árbol 11 con apertura de taller.")
	quit(0)
