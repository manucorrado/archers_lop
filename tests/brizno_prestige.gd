extends SceneTree
## Visit the same messenger before unlocking medals and after passing a paying milestone.
const Run := preload("res://scripts/run.gd")
const Save := preload("res://scripts/save_data.gd")
const Stories := preload("res://assets/charlas_de_brizno.tres")
var failed := false


func _initialize() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		printerr("Use an isolated profile")
		quit(1)
		return
	_test.call_deferred()


func _check(ok: bool, message: String) -> void:
	if not ok:
		failed = true
		printerr("FAIL: ", message)


func _tap(key: Key) -> void:
	for down in [true, false]:
		var event := InputEventKey.new()
		event.physical_keycode = key
		event.keycode = key
		event.pressed = down
		root.push_input(event, true)
		await process_frame
	await process_frame


func _visit() -> void:
	var game = current_scene
	game.archer.position = game.clearing.BRIZNO_POSITION + Vector3(0, 0, 1.4)
	await _tap(KEY_E)
	_check(game.view == "brizno" and game.hud.submenu == "prestige" and paused,
		"Interacting with Brizno opens the permanent tree and pauses combat")


func _has_label(part: String) -> bool:
	for label: Label in current_scene.hud.overlay.find_children("*", "Label", true, false):
		if label.is_visible_in_tree() and label.text.contains(part):
			return true
	return false


func _balance(amount: int) -> bool:
	var count := current_scene.hud.overlay.find_child("FreeMedals", true, false) as Label
	return count != null and count.text == str(amount) and count.is_visible_in_tree()


func _mouse_click(index: MouseButton, point: Vector2) -> void:
	var motion := InputEventMouseMotion.new()
	motion.position = point
	motion.global_position = point
	root.push_input(motion, true)
	for down in [true, false]:
		var event := InputEventMouseButton.new()
		event.button_index = index
		event.position = point
		event.global_position = point
		event.pressed = down
		root.push_input(event, true)
		await process_frame
		await process_frame


func _click(caption: String) -> void:
	for button: Button in current_scene.hud.overlay.find_children("*", "Button", true, false):
		if button.text != caption or button.disabled or not button.is_visible_in_tree():
			continue
		await _mouse_click(MOUSE_BUTTON_LEFT, button.get_global_rect().get_center())
		return
	_check(false, "Missing enabled button " + caption)


func _test() -> void:
	change_scene_to_file("res://main.tscn")
	await scene_changed
	var game = current_scene
	game._start_campaign()
	game.archer.position = game.clearing.BRIZNO_POSITION + Vector3(0, 0, 1.4)
	game._sync()
	var prefs = game.hud.preferences
	game.hud._open_submenu("prestige")
	_check(game.hud.submenu.is_empty(), "The permanent tree cannot open through a shortcut")
	game._set_view("pause")
	await process_frame
	await process_frame
	await _click("Nueva partida")
	_check(not _has_label("prestigio") and not _has_label("medallas"), "The confirmation does not spoil the milestone")
	await _tap(KEY_ESCAPE)
	await _click("Ajustes")
	await _click("English")
	await _tap(KEY_ESCAPE)
	await _tap(KEY_ESCAPE)
	_check(game.hud.guide_text.text.contains("Listen to Brizno"), "English guide offers the story alone")
	prefs.bindings.shop = -MOUSE_BUTTON_XBUTTON1
	prefs.apply_bindings()
	await _mouse_click(MOUSE_BUTTON_XBUTTON1, Vector2(30, 30))
	_check(game.view == "dialogue" and game.dialogue.line.text == Stories.find_story("arrival").en[0],
		"Side mouse button opens the first English story directly")
	await _tap(KEY_ESCAPE)
	var original := Stories.entries.duplicate()
	Stories.entries.clear()
	game.dialogue.restore({})
	await _mouse_click(MOUSE_BUTTON_XBUTTON1, Vector2(30, 30))
	_check(game.view == "play" and not paused and game.hud.toast.text == "No stories right now",
		"Without stories, the mouse binding does not reveal the permanent tree")
	prefs.bindings.shop = KEY_E
	prefs.apply_bindings()
	await _tap(KEY_E)
	_check(game.view == "play" and not paused and game.hud.submenu.is_empty(), "No keyboard access without a story")
	Stories.entries.assign(original)
	game._set_view("pause")
	await process_frame
	await process_frame
	await _click("Settings")
	await _click("Español")
	await _tap(KEY_ESCAPE)
	await _tap(KEY_ESCAPE)
	_check(game.view == "play" and game.run.prestige_medals == 0, "Escape resumes without a reward")
	var tenth := Run.new()
	tenth.stage = Run.FIRST_PRESTIGE_STAGE
	tenth.hp = 0
	tenth.prepare_gifts()
	_check(not tenth.prestige_introduced(), "The tenth card must be resolved first")
	_check(tenth.choose_gift(tenth.gift_offer[0]) and tenth.prestige_introduced(), "The resolved card unlocks the tree")

	# A first-time player may inspect the eleventh tree before deciding.
	# This is also the path taken by campaigns saved before the earlier award.
	game.run.stage = Run.FIRST_PRESTIGE_STAGE + 1
	game.run.hp = game.run.max_hp()
	game._redraw_world()
	_check(game._save_campaign(), "Save the first lap after passing tree ten")
	game._resume_campaign(true)
	await _visit()
	_check(_balance(3) and not _has_label("en esta vuelta"),
		"Brizno offers the unclaimed first award in a resumed eleventh-tree campaign")
	_check(not _has_label("Árbol 10"), "The first award has no preview")
	await _click("E    Escuchar a Brizno")
	_check(game.view == "dialogue" and game.dialogue.page == 0, "The story button opens on page one")
	await _tap(KEY_ESCAPE)
	await _visit()
	prefs.bindings.shop = -MOUSE_BUTTON_XBUTTON1
	prefs.apply_bindings()
	await _mouse_click(MOUSE_BUTTON_XBUTTON1, Vector2(30, 30))
	_check(game.view == "dialogue" and game.dialogue.page == 0, "Mouse-bound Interact resumes the story")
	await _tap(KEY_ESCAPE)
	await _mouse_click(MOUSE_BUTTON_XBUTTON1, Vector2(30, 30))
	_check(game.view == "brizno" and game.hud.submenu == "prestige", "The side mouse button opens the unlocked tree")
	# With the usual click assigned to Interact, journal buttons must still receive it.
	prefs.bindings.shoot = KEY_E
	prefs.bindings.shop = -MOUSE_BUTTON_LEFT
	prefs.apply_bindings()
	for button: Button in game.hud.overlay.find_children("*", "Button", true, false):
		_check(button.text not in ["English", "Español"], "Language settings stay out of the tree")
	await _click("Volver al claro")
	_check(game.view == "play" and not game.dialogue.visible, "A left click on Back never starts a story")
	prefs.bindings.shoot = -MOUSE_BUTTON_LEFT
	prefs.bindings.shop = KEY_E
	prefs.apply_bindings()
	await _visit()
	_check(not _has_label("sumar otra medalla"), "The first award must not promise a second award in the same lap")
	await _click("Daño del arco +50 %")
	await _click("Revisar reinicio")
	_check(_balance(1) and _has_label("Daño del arco +50 %") and _has_label("Se reinician"), "Review shows the retained effect, balance and reset cost")
	_check(Save.load_campaign().run.stage == 11, "Previewing the early reset preserves the live tree")
	await _tap(KEY_ESCAPE)
	await _click("Volver al claro")

	# Return with one active purchase and one medal left. Pass the next
	# milestone, choose a card and keep playing instead of claiming there.
	var finished := Run.new()
	finished.stage = Run.HEALTH.size()
	finished.hp = 0
	game.run = finished.prestige_successor(["damage"])
	game._redraw_world()
	await _visit()
	_check(_has_label("Árbol 5    +1") and game.hud.overlay.find_child("damage", true, false).disabled,
		"An active branch stays locked until a new award is due")
	await _click("Volver al claro")
	game.run.stage = 5
	game.run.hp = 0
	game.run.prepare_gifts()
	game.run.choose_gift(game.run.gift_offer[0])
	_check(game.run.next_knot(), "Continue past the reward")
	game._redraw_world()
	_check(game._save_campaign(), "Save before visiting the messenger")
	await _visit()
	_check(_balance(2) and _has_label("Árbol 10    +1"),
		"Include the unclaimed milestone and show the next one")
	await _click("Savia del árbol ×2")
	await _click("Revisar reinicio")
	await _tap(KEY_ESCAPE)
	_check(game.hud.submenu == "prestige" and Save.load_campaign().run.stage == 6,
		"Review and cancel must leave the run intact")
	await _click("Revisar reinicio")
	await _click("Volver al árbol 1")
	await process_frame
	var saved := Run.new()
	_check(saved.restore_state(Save.load_campaign().run) and saved.stage == 1 and
		saved.prestige_perks == ["damage", "sap"] and saved.prestige_medals == 0 and
		saved.pending_prestige_medals() == 0 and saved.next_prestige_stage() == 10 and saved.prestige_introduced(),
		"Confirmation spends the carried reward once and begins a new lap")
	game = current_scene
	game.hud._switch_language()
	await _visit()
	_check(_balance(0) and _has_label("Tree 10    +1") and not _has_label("Tree 10    +3"),
		"A resumed return with all medals spent has access in English")
	unload_current_scene()
	await process_frame
	if not failed:
		print("PASS: bilingual visits, locked and unlocked prestige, saved stories, cancelled and confirmed returns.")
	quit(1 if failed else 0)
