extends SceneTree
## godot --headless --path . --script res://practice/compare_routes.gd -- --write

const Pilot := preload("res://practice/route_pilot.gd")
const Codec := preload("res://practice/scenario_codec.gd")
const Run := preload("res://scripts/run.gd")
const RESULT := "res://practice/results/comparacion.csv"
const COLUMNS := ["route", "tree", "active_s", "total_s", "empty_s", "walking_s", "saving_s",
	"volleys", "triples", "arrows_shot", "workshop_collected", "sap_start", "earned", "spent",
	"sap_end", "opening_arrows", "production_per_s", "release_per_s", "bow_damage", "spark_damage",
	"buys", "fork_options", "card"]


func _initialize() -> void:
	var write := "--write" in OS.get_cmdline_user_args()
	var lines := PackedStringArray([",".join(COLUMNS)])
	var times := {}
	for route: String in ["taller", "dano", "dano_con_apoyo"]:
		var pilot := Pilot.new()
		if not pilot.simulate(route):
			_fail(pilot.failure)
			return
		times[route] = pilot.total_time
		for row: Dictionary in pilot.rows:
			var values := PackedStringArray()
			for column: String in COLUMNS:
				var value: Variant = row[column]
				if value is float:
					values.append("%.3f" % value)
				elif value is Array:
					values.append("|".join(value))
				else:
					values.append(str(value))
			lines.append(",".join(values))
		if route == "dano_con_apoyo":
			print("%s: %d árboles, %.1f s de juego modelado." % [route, pilot.rows.size(), pilot.run.elapsed])
			if "--prestige" in OS.get_cmdline_user_args() and not _measure_replays(pilot):
				return
			continue
		var path := "res://practice/scenarios/%s.json" % route
		var json := JSON.stringify(pilot.sample, "\t", true, true) + "\n"
		if write:
			if DirAccess.make_dir_recursive_absolute("res://practice/scenarios") != OK or not _write(path, json):
				_fail("No se pudo escribir " + path)
				return
		elif FileAccess.get_file_as_string(path) != json:
			_fail("Cambió el escenario %s. Revisar la comparación antes de regenerar." % route)
			return
		var scenario := Codec.read(path)
		var restored := Run.new()
		if scenario.is_empty() or not restored.restore_state(scenario.run) or restored.hp != restored.max_hp():
			_fail("El escenario no se puede jugar desde el comienzo del árbol: " + path)
			return
		print("%s: %d árboles, %.1f s de juego modelado, escenario N%d, %d flechas en el carcaj." % [
			route, pilot.rows.size(), pilot.run.elapsed, restored.stage, restored.arrows])
	# The demo no longer targets two hours. Keep the route preference and
	# verify every duration against the checked-in table below.
	if times.dano_con_apoyo >= minf(times.taller, times.dano):
		_fail("Revisar el balance hasta el árbol 20. Tiempos totales en segundos: " + str(times))
		return
	print("Tiempo con menús, en segundos: ", times)
	var table := "\n".join(lines) + "\n"
	if write:
		if not _write(RESULT, table):
			_fail("No se pudo escribir " + RESULT)
			return
	elif FileAccess.get_file_as_string(RESULT) != table:
		_fail("Cambió la comparación por árbol. Revisar la política, las reglas y la evidencia.")
		return
	print("PASS: tres rutas completas y dos escenarios restaurables.")
	quit(0)


func _measure_replays(first: Pilot) -> bool:
	# Collect the first award, then bank all three repeat milestones together.
	var second := Pilot.new()
	second.run = first.run.prestige_successor(["damage"])
	if second.run == null or second.run.prestige_medals != 1:
		_fail("No se pudo comprar daño permanente al cerrar el árbol 20")
		return false
	if not second.simulate("dano_con_apoyo", 15):
		_fail(second.failure)
		return false
	var third: Run = second.run.prestige_successor(Run.PRESTIGE_PERKS)
	if third == null or third.prestige_medals != 0 or third.prestige_perks.size() != 3:
		_fail("El retiro del árbol 15 debe permitir combinar las tres mejoras")
		return false
	var elapsed := first.total_time + second.total_time
	print("Primera vuelta al 20: %.1f s. Segunda con daño al 15: %.1f s." % [first.total_time, second.total_time])
	print("Tiempo acumulado hasta reunir las tres mejoras permanentes: %.1f s." % elapsed)
	print("Margen hasta cuatro horas: %.1f s." % (14_400.0 - elapsed))
	var return_trip := Pilot.new()
	return_trip.run = third
	if not return_trip.simulate("dano_con_apoyo"):
		_fail(return_trip.failure)
		return false
	print("Regreso al 20 con las tres: %.1f s. Margen restante para ampliar la campaña: %.1f s." % [
		return_trip.total_time, 14_400.0 - elapsed - return_trip.total_time])
	var atlas := Pilot.new()
	atlas.run = second.run.prestige_successor(Run.PRESTIGE_PERKS)
	if not atlas.simulate("atlas"):
		_fail(atlas.failure)
		return false
	for id: String in Run.TREE:
		if atlas.run.rank_of(id) != Run.TREE[id].costs.size():
			_fail("El regreso dejó niveles del Atlas sin comprar en " + id)
			return false
	print("Regreso comprando los %d niveles: %.1f s. Acumulado: %.1f s. Margen: %.1f s. Saldo: %d." % [
		atlas.next_buy, atlas.total_time, elapsed + atlas.total_time,
		14_400.0 - elapsed - atlas.total_time, atlas.run.sap])
	# Compare the same buying policy and seed. The unboosted run may finish
	# the available encounters even when it cannot afford every rank.
	var baseline := Pilot.new()
	if not baseline.simulate("atlas"):
		_fail(baseline.failure)
		return false
	print("Misma ruta de compras al 20 sin permanentes: %.1f s, %d niveles. Con las tres: %.1f s, %d niveles. Factor de tiempo: %.2f." % [
		baseline.total_time, baseline.next_buy, atlas.total_time, atlas.next_buy, baseline.total_time / atlas.total_time])
	return true


func _write(path: String, contents: String) -> bool:
	var file := FileAccess.open(path, FileAccess.WRITE)
	if not file:
		return false
	return file.store_string(contents)


func _fail(message: String) -> void:
	printerr("FAIL: ", message)
	quit(1)
