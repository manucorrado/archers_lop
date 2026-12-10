extends Control
## The three branches of Brizno's tree can be reassigned before committing a lap.
signal chosen(id: String)

const GLASS := preload("res://assets/vidriera_alba.svg")
const SEALS := preload("res://assets/vidriera_sellos.svg")
const INK := Color("#214650")
const PAPER := Color("#fffef9")
const GOLD := Color("#af741c")
const DIM := Color("#586971")
# Coordinates in the glass illustration, relative to its 1120 × 500 central scene.
const ROOT := Vector2(560, 375)
const TIPS := {"damage": Vector2(205, 180), "rate": Vector2(560, 84), "sap": Vector2(915, 180)}
const BUTTON_SIZE := Vector2(320, 224)
const MEDAL := Rect2(720, 0, 240, 240)
const ROSETTE := Rect2(480, 0, 240, 240)
const PORTRAIT := Rect2(0, 0, 480, 480)

var leaves: Array[Button] = []
var selected: Array = []
var face: Font
var chosen_text := ""


func build(effects: Dictionary, allocation: Array, available: int, price: int,
		english: bool, font: Font, focus_id: String, preview := false) -> void:
	face = font
	selected = allocation
	chosen_text = "Selected" if english else "Elegida"
	set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	for id: String in effects:
		var active := id in allocation
		var locked := preview or (not active and available < price)
		var button := Button.new()
		button.name = id
		button.text = effects[id]
		button.disabled = locked
		button.mouse_default_cursor_shape = CURSOR_ARROW if locked else CURSOR_POINTING_HAND
		var hint := ("Selected. Press to refund" if english else "Elegida. Pulsá para devolver") if active else (
			("Need medals" if english else "Faltan medallas") if locked else ("Available" if english else "Disponible"))
		if preview:
			hint = ("Active" if english else "Activa") if active else ("Choose on reset" if english else "Elegí al reiniciar")
		button.accessibility_name = "%s · %s · %d %s" % [button.text, hint, price, "medals" if english else "medallas"]
		button.tooltip_text = button.accessibility_name
		button.add_theme_font_override("font", font)
		button.add_theme_font_size_override("font_size", 26)
		button.add_theme_color_override("font_focus_color", INK)
		button.add_theme_color_override("font_outline_color", PAPER)
		button.add_theme_constant_override("outline_size", 7)
		var clear := StyleBoxEmpty.new()
		clear.content_margin_top = 143
		clear.content_margin_bottom = 37
		for state: String in ["normal", "hover", "pressed", "disabled"]:
			button.add_theme_stylebox_override(state, clear)
			var key := "font_color" if state == "normal" else "font_" + state + "_color"
			button.add_theme_color_override(key, DIM if locked else INK)
		button.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
		button.pressed.connect(chosen.emit.bind(id))
		add_child(button)
		leaves.append(button)
		var art := Control.new()
		art.mouse_filter = MOUSE_FILTER_IGNORE
		button.add_child(art)
		art.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
		art.draw.connect(_draw_node.bind(art, button, id, price))
		for change: Signal in [button.focus_entered, button.focus_exited, button.mouse_entered, button.mouse_exited]:
			change.connect(art.queue_redraw)
		if id == focus_id and not locked:
			button.grab_focus()
	if not leaves.any(func(b: Button): return b.has_focus()):
		for button in leaves:
			if not button.disabled:
				button.grab_focus()
				break
	resized.connect(_layout)
	_layout()


static func medal_icon() -> TextureRect:
	var atlas := AtlasTexture.new()
	atlas.atlas = SEALS
	atlas.region = MEDAL
	var icon := TextureRect.new()
	icon.texture = atlas
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.custom_minimum_size = Vector2(34, 34)
	icon.mouse_filter = MOUSE_FILTER_IGNORE
	return icon


func _draw_node(canvas: Control, button: Button, id: String, price: int) -> void:
	var active := id in selected
	var ink := DIM if button.disabled else INK
	var p := Vector2(BUTTON_SIZE.x / 2, 72)
	if button.has_focus() or (button.is_hovered() and not button.disabled):
		canvas.draw_arc(p, 72, 0, TAU, 96, GOLD if button.has_focus() else INK, 3, true)
	canvas.draw_texture_rect_region(SEALS, Rect2(p - Vector2(68, 68), Vector2(136, 136)), ROSETTE)
	if button.disabled:
		canvas.draw_circle(p, 66, Color("#f7f8f6aa"), true, -1, true)
	if active:
		canvas.draw_circle(p, 49, INK, true, -1, true)
		canvas.draw_arc(p, 66, 0, TAU, 96, GOLD, 3, true)
	var glyph := Rect2(480 + ["damage", "rate", "sap"].find(id) * 160, 240, 160, 240)
	canvas.draw_texture_rect_region(SEALS, Rect2(p - Vector2(44, 66), Vector2(88, 132)), glyph,
		PAPER if active else ink)
	var badge := Vector2(BUTTON_SIZE.x / 2, 201)
	if active:
		var width := face.get_string_size(chosen_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x
		badge.x -= (width + 24) / 2
		canvas.draw_polyline([badge + Vector2(1, 0), badge + Vector2(7, 6), badge + Vector2(17, -7)], INK, 3, true)
		canvas.draw_string(face, badge + Vector2(24, 7), chosen_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 20, INK)
	else:
		canvas.draw_texture_rect_region(SEALS, Rect2(badge - Vector2(21, 13), Vector2(26, 26)), MEDAL)
		canvas.draw_string(face, badge + Vector2(8, 7), str(price), HORIZONTAL_ALIGNMENT_LEFT, -1, 21, ink)


func _origin() -> Vector2:
	# The game expands its 1280 × 720 design canvas on wider or taller screens.
	return (size * 0.5).round() - Vector2(560, 240)


func _layout() -> void:
	for button in leaves:
		button.position = _origin() + Vector2(TIPS[String(button.name)]) - Vector2(BUTTON_SIZE.x / 2, 72)
		button.size = BUTTON_SIZE
	queue_redraw()


func _branch(path: PackedVector2Array, active: bool) -> void:
	draw_polyline(path, Color("#6a858b"), 18, true)
	draw_polyline(path, PAPER, 15, true)
	draw_polyline(path, GOLD if active else Color("#bcaa79"), 6 if active else 2, true)


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), PAPER)
	draw_set_transform(_origin())
	draw_texture(GLASS, Vector2(-400, -290))
	# Leave a gap in the middle stem for the rate caption and its medal.
	_branch([ROOT, Vector2(560, 248)], "rate" in selected)
	for id: String in ["damage", "sap"]:
		var side := -1 if id == "damage" else 1
		_branch([ROOT, ROOT + Vector2(side * 151, -64), ROOT + Vector2(side * 217, -158), TIPS[id]], id in selected)
	draw_texture_rect_region(SEALS, Rect2(ROOT - Vector2(96, 96), Vector2(192, 192)), PORTRAIT)
	draw_string(face, Vector2(485, 494), "Brizno", HORIZONTAL_ALIGNMENT_CENTER, 150, 23, INK)
