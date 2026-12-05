extends Node

const Encounter := preload("res://practice/semillero/encuentro.gd")
const Journal := preload("res://scripts/field_journal.gd")
const NAMES := {"vaina": "La vaina", "horquilla": "La horquilla"}
const LIGHT := Color("#fff1d2")
const DARK := Color("#28392ff2")
const GOLD := Color("#efbd68")

var encounter := Encounter.new()
var hud := Control.new()
var pause_panel := ColorRect.new()
var health_text := Label.new()
var health_bar := ProgressBar.new()
var mode := "horquilla"
var results := {}
var ended := false
var _title_font := Journal.serif()
var _body_font := Journal.sans()


func _ready() -> void:
	get_window().title = "Semillero fugitivo · El arquero del claro · " + str(ProjectSettings.get_setting("application/config/version"))
	get_window().min_size = Vector2i(800, 450)
	add_child(encounter)
	var overlay := CanvasLayer.new()
	add_child(overlay)
	overlay.add_child(hud)
	hud.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	hud.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_build_hud()
	overlay.add_child(pause_panel)
	pause_panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	pause_panel.color = Color("#13231cc9")
	encounter.health_changed.connect(_health_changed)
	encounter.finished.connect(_finished)
	get_window().focus_exited.connect(_focus_lost)
	if "--vaina" in OS.get_cmdline_user_args():
		mode = "vaina"
	start_round(mode)


func _build_hud() -> void:
	var plate := PanelContainer.new()
	hud.add_child(plate)
	plate.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	plate.offset_left = -158
	plate.offset_right = 158
	plate.offset_top = 18
	plate.add_theme_stylebox_override("panel", Journal.box(DARK, Color("#6f7968"), 15, 8))
	plate.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var lines := VBoxContainer.new()
	plate.add_child(lines)
	var row := HBoxContainer.new()
	lines.add_child(row)
	var name_label := _text(row, "Semillero fugitivo", 22, LIGHT, _title_font)
	name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(health_text)
	_format(health_text, 17, LIGHT, _body_font)
	lines.add_child(health_bar)
	health_bar.show_percentage = false
	health_bar.custom_minimum_size = Vector2(280, 5)
	health_bar.add_theme_stylebox_override("background", Journal.box(Color("#101e17"), Color.TRANSPARENT, 0, 0))
	health_bar.add_theme_stylebox_override("fill", Journal.box(GOLD, Color.TRANSPARENT, 0, 0))
	var reticle := Control.new()
	hud.add_child(reticle)
	reticle.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	reticle.mouse_filter = Control.MOUSE_FILTER_IGNORE
	reticle.draw.connect(func():
		reticle.draw_circle(Vector2.ZERO, 3.2, Color("#17241bd9"), true, -1, true)
		reticle.draw_circle(Vector2.ZERO, 1.7, LIGHT, true, -1, true))
	var footer := PanelContainer.new()
	hud.add_child(footer)
	footer.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_LEFT)
	footer.offset_left = 22
	footer.offset_top = -49
	footer.offset_bottom = -18
	footer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	footer.add_theme_stylebox_override("panel", Journal.box(Color("#223328ca"), Color.TRANSPARENT, 10, 4))
	_text(footer, "Clic · Disparar     WASD · Moverse     Esc · Opciones", 15, LIGHT, _body_font)


func _format(label: Label, pixels: int, color: Color, font: Font) -> void:
	label.add_theme_font_override("font", font)
	label.add_theme_font_size_override("font_size", pixels)
	label.add_theme_color_override("font_color", color)
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE


func _text(parent: Control, caption: String, pixels: int, color: Color, font: Font) -> Label:
	var label := Label.new()
	label.text = caption
	_format(label, pixels, color, font)
	parent.add_child(label)
	return label


func start_round(which: String) -> void:
	if not NAMES.has(which):
		return
	mode = which
	ended = false
	pause_panel.hide()
	hud.show()
	get_viewport().gui_release_focus()
	encounter.start_round(mode)


func _health_changed(value: int, maximum: int) -> void:
	health_bar.max_value = maximum
	health_bar.value = value
	health_text.text = "%d / %d" % [value, maximum]


func _finished(stats: Dictionary) -> void:
	ended = true
	results[mode] = stats.duplicate()
	_open_menu()


func _focus_lost() -> void:
	if not pause_panel.visible and not ended:
		_open_menu()


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode in [KEY_ESCAPE, KEY_F2]:
		get_viewport().set_input_as_handled()
		if not pause_panel.visible:
			_open_menu()
		elif not ended:
			_resume()


func _resume() -> void:
	pause_panel.hide()
	hud.show()
	get_viewport().gui_release_focus()
	encounter.set_playing(true)


func _button(parent: Control, caption: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = caption
	parent.add_child(button)
	Journal.style_entry(button, _body_font, "tab")
	button.pressed.connect(action)
	return button


func _open_menu() -> void:
	encounter.set_playing(false)
	hud.hide()
	for child in pause_panel.get_children():
		pause_panel.remove_child(child)
		child.queue_free()
	pause_panel.show()
	var center := CenterContainer.new()
	pause_panel.add_child(center)
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var sheet := Journal.sheet(28, 20, "folio")
	center.add_child(sheet)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 13)
	sheet.add_child(content)
	_text(content, "Árbol 15     ·     " + str(NAMES[mode]), 16, Journal.ACCENT, _body_font)
	_text(content, "Árbol derribado" if ended else "Encuentro en pausa", 32, Journal.INK, _title_font)
	var records := VBoxContainer.new()
	if not results.is_empty():
		content.add_child(records)
		records.add_theme_constant_override("separation", 6)
		records.hide()
		for variant_name: String in NAMES:
			if not results.has(variant_name):
				continue
			var data: Dictionary = results[variant_name]
			_text(records, "%s   ·   %.1f s   ·   %d sueltas" % [
				NAMES[variant_name], data.time, data.shots], 19, Journal.INK, _body_font)
			_text(records, "Al tronco %d    ·    A brotes %d    ·    Brotes escapados %d" % [
				data.body_hits, data.sprout_hits, data.escaped], 16, Journal.MUTED, _body_font)
			if data.first_sprout_s >= 0:
				_text(records, "Primer acierto a un brote a los %.1f s" % data.first_sprout_s,
					15, Journal.MUTED, _body_font)
	else:
		records.free()
	var buttons := HBoxContainer.new()
	buttons.add_theme_constant_override("separation", 8)
	content.add_child(buttons)
	var first: Button
	if not ended:
		first = _button(buttons, "Seguir jugando", _resume)
	var replay := _button(buttons, "Repetir", start_round.bind(mode))
	var other := "horquilla" if mode == "vaina" else "vaina"
	_button(buttons, "Probar " + str(NAMES[other]).to_lower(), start_round.bind(other))
	if not results.is_empty():
		var details := Button.new()
		details.text = "Ver registro"
		buttons.add_child(details)
		Journal.style_entry(details, _body_font, "tab")
		details.pressed.connect(func():
			records.visible = not records.visible
			details.text = "Ocultar registro" if records.visible else "Ver registro")
	_button(buttons, "Salir", get_tree().quit)
	if not first:
		first = replay
	first.grab_focus()
