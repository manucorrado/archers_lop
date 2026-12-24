extends SceneTree
## Each invocation uses a new OS process and continues the same isolated campaign.

const Game := preload("res://scripts/game.gd")
const Run := preload("res://scripts/run.gd")
const Save := preload("res://scripts/save_data.gd")
const Stories := preload("res://assets/charlas_de_brizno.tres")
const FAREWELL := "prestige_farewell"
const FIRING_POSITION := Vector3(0, 0, 5)
var game: Game


func _initialize() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		_fail("The journey needs its own isolated player profile")
		return
	_run.call_deferred()


func _run() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() != 1:
		_fail("Pass one journey phase after --")
		return
	var phase := args[0]
	if phase == "before_claim" and not _prepare_last_tree():
		return
	if phase != "open_farewell":
		_install_story_if_missing()
	change_scene_to_file("res://main.tscn")
	await scene_changed
	game = current_scene
	await physics_frame
	if game.view != "start" or not await _press_button("Continuar"):
		_fail("Continue must open the previous checkpoint from a fresh launch")
		return
	var passed := false
	match phase:
		"before_claim": passed = await _before_claim()
		"after_purchase": passed = await _after_purchase()
		"pending_farewell": passed = await _pending_farewell()
		"open_farewell": passed = await _open_farewell()
		"finish_farewell": passed = await _finish_farewell()
		"after_farewell": passed = await _after_farewell()
		_: _fail("Unknown journey phase " + phase)
	if not passed:
		quit(1)
		return
	# Freeze the exact checkpoint under test. The next physics tick can launch
	# a queued shot while the audio thread is finishing its last buffer.
	game.set_physics_process(false)
	await preload("res://tests/stop_test_audio.gd").drain(game)
	print("PASS: ", phase, " · pid=", OS.get_process_id(), " tree=", game.run.stage,
			" hp=", game.run.hp, " pending=", game.run.pending_prestige_medals(), " medals=", game.run.prestige_medals,
			" perk=", game.run.prestige_perks, " topic=", game.dialogue.topic, " page=", game.dialogue.page,
			" farewell_heard=", game.dialogue.heard.get(FAREWELL, 0))
	# Use the same close handler as clicking X. The next phase must find its save.
	root.close_requested.emit()
	await process_frame
	_fail("The campaign did not close after its window requested it")


func _prepare_last_tree() -> bool:
	if Save.has_campaign():
		return _fail("Start this journey in a fresh profile")
	var run := Run.new()
	run.stage = Run.FIRST_PRESTIGE_STAGE
	run.hp = 1
	run.core_phase = 2
	run.core_hit = true
	run.first_gift = "D10"
	var checkpoint := {"run": run.save_state(), "pose": {}, "brizno": {},
		"shot_wait": 0.0, "branch_wait": 0.0, "recovery_wait": 0.0, "break_wait": 0.0, "in_flight": []}
	return Save.store_campaign(checkpoint) or _fail("Could not prepare the first prestige threshold at one remaining HP")


func _install_story_if_missing() -> void:
	if not Stories.find_story(FAREWELL).is_empty():
		return
	# Two identifiable pages exercise the bookmark until the author's text ships.
	Stories.entries.push_front({"id": FAREWELL,
		"es": ["Ensayo de despedida, página uno.", "Ensayo de despedida, página dos."],
		"en": ["Farewell test, page one.", "Farewell test, page two."]})


func _before_claim() -> bool:
	if game.view != "pause" or game.run.stage != Run.FIRST_PRESTIGE_STAGE or game.run.hp != 1:
		return _fail("The isolated campaign must resume at the first prestige threshold")
	await _tap(KEY_ESCAPE)
	_aim_at_body()
	if not await _fire_until(func(): return game.view == "gift", 180):
		return false
	game.hud.gift_buttons[game.run.gift_offer[0]].grab_focus()
	await _tap(KEY_ENTER)
	var archer_pose := game.archer.save_pose()
	if not await _press_button("Confirmar"):
		return false
	var courier := game.clearing.brizno
	if game.view != "invitation" or not paused or game.hud.overlay != null or not game.run.observations.has("brizno_invitation"):
		return _fail("Choosing the card must show the courier in the paused clearing without a journal overlay")
	var camera := root.get_camera_3d()
	if camera == game.archer.camera or not camera.is_position_in_frustum(courier.global_position + Vector3.UP):
		return _fail("The current world camera must frame Brizno")
	for frame in 22:
		await process_frame
	if courier._body.position.y < 0.1 or absf(courier._body.rotation.y) < 0.2:
		return _fail("Brizno must rise and turn in the clearing")
	for frame in 56:
		await process_frame
	if game.view != "end" or root.get_camera_3d() != game.archer.camera or game.archer.save_pose() != archer_pose:
		return _fail("Landing must restore the original camera and open the summary")
	if absf(courier._body.position.y) > 0.026 or not courier._body.rotation.is_zero_approx():
		return _fail("Brizno must return to the hovering pose")
	for button: Button in game.hud.find_children("*", "Button", true, false):
		if button.is_visible_in_tree() and not game.hud.layer_root.get_global_rect().encloses(button.get_global_rect()):
			return _fail("The early invitation must keep every action visible")
	if root.gui_get_focus_owner().text != "Mejoras permanentes":
		return _fail("Brizno should be the first action at the damage barrier")
	if game.run.stage >= Run.HEALTH.size():
		return _fail("The first retirement must be available before the demo ends")
	if game.run.pending_prestige_medals() != Run.FIRST_PRESTIGE_REWARD:
		return false
	if not _awaiting_claim() or not await _preview_damage():
		return _fail("The first threshold must leave three medals pending until confirmation")
	return _awaiting_claim() or _fail("Previewing the purchase spent the pending medals")


func _after_purchase() -> bool:
	if not game.run.observations.has("brizno_invitation") or root.get_camera_3d() != game.archer.camera:
		return _fail("Continuing the summary must not replay the jump")
	if game.view != "end" or not _awaiting_claim() or not await _preview_damage():
		return _fail("Closing the purchase preview lost the unclaimed award")
	if not await _press_button("Volver al árbol 1"):
		return false
	game = current_scene
	if game.view != "play" or game.run.stage != 1 or game.run.hp != 160 or not _retained_purchase():
		return _fail("The confirmed purchase must pay three, spend two and restart once")
	var saved: Dictionary = Save.load_campaign().get("run", {})
	return (saved.get("prestige_medals") == 1 and saved.get("prestige_perks") == ["damage"]
		and saved.get("stage") == 1) or _fail("The purchase wasn't committed before closing")


func _pending_farewell() -> bool:
	if game.view != "pause" or game.run.stage != 1 or not _retained_purchase():
		return _fail("Continue after purchase lost the perk or credited medals again")
	await _tap(KEY_ESCAPE)
	_aim_at_body()
	if not await _fire_until(func(): return game.run.hits > 0, 120):
		return false
	if game.run.hp != 145:
		return _fail("The purchased damage upgrade should take the first tree from 160 to 145 HP")
	if not await _visit_brizno():
		return false
	if game.dialogue.topic == FAREWELL:
		return _fail("The farewell was offered before breaking the first tree of the new lap")
	if not await _finish_current_story() or not await _walk_to(FIRING_POSITION):
		return false
	_aim_at_body()
	if not await _fire_until(func(): return game.run.stage > 1, 1200):
		return false
	return (game.run.stage == 2 and _retained_purchase() and game.dialogue.heard.get(FAREWELL, 0) == 0
		) or _fail("The farewell must still be unread after the first new tree")


func _open_farewell() -> bool:
	if game.view != "pause" or game.run.stage != 2 or not _retained_purchase():
		return _fail("The checkpoint after breaking tree one did not survive")
	await _tap(KEY_ESCAPE)
	if not await _visit_brizno():
		return false
	if Stories.find_story(FAREWELL).is_empty():
		if game.dialogue.topic == FAREWELL or game.dialogue.heard.get(FAREWELL, 0) != 0:
			return _fail("Talking without a readable farewell consumed its opportunity")
		if not await _finish_current_story():
			return false
		_install_story_if_missing()
		await _tap(KEY_E)
		if not root.gui_get_focus_owner().text.contains("Nuevo relato"):
			return _fail("Brizno must highlight his new story after the first tree")
		await _tap(KEY_E)
	if game.view != "dialogue" or game.dialogue.topic != FAREWELL or game.dialogue.page != 0:
		return _fail("Brizno did not offer the pending farewell after reopening at tree two")
	var pages: Array = Stories.find_story(FAREWELL).es
	if game.dialogue.line.text != pages[0]:
		return _fail("Brizno must show the first authored or test page")
	if pages.size() > 1:
		await _tap(KEY_E)
	return (game.dialogue.topic == FAREWELL and game.dialogue.page == mini(1, pages.size() - 1)
		and game.dialogue.heard.get(FAREWELL, 0) == 0) or _fail("A partially read farewell was consumed")


func _finish_farewell() -> bool:
	var pages: Array = Stories.find_story(FAREWELL).es
	var expected_page := mini(1, pages.size() - 1)
	if game.view != "dialogue" or game.dialogue.topic != FAREWELL or game.dialogue.page != expected_page:
		return _fail("Continue did not restore the open farewell on the saved page")
	if game.dialogue.line.text != pages[expected_page] or not _retained_purchase():
		return _fail("The restored page, medals or permanent upgrade changed")
	if not await _finish_current_story():
		return false
	return game.dialogue.heard.get(FAREWELL) == 1 or _fail("Finishing the farewell must mark it heard once")


func _after_farewell() -> bool:
	if game.view != "pause" or not _retained_purchase() or game.dialogue.heard.get(FAREWELL) != 1:
		return _fail("Continue lost the completed farewell or the original purchase")
	await _tap(KEY_ESCAPE)
	if not await _visit_brizno():
		return false
	return (game.dialogue.topic != FAREWELL and game.dialogue.heard.get(FAREWELL) == 1
		) or _fail("Brizno offered the completed farewell again")


func _awaiting_claim() -> bool:
	return (game.run.stage == Run.FIRST_PRESTIGE_STAGE and game.run.hp == 0 and game.run.pending_prestige_medals() == 3
		and game.run.prestige_medals == 0 and game.run.prestige_perks.is_empty())


func _retained_purchase() -> bool:
	return (game.run.prestige_medals == 1 and game.run.prestige_perks == ["damage"]
		and game.run.pending_prestige_medals() == 0)


func _preview_damage() -> bool:
	if not await _press_button("Mejoras permanentes"):
		return false
	return await _press_button("Daño del arco +50 %") and await _press_button("Revisar reinicio") and game.hud.submenu == "confirm_prestige"


func _visit_brizno() -> bool:
	if not await _walk_to(game.clearing.BRIZNO_POSITION + Vector3(0, 0, 1.2)):
		return false
	await _tap(KEY_E)
	if game.view != "brizno" or game.hud.submenu != "prestige":
		return _fail("Interacting with Brizno did not open the permanent tree")
	await _tap(KEY_E)
	if game.view != "dialogue" or game.dialogue.topic.is_empty():
		return _fail("Interacting with Brizno did not open a conversation")
	var body := game.clearing.brizno._body
	var start := body.position.y
	var elapsed := game.run.elapsed
	var moved := false
	for frame in 20:
		await process_frame
		moved = moved or absf(body.position.y - start) > 0.0001
	return (moved and paused and elapsed == game.run.elapsed) or _fail("Brizno must hover while reading without advancing combat")


func _finish_current_story() -> bool:
	var pages: Array = Stories.find_story(game.dialogue.topic).es
	for page_index in range(game.dialogue.page, pages.size()):
		await _tap(KEY_E)
	return game.view == "play" or _fail("The final dialogue page did not return control to the player")


func _walk_to(point: Vector3) -> bool:
	var pose := game.archer.save_pose()
	pose.yaw = 0.0
	pose.pitch = 0.0
	game.archer.restore_pose(pose)
	var directions := ["move_left", "move_right", "move_forward", "move_back"]
	for frame in 260:
		var offset := point - game.archer.position
		var press := [offset.x < -0.16, offset.x > 0.16, offset.z < -0.16, offset.z > 0.16]
		for i in directions.size():
			if press[i]:
				Input.action_press(directions[i])
			else:
				Input.action_release(directions[i])
		if not press.has(true):
			break
		await physics_frame
	for direction: String in directions:
		Input.action_release(direction)
	for i in 10:
		await physics_frame
	return game.archer.position.distance_to(point) < 0.65 or _fail("Walking did not reach " + str(point))


func _aim_at_body() -> void:
	var pose := game.archer.save_pose()
	var aim := game.archer.camera.global_position.direction_to(game.clearing.target_center("body"))
	pose.yaw = atan2(-aim.x, -aim.z)
	pose.pitch = asin(aim.y)
	game.archer.restore_pose(pose)


func _fire_until(done: Callable, frames: int) -> bool:
	Input.action_press("shoot")
	for frame in frames:
		if done.call():
			break
		await physics_frame
	Input.action_release("shoot")
	return bool(done.call()) or _fail("Shooting did not reach the expected campaign state")


func _press_button(text: String) -> bool:
	for button: Button in game.hud.find_children("*", "Button", true, false):
		if button.is_visible_in_tree() and not button.disabled and button.text == text:
			button.grab_focus()
			await _tap(KEY_ENTER)
			return true
	return _fail("Could not find button " + text)


func _tap(key: Key) -> void:
	for down: bool in [true, false]:
		var event := InputEventKey.new()
		event.keycode = key
		event.physical_keycode = key
		event.pressed = down
		root.push_input(event, true)
		await physics_frame
	for frame in 3:
		await physics_frame


func _fail(message: String) -> bool:
	printerr("FAIL: ", message)
	quit(1)
	return false
