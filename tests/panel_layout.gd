extends SceneTree
## Run with a graphics driver and -- --capture for a matching pair of screenshots.

const Game := preload("res://scripts/game.gd")
var game: Game
var failed := false

func _initialize() -> void:
	var qa := OS.get_environment("ARCHER_QA_DIR").replace("\\", "/")
	if qa.is_empty() or not OS.get_user_data_dir().begins_with(qa + "/"):
		printerr("Use an isolated player profile")
		quit(1)
		return
	_run.call_deferred()

func _check(ok: bool, message: String) -> void:
	if not ok:
		printerr("FAIL: ", message)
		failed = true

func _settle() -> void:
	for i in 4:
		await process_frame

func _capture(id: String) -> void:
	if "--capture" not in OS.get_cmdline_user_args():
		return
	await RenderingServer.frame_post_draw
	var frame := root.get_texture().get_image()
	var path := OS.get_environment("ARCHER_QA_DIR").path_join(id + ".png")
	_check(frame.save_png(path) == OK, "Save " + path)

func _wallet() -> void:
	var hud := game.hud
	game.run = Game.Run.new()
	game.run.hits = 1
	game.run.sap = 999
	game.run.buy("damage")
	game.run.buy("workshop")
	game.run.sap = 999
	game.run.arrows = 12
	game._sync()
	await _settle()
	var purse := hud.hud.find_child("SapBalance", true, false) as PanelContainer
	var before := purse.get_global_rect()
	var icon := hud.sap_drop.global_position
	_check(hud.guide_panel.visible and hud.guide_bundle.visible and hud.guide_panel.position.x == 30
			and hud.guide_panel.get_global_rect().end.x < hud.sight.get_global_rect().position.x,
			"Compact bundle prompt leaves the center clear")
	await _capture("saldo-999")
	for amount in [1_000, 1_003, 9_999_999_999]:
		hud.show_sap_earned(amount - game.run.sap)
		game.run.sap = amount
		game._sync()
		await _settle()
		_check(purse.get_global_rect() == before and hud.sap_drop.global_position == icon,
			"Balance and drop must stay anchored at " + str(amount))
		_check(hud.sap_text.get_global_rect().end.x < hud.sap_gain.global_position.x,
			"Balance leaves space for the gain")
		if amount == 1_000:
			await _capture("saldo-1000")
	_check(hud.sap_gain.visible and hud.grouped_sap == 9_999_999_000, "Coalesce successive pickups")
	game.run.collected = 1
	game._sync()
	_check(not hud.guide_bundle.visible, "Picking up arrows clears the bundle prompt")
	hud._process(0.6)
	await _settle()
	_check(purse.get_global_rect() == before and not hud.sap_gain.visible, "Stable after the increment disappears")

func _measure() -> void:
	var detail := game.hud.upgrade_detail
	var socket: Rect2 = game.hud.offer_controls.damage.get_rect()
	var now := detail.get_rect()
	await _settle()
	var final := detail.get_rect()
	_check(now == final, "The first layout already uses the wrapped lines %s to %s" % [now, final])
	_check(absf(final.get_center().y - socket.get_center().y) <= 1, "The detail stays centered on the socket")
	_check(final.size.x == 282 and absf(final.size.y - detail.get_combined_minimum_size().y) <= 1,
		"The detail height follows the content %s vs %s" % [final.size, detail.get_combined_minimum_size()])

func _purchases(zoom: float) -> void:
	game.run = Game.Run.new()
	game.run.sap = 100
	game.run.buy("damage")
	game.run.buy("damage")
	game.run.sap = 17
	game._set_view("shop")
	await _settle()
	var hud := game.hud
	var map := hud.upgrade_map
	map._zoom_at(zoom, map.buttons.damage.get_rect().get_center())
	map._set_inspection("damage")
	await _measure()
	if zoom == 4:
		await _capture("nivel-2")
	hud.offer_controls.damage.pressed.emit()
	_check(game.run.sap == 3 and game.run.damage_rank == 3 and hud.upgrade_detail.requirement.visible,
		"Buying rank 3 reveals the shortfall for rank 4")
	await _measure()
	if zoom == 4:
		await _capture("nivel-3")
	map._set_inspection("workshop")
	await _settle()
	map._set_inspection("damage")
	await _measure()
	game.run.sap = 1_000_000
	game._sync()
	hud.offer_controls.refund.pressed.emit()
	for i in 7:
		hud.offer_controls.damage.pressed.emit()
	await _measure()
	_check(game.run.damage_rank == 10, "Reached the maximum")
	game._change_upgrade("damage", true)
	await _measure()
	_check(game.run.damage_rank == 9, "Refunded from maximum")

func _run() -> void:
	change_scene_to_file("res://main.tscn")
	await scene_changed
	game = current_scene
	game._start_campaign()
	game.set_physics_process(false)
	await _wallet()
	await _purchases(1.0)
	await _purchases(4.0)
	if "--capture" not in OS.get_cmdline_user_args():
		game.hud._switch_language()
		game._set_view("play")
		await _wallet()
		await _purchases(1.0)
		await _purchases(4.0)
	for id: String in game.run.TREE:
		game.run.ranks[id] = game.run.TREE[id].costs.size()
	for style in ["walnut", "linen"]:
		game.hud.options.atlas_style = style
		game._set_view("shop")
		await _settle()
		_check(game.hud.upgrade_map._show_drawing, "Reopen the completed " + style + " atlas")
		await _capture(style)
		var map := game.hud.upgrade_map
		map._zoom_at(2, map.size / 2)
		var large: Vector4 = map._grain.get_shader_parameter("bow_rect")
		map.size -= Vector2(50, 90)
		var small: Vector4 = map._grain.get_shader_parameter("bow_rect")
		_check(large.z > small.z and small.z > 0, "Resize scales the completed " + style + " illustration")
		map._collection.pressed.emit()
		_check(not map._show_drawing and map.buttons.damage.visible, "Inspect upgrades on " + style)
		map._collection.pressed.emit()
		_check(map._show_drawing and is_equal_approx(map.zoom, 1.0), "Return to the fitted " + style + " illustration")
	await preload("res://tests/stop_test_audio.gd").drain(game)
	if not failed:
		print("PASS: fixed balance, immediate detail sizing, repeated upgrades and both complete atlas finishes.")
	quit(1 if failed else 0)
