extends Control
## A shared root and one independently refundable branch per permanent effect.
signal chosen(id: String)

const GREEN := Color("#123d39")
const JADE := Color("#9ae1be")
const IVORY := Color("#fff5dc")
const GOLD := Color("#f3c270")
const DIM := Color("#9ebcb2")

var leaves: Array[Button] = []
var selected: Array = []
var root_title := ""
var face: Font


func build(effects: Dictionary, allocation: Array, available: int, price: int,
		english: bool, font: Font, focus_id: String) -> void:
	face = font
	selected = allocation.duplicate()
	root_title = "Brizno"
	custom_minimum_size = Vector2(654, 232)
	for id: String in effects:
		var active := id in selected
		var locked := not active and available < price
		var button := Button.new()
		button.name = id
		button.text = effects[id]
		button.disabled = locked
		var hint := ("Selected" if english else "Elegida") if active else (
			("Need medals" if english else "Faltan medallas") if locked else ("Available" if english else "Disponible"))
		button.accessibility_name = "%s · %s · %d %s" % [button.text, hint, price, "medals" if english else "medallas"]
		button.tooltip_text = button.accessibility_name
		button.add_theme_font_override("font", font)
		button.add_theme_font_size_override("font_size", 18)
		for state in ["normal", "hover", "pressed", "disabled", "focus"]:
			var box := StyleBoxFlat.new()
			box.bg_color = Color("#205347") if active else Color("#163631")
			box.border_color = GOLD if active else DIM
			box.set_border_width_all(2 if active else 1)
			box.set_corner_radius_all(12)
			box.content_margin_top = 27
			box.content_margin_bottom = 23
			if state == "hover" or state == "pressed":
				box.bg_color = Color("#286052")
			if state == "focus":
				box.draw_center = false
				box.border_color = IVORY
				box.set_expand_margin_all(4)
				box.set_border_width_all(2)
			button.add_theme_stylebox_override(state, box)
			button.add_theme_color_override("font_" + ("color" if state == "normal" else state + "_color"), DIM if locked else IVORY)
		button.pressed.connect(chosen.emit.bind(id))
		add_child(button)
		leaves.append(button)
		var status := Label.new()
		status.text = hint
		status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		status.add_theme_font_override("font", font)
		status.add_theme_font_size_override("font_size", 15)
		status.add_theme_color_override("font_color", GOLD if active else DIM)
		status.mouse_filter = MOUSE_FILTER_IGNORE
		button.add_child(status)
		status.set_anchors_and_offsets_preset(PRESET_BOTTOM_WIDE)
		status.offset_top = -27
		var mark := Control.new()
		mark.mouse_filter = MOUSE_FILTER_IGNORE
		button.add_child(mark)
		mark.set_anchors_and_offsets_preset(PRESET_TOP_WIDE)
		mark.draw.connect(_draw_mark.bind(mark, id, GOLD if active else DIM))
		if id == focus_id and not locked:
			button.grab_focus()
	if not leaves.any(func(b: Button): return b.has_focus()):
		for button in leaves:
			if not button.disabled:
				button.grab_focus()
				break
	resized.connect(_layout)
	_layout()


func _draw_mark(canvas: Control, id: String, ink: Color) -> void:
	var p := Vector2(canvas.size.x / 2, 19)
	match id:
		"damage":
			canvas.draw_polyline([p + Vector2(-9, 10), p + Vector2(9, -8), p + Vector2(7, 2)], ink, 2.5, true)
			canvas.draw_line(p + Vector2(9, -8), p + Vector2(-1, -6), ink, 2.5, true)
		"rate":
			for x in [-9, -1, 7]:
				canvas.draw_polyline([p + Vector2(x, -8), p + Vector2(x + 6, 0), p + Vector2(x, 8)], ink, 2.5, true)
		"sap":
			canvas.draw_colored_polygon([p + Vector2(0, -11), p + Vector2(-7, 3), p + Vector2(7, 3)], ink)
			canvas.draw_circle(p + Vector2(0, 3), 7, ink, true, -1, true)


func _layout() -> void:
	var step := (size.x - 22) / leaves.size()
	for i in leaves.size():
		leaves[i].position = Vector2(16 + i * step, 18)
		leaves[i].size = Vector2(step - 10, 88)
	queue_redraw()


func _draw() -> void:
	var panel := StyleBoxFlat.new()
	panel.bg_color = GREEN
	panel.set_corner_radius_all(14)
	draw_style_box(panel, Rect2(Vector2.ZERO, size))
	var stem := Vector2(size.x / 2, 175)
	for button in leaves:
		var end := button.position + Vector2(button.size.x / 2, button.size.y)
		var active := str(button.name) in selected
		var ink := GOLD if active else DIM
		var line := Curve2D.new()
		line.add_point(stem, Vector2.ZERO, Vector2(0, -48))
		line.add_point(end, Vector2(0, 49))
		draw_polyline(line.get_baked_points(), ink, 4 if active else 1.6, true)
		draw_circle(end, 5, ink, true, -1, true)
	draw_circle(stem, 24, GREEN)
	draw_arc(stem, 23, 0, TAU, 64, JADE, 2, true)
	for side in [-1, 1]:
		draw_colored_polygon([stem + Vector2(0, 10), stem + Vector2(side * 15, -9),
			stem + Vector2(side * 5, -5)], JADE)
	draw_string(face, Vector2(0, 219), root_title, HORIZONTAL_ALIGNMENT_CENTER, size.x, 17, IVORY)
