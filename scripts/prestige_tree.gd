extends Control
## The three branches of Brizno's tree can be reassigned before committing a lap.
signal chosen(id: String)

const RINGS := preload("res://assets/anillos_brizno.svg")
const INK := Color("#163f34")
const PAPER := Color("#fff9e9")
const GOLD := Color("#af7024")
const DIM := Color("#706e61")
const HEIGHT := 366.0
const ART_WIDTH := HEIGHT * 450.0 / 480.0

var leaves: Array[Button] = []
var face: Font


func build(effects: Dictionary, allocation: Array, available: int, price: int,
		english: bool, font: Font, focus_id: String) -> void:
	face = font
	custom_minimum_size = Vector2(740, HEIGHT)
	for id: String in effects:
		var active := id in allocation
		var locked := not active and available < price
		var button := Button.new()
		button.name = id
		button.text = effects[id]
		button.alignment = HORIZONTAL_ALIGNMENT_LEFT
		button.disabled = locked
		var hint := ("Selected. Press to refund" if english else "Elegida. Pulsá para devolver") if active else (
			("Need medals" if english else "Faltan medallas") if locked else ("Available" if english else "Disponible"))
		button.accessibility_name = "%s · %s · %d %s" % [button.text, hint, price, "medals" if english else "medallas"]
		button.tooltip_text = button.accessibility_name
		button.add_theme_font_override("font", font)
		button.add_theme_font_size_override("font_size", 22)
		for state: String in ["normal", "hover", "pressed", "disabled", "focus"]:
			var box := StyleBoxFlat.new()
			box.bg_color = INK if active else PAPER
			box.border_color = INK if active else Color("#c4b393")
			box.set_border_width_all(1)
			box.set_corner_radius_all(40)
			box.content_margin_left = 88
			box.content_margin_right = 80
			if state == "hover" or state == "pressed":
				box.bg_color = Color("#285e49") if active else Color("#f9e8c1")
			if state == "focus":
				box.draw_center = false
				box.border_color = GOLD
				box.set_expand_margin_all(4)
				box.set_border_width_all(2)
			button.add_theme_stylebox_override(state, box)
			var key := "font_color" if state == "normal" else "font_" + state + "_color"
			button.add_theme_color_override(key, DIM if locked else (PAPER if active else INK))
		button.pressed.connect(chosen.emit.bind(id))
		add_child(button)
		leaves.append(button)
		var art := Control.new()
		art.mouse_filter = MOUSE_FILTER_IGNORE
		button.add_child(art)
		art.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
		art.draw.connect(_draw_node.bind(art, id, active, locked, price))
		if id == focus_id and not locked:
			button.grab_focus()
	if not leaves.any(func(b: Button): return b.has_focus()):
		for button in leaves:
			if not button.disabled:
				button.grab_focus()
				break
	resized.connect(_layout)
	_layout()


func _draw_node(canvas: Control, id: String, active: bool, locked: bool, price: int) -> void:
	var ink := DIM if locked else INK
	var p := Vector2(39, 39)
	canvas.draw_circle(p, 31, PAPER, true, -1, true)
	canvas.draw_arc(p, 30, 0, TAU, 64, GOLD if active else ink, 2, true)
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
	var badge := Vector2(canvas.size.x - 56, 39)
	if active:
		canvas.draw_polyline([badge + Vector2(-9, 0), badge + Vector2(-2, 7), badge + Vector2(12, -9)], PAPER, 3.5, true)
	else:
		var metal := DIM if locked else GOLD
		canvas.draw_circle(badge, 10, metal, true, -1, true)
		canvas.draw_arc(badge, 6, 0, TAU, 32, PAPER, 1, true)
		canvas.draw_string(face, badge + Vector2(16, 7), str(price), HORIZONTAL_ALIGNMENT_LEFT, -1, 21, ink)


func _layout() -> void:
	var start := roundf(ART_WIDTH - 18)
	for i in leaves.size():
		leaves[i].position = Vector2(start, HEIGHT * (i + 0.5) / leaves.size() - 39)
		leaves[i].size = Vector2(size.x - start - 8, 78)


func _draw() -> void:
	draw_texture_rect(RINGS, Rect2(0, 0, ART_WIDTH, HEIGHT), false)
	draw_string(face, Vector2(50, 261), "Brizno", HORIZONTAL_ALIGNMENT_CENTER, 100, 19, INK)
