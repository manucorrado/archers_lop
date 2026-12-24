extends "res://scripts/game.gd"
## Playable, local-only trial. The Windows launcher supplies an isolated profile.
const CURRENT := ["E", "F", "dano", "produccion"]
const VARIANTS := ["A", "B", "C", "D", "semillas", "brotes1", "brotes2", "cartas64", "cartas80"] + CURRENT
var variant := OS.get_environment("ARCHER_TRIAL")
var output := ""
var previous_view := ""
var previous_stage := 0
var previous_piles := []
var previous_pos := Vector2.ZERO
var last_write := 0.0
var chain := 0
var best := 0
var empty_seconds := 0.0
var moving_seconds := 0.0
var dry_count := 0
var segment := str(OS.get_process_id()) + "-" + str(Time.get_ticks_usec())


func _ready() -> void:
	var folder := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if variant not in VARIANTS or folder.is_empty() or not OS.get_user_data_dir().begins_with(folder + "/"):
		printerr("Iniciá el ensayo con tests/windows/ensayo-demo.ps1 y un perfil aislado.")
		get_tree().quit(1)
		return
	output = folder.path_join("partida.jsonl")
	Run.TREE = Run.Paths.build_trial_d() if variant in ["D", "F"] else Run.Paths.build_tree(variant == "C")
	_configure(run)
	super()
	get_window().title = "Archers Lop    " + variant
	if "--continue-trial" in OS.get_cmdline_user_args() and not has_save:
		push_error("No hay una partida guardada para continuar en este perfil.")
		get_tree().quit(1)
		return
	if "--smoke" in OS.get_cmdline_user_args():
		_smoke.call_deferred()


func _configure(lap: Run) -> void:
	lap.legacy_volley_cost = variant == "A"
	lap.legacy_seeds = variant != "semillas" and variant not in CURRENT
	if variant not in CURRENT:
		lap.gift_trial = {"cartas64": 64, "cartas80": 80}.get(variant, 0)
		lap.fork_trial = {"brotes1": 1, "brotes2": 2}.get(variant, 0)
	lap.run_seed = 1129


func _restore_checkpoint(data: Dictionary, restored: Run) -> void:
	_configure(restored)
	super(data, restored)


func _start_next_run(next_run: Run, story: Dictionary) -> void:
	_configure(next_run)
	_record("fin_vuelta")
	super(next_run, story)


func _change_upgrade(id: String, refund: bool) -> void:
	var before := run.rank_of(id)
	super(id, refund)
	if run.rank_of(id) != before:
		_record("devolución" if refund else "compra", id)


func _physics_process(delta: float) -> void:
	if not campaign_started:
		return
	if previous_view.is_empty():
		previous_pos = Vector2(archer.position.x, archer.position.z)
		_record("entrada")
	elif previous_stage != run.stage:
		_begin_tree()
	var ammo := run.arrows
	var releases := run.volleys
	var before := run.elapsed
	var hp := run.hp
	super(delta)
	var position_now := Vector2(archer.position.x, archer.position.z)
	if hp > 0:
		if position_now.distance_squared_to(previous_pos) > 0.000001:
			moving_seconds += run.elapsed - before
		if ammo == 0:
			empty_seconds += run.elapsed - before
		elif run.arrows == 0:
			dry_count += 1
		if run.volleys > releases:
			chain = (chain + 1 if run.steady_count > 1 else 1) if run.last_volley_size == 3 else 0
			best = maxi(best, chain)
	previous_pos = position_now
	if previous_stage != run.stage:
		_begin_tree()
	elif run.hp == 0 and hp > 0:
		_record("rotura")
	elif view != previous_view:
		_record("pantalla")
	elif previous_piles != run.workshop_piles or run.elapsed - last_write >= 10.0:
		_record("puestos" if previous_piles != run.workshop_piles else "avance")


func _begin_tree() -> void:
	chain = 0
	best = 0
	_record("árbol")


func _exit_tree() -> void:
	if campaign_started:
		_record("salida")


func _record(event: String, purchase := "") -> void:
	var row := {"version": ProjectSettings.get_setting("application/config/version"),
		"variante": variant, "evento": event, "tramo": segment, "pantalla": view, "arbol": run.stage,
		"vida": run.hp, "semilla": run.run_seed, "activo_s": run.elapsed, "tiempo_us": run.experience_us,
		"movimiento_s": moving_seconds, "sin_flechas_s": empty_seconds, "vaciados": dry_count,
		"sueltas": run.volleys, "directos": run.shots, "aciertos": run.hits, "lluvia": run.secondary_shots,
		"flechas_gastadas": run.arrows_spent, "racha_triple_arbol": best, "carcaj": run.arrows,
		"produccion_s": run.production_rate() if run.workshop else 0, "envios": run.batches_launched,
		"puestos": run.workshop_piles, "recogidas": run.pickups, "ballesta": run.sentinel_stats,
		"municion_ballesta": run.sentinel_ammo, "savia": run.sap, "cambio": purchase,
		"cartas": [run.first_gift, run.later_gifts, run.chosen_gift], "permanentes": run.prestige_perks}
	if event in ["entrada", "rotura", "compra", "devolución", "fin_vuelta", "salida", "prueba"]:
		row.mejoras = run.ranks
		row.dano = run.damage_by_source
		row.hitos = run.observations
	var file := FileAccess.open(output, FileAccess.READ_WRITE if FileAccess.file_exists(output) else FileAccess.WRITE)
	if not file:
		push_error("Error al abrir el registro de la partida de ensayo.")
		return
	file.seek_end()
	file.store_line(JSON.stringify(row))
	previous_view = view
	previous_stage = run.stage
	previous_piles = run.workshop_piles.duplicate()
	last_write = run.elapsed


func _smoke() -> void:
	if has_save:
		_resume_campaign(true)
	else:
		_start_campaign()
	if not campaign_started:
		push_error("El ensayo no pudo iniciar la partida.")
		get_tree().quit(1)
		return
	var previous := run.volleys
	await get_tree().physics_frame
	_shoot()
	for frame in 40:
		await get_tree().physics_frame
	var ok := run.volleys == previous + 1 and run.hits == run.shots and _save_campaign()
	ok = ok and run.legacy_volley_cost == (variant == "A") and run.legacy_seeds == (variant != "semillas" and variant not in CURRENT)
	ok = ok and Run.TREE.damage_step_09.costs[0] == (1100000 if variant in ["D", "F"] else 200000 if variant == "C" else 534)
	var harvest := variant.trim_prefix("cartas").to_int() if variant.begins_with("cartas") else 0
	var sprouts := variant.trim_prefix("brotes").to_int() if variant.begins_with("brotes") else 0
	if variant in CURRENT:
		harvest = 64
		sprouts = 1
	ok = ok and run.gift_trial == harvest and run.fork_trial == sprouts
	_record("prueba")
	ok = ok and FileAccess.file_exists(output) and SaveData.load_campaign().run.volleys == previous + 1
	print("PASS: " if ok else "FAIL: ", variant, " sueltas=", run.volleys, " perfil=", OS.get_user_data_dir())
	set_physics_process(false)
	await preload("res://tests/stop_test_audio.gd").drain(self)
	get_tree().quit(0 if ok else 1)
