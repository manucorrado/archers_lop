extends CanvasLayer

const PracticeGame := preload("res://practice/practice_game.gd")
const ScenarioCodec := preload("res://practice/scenario_codec.gd")
const Journal := preload("res://scripts/field_journal.gd")
const Interface := preload("res://scripts/interface.gd")
const Paths := preload("res://scripts/upgrade_paths.gd")
const Amount := preload("res://scripts/amount_format.gd")
const Run := preload("res://scripts/run.gd")
const SaveData := preload("res://scripts/save_data.gd")
const CAPTURE_SLOTS := ["user://practice/capture-a.save", "user://practice/capture-b.save"]
const ROUTES := {
	"Taller": "res://practice/scenarios/taller.json",
	"Daño": "res://practice/scenarios/dano.json",
}

var game := PracticeGame.new()
var panel := ColorRect.new()
var game_hint := Label.new()
var summary := Label.new()
var measurements := Label.new()
var status := Label.new()
var stage_choice := OptionButton.new()
var fracture_choice := OptionButton.new()
var upgrade_choice := OptionButton.new()
var upgrade_effect := Label.new()
var search := LineEdit.new()
var rank_value := SpinBox.new()
var sap_value := SpinBox.new()
var arrows_value := SpinBox.new()
var speed_choice := OptionButton.new()
var restore_button: Button
var apply_rank_button: Button
var play_button: Button

var _route := "Partida nueva"
var _capture: Dictionary = {}
var _speed := 1
var _base_scale := 1.0
var _base_physics := 60
var _base_steps := 8
var _sans := Journal.sans()
var _serif := Journal.serif()
var _columns := BoxContainer.new()


func _ready() -> void:
	_base_scale = Engine.time_scale
	_base_physics = Engine.physics_ticks_per_second
	_base_steps = Engine.max_physics_steps_per_frame
	add_child(game)
	_build_panel()
	_capture = SaveData._latest(CAPTURE_SLOTS).get("campaign", {})
	restore_button.disabled = _capture.is_empty()
	_show_panel(true)


func _exit_tree() -> void:
	Engine.time_scale = _base_scale
	Engine.physics_ticks_per_second = _base_physics
	Engine.max_physics_steps_per_frame = _base_steps


func _build_panel() -> void:
	add_child(panel)
	panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	panel.color = Color("#15241fbd")
	var scroll := ScrollContainer.new()
	panel.add_child(scroll)
	scroll.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	scroll.follow_focus = true
	Journal.scrollbar(scroll)
	var center := CenterContainer.new()
	scroll.add_child(center)
	center.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	center.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var page := Journal.sheet(27, 19, "folio")
	center.add_child(page)
	var content := VBoxContainer.new()
	page.add_child(content)
	content.add_theme_constant_override("separation", 10)
	var head := _row(content)
	_text(head, "Sala de pruebas · " + str(ProjectSettings.get_setting("application/config/version")), 32, _serif).size_flags_horizontal = Control.SIZE_EXPAND_FILL
	play_button = _button(head, "Jugar  ·  F2", _show_panel.bind(false), "confirm")
	play_button.name = "Jugar"
	_format_label(content, summary, 17, _sans)
	summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	content.add_child(HSeparator.new())
	content.add_child(_columns)
	scroll.resized.connect(_arrange_columns)
	_arrange_columns()
	var setup := _column(_columns, 390)
	var edits := _column(_columns, 396)

	_text(setup, "Partidas guardadas", 24, _serif)
	var routes := _row(setup)
	for route: String in ROUTES:
		var route_button := _button(routes, "Ruta de " + route.to_lower(), _load_route.bind(route), "action")
		route_button.name = "RutaTaller" if route == "Taller" else "RutaDano"
	_text(setup, "Encuentro", 21, _serif)
	var options := _row(setup)
	options.add_child(stage_choice)
	stage_choice.name = "Arbol"
	stage_choice.accessibility_name = "Árbol del encuentro"
	for n in range(1, Run.HEALTH.size() + 1):
		stage_choice.add_item("Árbol %d" % n, n)
	options.add_child(fracture_choice)
	fracture_choice.accessibility_name = "Rotura al preparar el árbol"
	fracture_choice.add_item("Alternar roturas", 0)
	fracture_choice.add_item("R1 · Apertura en V", 1)
	fracture_choice.add_item("R2 · Corte diagonal", 2)
	_button(setup, "Ir al árbol", _jump_to_stage).name = "IrAlArbol"
	_text(setup, "Punto de comparación", 21, _serif)
	var snapshot := _row(setup)
	_button(snapshot, "Capturar", _capture_current).name = "Capturar"
	restore_button = _button(snapshot, "Restaurar captura", _restore_capture)
	restore_button.name = "RestaurarCaptura"
	restore_button.disabled = true
	_text(setup, "La captura se guarda en tu perfil de práctica.", 15, _sans)
	var timing := _row(setup)
	_text(timing, "Velocidad", 18, _serif)
	timing.add_child(speed_choice)
	speed_choice.name = "Velocidad"
	speed_choice.accessibility_name = "Velocidad del juego"
	speed_choice.add_item("×1", 1)
	speed_choice.add_item("×10", 10)
	speed_choice.item_selected.connect(func(index: int): _set_speed(speed_choice.get_item_id(index)))

	_text(edits, "Recursos", 24, _serif)
	var resources := _row(edits)
	_spin_field(resources, "Savia", sap_value, 9007199254740991)
	_spin_field(resources, "Flechas del carcaj", arrows_value, game.run.capacity())
	sap_value.name = "Savia"
	arrows_value.name = "Flechas"
	_button(resources, "Aplicar", _apply_resources).name = "AplicarRecursos"
	_text(edits, "Mejoras", 21, _serif)
	edits.add_child(search)
	search.name = "BuscarMejora"
	search.placeholder_text = "Buscar por nombre o identificador"
	search.accessibility_name = "Buscar mejora"
	search.text_changed.connect(_populate_upgrades)
	var upgrade := _row(edits)
	upgrade.add_child(upgrade_choice)
	upgrade_choice.name = "Mejora"
	upgrade_choice.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	upgrade_choice.fit_to_longest_item = false
	upgrade_choice.accessibility_name = "Mejora"
	upgrade_choice.item_selected.connect(_select_upgrade)
	_spin_field(upgrade, "Nivel", rank_value, 1)
	rank_value.name = "Nivel"
	apply_rank_button = _button(upgrade, "Fijar nivel", _apply_rank)
	apply_rank_button.name = "FijarNivel"
	_format_label(edits, upgrade_effect, 15, _sans)
	upgrade_effect.custom_minimum_size.y = 55
	upgrade_effect.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	var dependencies := _text(edits, "Al subir se añaden los requisitos. Al bajar se retiran las compras que dependen del nivel.", 14, _sans)
	dependencies.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	content.add_child(HSeparator.new())
	_format_label(content, measurements, 16, _sans)
	measurements.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_format_label(content, status, 15, _sans)
	status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	status.text = "Elegí una ruta para cargarla o jugá desde el primer árbol."
	status.add_theme_color_override("font_color", Journal.ACCENT)
	_populate_upgrades("")

	add_child(game_hint)
	game_hint.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	game_hint.grow_horizontal = Control.GROW_DIRECTION_BOTH
	game_hint.offset_top = 9
	game_hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	game_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	game_hint.add_theme_stylebox_override("normal", Journal.box(Color("#273c31e8"), Journal.RULE, 10, 3))
	game_hint.add_theme_font_override("font", _sans)
	game_hint.add_theme_color_override("font_color", Journal.PAPER)


func _row(parent: Control, spacing := 9) -> HBoxContainer:
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_BEGIN
	row.add_theme_constant_override("separation", spacing)
	parent.add_child(row)
	return row


func _arrange_columns() -> void:
	_columns.vertical = get_viewport().get_visible_rect().size.x < 900
	_columns.add_theme_constant_override("separation", 16 if _columns.vertical else 28)


func _column(parent: Control, width: int) -> VBoxContainer:
	var column := VBoxContainer.new()
	column.custom_minimum_size.x = width
	column.add_theme_constant_override("separation", 8)
	parent.add_child(column)
	return column


func _format_label(parent: Control, label: Label, pixels: int, font: Font) -> void:
	parent.add_child(label)
	label.add_theme_font_override("font", font)
	label.add_theme_font_size_override("font_size", pixels)
	label.add_theme_color_override("font_color", Journal.INK)


func _text(parent: Control, caption: String, pixels: int, font: Font) -> Label:
	var label := Label.new()
	label.text = caption
	_format_label(parent, label, pixels, font)
	return label


func _button(parent: Control, caption: String, action: Callable, kind := "tab") -> Button:
	var button := Button.new()
	button.text = caption
	parent.add_child(button)
	Journal.style_entry(button, _sans, kind)
	button.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	button.pressed.connect(action)
	return button


func _spin_field(parent: Control, title: String, spin: SpinBox, limit: int) -> void:
	var field := VBoxContainer.new()
	parent.add_child(field)
	_text(field, title, 14, _sans)
	field.add_child(spin)
	spin.accessibility_name = title
	spin.max_value = limit
	spin.step = 1
	spin.rounded = true


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.keycode == KEY_F2 and event.pressed and not event.echo:
		get_viewport().set_input_as_handled()
		_show_panel(not panel.visible)


func _show_panel(open: bool) -> void:
	game.show_practice_panel(open)
	panel.visible = open
	game_hint.visible = not open
	if open:
		_refresh()
		play_button.grab_focus()
	else:
		get_viewport().gui_release_focus()
		game_hint.text = "F2  ·  Sala de pruebas     ×%d" % _speed


func _set_speed(speed: int) -> void:
	_speed = speed
	# Keep each simulated physics tick the same length at either speed.
	Engine.physics_ticks_per_second = _base_physics * speed
	Engine.max_physics_steps_per_frame = _base_steps * speed
	Engine.time_scale = _base_scale * speed
	speed_choice.select(speed_choice.get_item_index(speed))


func _refresh() -> void:
	var run := game.run
	summary.text = "%s   ·   Árbol %d   ·   R%d   ·   Semilla %d" % [_route, run.stage, run.fracture_variant(), run.run_seed]
	measurements.text = "Vida %s / %s     ·     %d daño por flecha     ·     %.2f flechas/s producidas     ·     %.1f s de juego" % [
		Amount.short(run.hp), Amount.short(run.max_hp()), run.damage(), run.production_rate() if run.workshop else 0.0, run.elapsed]
	stage_choice.select(stage_choice.get_item_index(run.stage))
	sap_value.value = run.sap
	arrows_value.max_value = run.capacity()
	arrows_value.value = run.arrows
	_select_upgrade(upgrade_choice.selected)


func _load_route(route: String) -> void:
	var snapshot := ScenarioCodec.read(ROUTES[route])
	if snapshot.is_empty() or not game.apply_snapshot(snapshot):
		status.text = "No se pudo leer la partida guardada de " + route.to_lower() + "."
		return
	_route = "Ruta de " + route.to_lower()
	_refresh()
	status.text = "Partida cargada. Pulsá Jugar para entrar al claro."


func _jump_to_stage() -> void:
	if game.set_practice_stage(stage_choice.get_selected_id(), fracture_choice.get_selected_id()):
		_refresh()
		status.text = "Encuentro preparado con el árbol a vida completa."
	else:
		status.text = "No se pudo preparar ese encuentro."


func _apply_resources() -> void:
	sap_value.apply()
	arrows_value.apply()
	if game.set_practice_resources(int(sap_value.value), int(arrows_value.value)):
		_refresh()
		status.text = "Savia y flechas actualizadas."
	else:
		status.text = "Revisá la cantidad de savia y la capacidad del carcaj."


func _populate_upgrades(query: String) -> void:
	var previous := _selected_upgrade()
	var select_index := 0
	upgrade_choice.clear()
	for id: String in Run.TREE:
		var entry: Array = Interface.UPGRADES[Paths.family(id)]
		var title: String = entry[0]
		if id.contains("_step_"):
			title += " " + id.right(2)
		if not query.is_empty() and not title.containsn(query) and not id.containsn(query):
			continue
		var index := upgrade_choice.item_count
		upgrade_choice.add_item(title)
		upgrade_choice.set_item_metadata(index, id)
		upgrade_choice.set_item_tooltip(index, id)
		if id == previous:
			select_index = index
	if upgrade_choice.item_count > 0:
		upgrade_choice.select(select_index)
	_select_upgrade(upgrade_choice.selected)


func _selected_upgrade() -> String:
	if upgrade_choice.selected < 0:
		return ""
	return upgrade_choice.get_item_metadata(upgrade_choice.selected)


func _select_upgrade(index: int) -> void:
	apply_rank_button.disabled = index < 0
	rank_value.editable = index >= 0
	if index < 0:
		upgrade_effect.text = "Ninguna mejora coincide con la búsqueda."
		return
	var id := _selected_upgrade()
	rank_value.max_value = Run.TREE[id].costs.size()
	rank_value.value = game.run.rank_of(id)
	upgrade_effect.text = Interface.UPGRADES[Paths.family(id)][2]


func _apply_rank() -> void:
	rank_value.apply()
	if game.set_practice_rank(_selected_upgrade(), int(rank_value.value)):
		_refresh()
		status.text = "Nivel y requisitos actualizados."
	else:
		status.text = "No se pudo aplicar ese nivel."


func _capture_current() -> void:
	var snapshot := game.capture_snapshot(_route)
	snapshot["practice_speed"] = _speed
	if not SaveData._store(snapshot, CAPTURE_SLOTS):
		status.text = "No se pudo guardar la captura."
		return
	_capture = snapshot
	restore_button.disabled = false
	status.text = "Captura guardada de %s en el árbol %d." % [_route, game.run.stage]


func _restore_capture() -> void:
	if _capture.is_empty() or not game.apply_snapshot(_capture):
		status.text = "No se pudo restaurar la captura."
		return
	_route = _capture.label
	_set_speed(10 if _capture.get("practice_speed", 1) == 10 else 1)
	_refresh()
	status.text = "Captura restaurada."
