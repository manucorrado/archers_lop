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
	for route: String in ["taller", "dano", "dano_con_apoyo"]:
		var pilot := Pilot.new()
		if not pilot.simulate(route):
			_fail(pilot.failure)
			return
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


func _write(path: String, contents: String) -> bool:
	var file := FileAccess.open(path, FileAccess.WRITE)
	if not file:
		return false
	return file.store_string(contents)


func _fail(message: String) -> void:
	printerr("FAIL: ", message)
	quit(1)
