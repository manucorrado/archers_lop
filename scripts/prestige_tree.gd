extends Control
## The three branches of Brizno's tree can be reassigned before committing a lap.
signal chosen(id: String)

const Journal := preload("res://scripts/field_journal.gd")
const GLASS := preload("res://assets/vidriera_alba.svg")
const SEALS := preload("res://assets/vidriera_sellos.svg")
const INK := Color("#214650")
const PAPER := Color("#fffef9")
const GOLD := Color("#af741c")
const DIM := Color("#586971")
# Coordinates in the glass illustration, relative to its 1120 × 500 central scene.
const ROOT := Vector2(560, 375)
const TIPS := {"damage": Vector2(205, 180), "rate": Vector2(560, 75), "sap": Vector2(915, 180)}
const BUTTON_SIZE := Vector2(320, 224)
const MEDAL := Rect2(720, 0, 240, 240)
const ROSETTE := Rect2(480, 0, 240, 240)
const PORTRAIT := Rect2(0, 0, 480, 480)

var leaves: Array[Button] = []
var selected: Array = []
var face: Font


func build(effects: Dictionary, allocation: Array, available: int, price: int,
		english: bool, font: Font, focus_id: String, preview := false) -> void:
	face = font
	selected = allocation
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
		# The label and price are already visible. Keep long status text for screen readers.
		if active and not preview:
			button.tooltip_text = "Refund" if english else "Devolver"
		button.add_theme_font_override("font", font)
		button.add_theme_font_size_override("font_size", 26)
		button.add_theme_color_override("font_focus_color", INK)
		button.add_theme_color_override("font_outline_color", PAPER)
		button.add_theme_constant_override("outline_size", 7)
		var clear := StyleBoxEmpty.new()
		clear.content_margin_top = 4
		clear.content_margin_bottom = 178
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


static func _glyph(id: String) -> Rect2:
	return Rect2(480 + ["damage", "rate", "sap"].find(id) * 160, 240, 160, 240)


static func perk_icon(id: String) -> TextureRect:
	var icon := medal_icon()
	var atlas := icon.texture as AtlasTexture
	atlas.region = _glyph(id).grow_individual(-17, -48, -17, -64)
	icon.self_modulate = INK
	icon.custom_minimum_size = Vector2(42, 48)
	return icon


func _draw_node(canvas: Control, button: Button, id: String, price: int) -> void:
	var active := id in selected
	var ink := DIM if button.disabled else INK
	var p := Vector2(BUTTON_SIZE.x / 2, 117)
	if button.has_focus() or (button.is_hovered() and not button.disabled):
		canvas.draw_arc(p, 72, 0, TAU, 96, GOLD if button.has_focus() else INK, 3, true)
	canvas.draw_texture_rect_region(SEALS, Rect2(p - Vector2(68, 68), Vector2(136, 136)), ROSETTE)
	if button.disabled:
		canvas.draw_circle(p, 66, Color("#f7f8f6aa"), true, -1, true)
	if active:
		canvas.draw_circle(p, 49, INK, true, -1, true)
		canvas.draw_arc(p, 66, 0, TAU, 96, GOLD, 3, true)
	canvas.draw_texture_rect_region(SEALS, Rect2(p - Vector2(44, 66), Vector2(88, 132)), _glyph(id),
		PAPER if active else ink)
	var badge := p + Vector2(0, 62)
	if active:
		canvas.draw_circle(badge, 17, PAPER, true, -1, true)
		canvas.draw_circle(badge, 15, INK, true, -1, true)
		canvas.draw_polyline([badge + Vector2(-7, 0), badge + Vector2(-2, 5), badge + Vector2(8, -6)], PAPER, 2.5, true)
	else:
		var plaque := Journal.box(PAPER, Color("#bca46e"), 0, 0, 16)
		canvas.draw_style_box(plaque, Rect2(badge - Vector2(31, 16), Vector2(62, 32)))
		canvas.draw_texture_rect_region(SEALS, Rect2(badge - Vector2(21, 13), Vector2(26, 26)), MEDAL)
		canvas.draw_string(face, badge + Vector2(8, 7), str(price), HORIZONTAL_ALIGNMENT_LEFT, -1, 21, ink)


func _origin() -> Vector2:
	# The game expands its 1280 × 720 design canvas on wider or taller screens.
	return (size * 0.5).round() - Vector2(560, 240)


func _layout() -> void:
	for button in leaves:
		button.position = _origin() + Vector2(TIPS[String(button.name)]) - Vector2(BUTTON_SIZE.x / 2, 117)
		button.size = BUTTON_SIZE
	queue_redraw()


func _branch(path: PackedVector2Array, active: bool) -> void:
	draw_polyline(path, Color("#789898"), 14, true)
	draw_polyline(path, PAPER, 11, true)
	draw_polyline(path, GOLD if active else Color("#bcaa79"), 5 if active else 2, true)


func _draw() -> void:
	# Keep the growth rings centred on the messenger even on ultrawide displays.
	var centre := _origin() + ROOT
	var piece := GLASS.get_size()
	var pivot := ROOT + Vector2(400, 290)
	var fill := maxf(1.0, maxf(size.x / piece.x, maxf(centre.y / pivot.y, (size.y - centre.y) / (piece.y - pivot.y))))
	draw_texture_rect(GLASS, Rect2(centre - pivot * fill, piece * fill), false)
	draw_set_transform(_origin())
	_branch([ROOT, TIPS.rate], "rate" in selected)
	for id: String in ["damage", "sap"]:
		var side := -1 if id == "damage" else 1
		var path := PackedVector2Array()
		for i in 41:
			path.append(ROOT.bezier_interpolate(ROOT + Vector2(155 * side, -6),
				TIPS[id] - Vector2(145 * side, 0), TIPS[id], i / 40.0))
		_branch(path, id in selected)
	draw_texture_rect_region(SEALS, Rect2(ROOT - Vector2(96, 96), Vector2(192, 192)), PORTRAIT)
