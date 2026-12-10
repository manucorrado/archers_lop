extends SceneTree
## Resume the second lap at tree 15 and claim the accumulated medals through the UI.
const Run := preload("res://scripts/run.gd")
const Save := preload("res://scripts/save_data.gd")


func _initialize() -> void:
	_test.call_deferred()


func _fail(reason: String) -> void:
	printerr("FAIL: ", reason)
	quit(1)


func _press(caption: String) -> bool:
	for button: Button in current_scene.hud.overlay.find_children("*", "Button", true, false):
		if button.text == caption and button.is_visible_in_tree() and not button.disabled:
			var center := button.get_global_rect().get_center()
			for down in [true, false]:
				var click := InputEventMouseButton.new()
				click.button_index = MOUSE_BUTTON_LEFT
				click.position = center
				click.global_position = center
				click.pressed = down
				root.push_input(click, true)
				await process_frame
				await process_frame
			return true
	_fail("Missing button " + caption)
	return false


func _test() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		_fail("Use an isolated profile")
		return
	var run := Run.new()
	run.stage = 15
	run.hp = 0
	run.prestige_perks = ["damage"]
	run.prestige_medals = 1
	run.prepare_gifts()
	run.choose_gift(run.gift_offer[0])
	if not Save.store_campaign({"run": run.save_state(), "pose": {}, "brizno": {}, "in_flight": [],
			"shot_wait": 0.0, "branch_wait": 0.0, "recovery_wait": 0.0, "break_wait": 0.0}):
		_fail("Could not prepare second lap")
		return
	change_scene_to_file("res://main.tscn")
	await scene_changed
	await process_frame
	if not await _press("Continuar"):
		return
	if root.gui_get_focus_owner().text != "Continuar al blanco 16":
		_fail("Continuing must remain the default")
		return
	if not await _press("Reiniciar con Brizno · +3"):
		return
	var hud = current_scene.hud
	# The glass spans the whole viewport. Check both the seals and the bottom bar,
	# where sending input directly to an offscreen coordinate could hide clipping.
	for button: Button in hud.overlay.find_children("*", "Button", true, false):
		if not hud.layer_root.get_global_rect().encloses(button.get_global_rect()):
			_fail("Offscreen prestige control " + button.text)
			return
	if not await _press("Cadencia del arco +50 %") or not await _press("English"):
		return
	var focus := root.gui_get_focus_owner()
	if not focus or not focus.accessibility_name.contains("Selected") or hud.selected_prestige != ["damage", "rate"]:
		_fail("Changing language must preserve the selected branch, its keyboard focus and accessible status")
		return
	for caption in ["Español", "Savia del árbol ×2", "Revisar reinicio"]:
		if not await _press(caption):
			return
	if Save.load_campaign().run.stage != 15:
		_fail("Preview must leave the previous checkpoint intact")
		return
	if not await _press("Confirmar y volver al árbol 1"):
		return
	var saved := Run.new()
	if not saved.restore_state(Save.load_campaign().run) or saved.stage != 1 or saved.prestige_medals != 0 \
			or saved.prestige_perks != Run.PRESTIGE_PERKS or saved.pending_prestige_medals() != 0:
		_fail("All three branches must survive a single settlement")
		return
	print("PASS: optional retirement after tree 15, three simultaneous branches, no duplicate payment.")
	quit()
