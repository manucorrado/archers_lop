extends SubViewportContainer
## Keep the courier visible on the final journal page, even when the player
## was looking away from him. Only render while the gesture is moving.

const Courier := preload("res://scripts/brizno.gd")
const DURATION := 1.12
var actor := Courier.new()
var scene := SubViewport.new()
var elapsed := 0.0

func _ready() -> void:
	name = "BriznoInvitation"
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	custom_minimum_size = Vector2(108, 108)
	size_flags_vertical = Control.SIZE_SHRINK_CENTER
	stretch = true
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	process_mode = Node.PROCESS_MODE_ALWAYS
	scene.own_world_3d = true
	scene.transparent_bg = true
	scene.msaa_3d = Viewport.MSAA_4X
	scene.gui_disable_input = true
	add_child(scene)
	var camera := Camera3D.new()
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.size = 2.26
	camera.position = Vector3(0, 1.54, 4)
	camera.rotation.x = -0.12
	scene.add_child(camera)
	var key := DirectionalLight3D.new()
	key.rotation_degrees = Vector3(-35, 28, 0)
	scene.add_child(key)
	scene.add_child(actor)
	actor.set_process(false)
	_pose(1.0)
	set_process(false)
	scene.render_target_update_mode = SubViewport.UPDATE_ONCE

func celebrate() -> void:
	elapsed = 0.0
	set_process(true)
	scene.render_target_update_mode = SubViewport.UPDATE_ALWAYS

func _process(delta: float) -> void:
	elapsed += delta
	var t := minf(elapsed / DURATION, 1.0)
	_pose(t)
	if t >= 1.0:
		set_process(false)
		scene.render_target_update_mode = SubViewport.UPDATE_ONCE

func _pose(t: float) -> void:
	# Crouch, turn in the air, then absorb the landing on the same baseline.
	var air := clampf((t - 0.15) / 0.69, 0.0, 1.0)
	var height := 4.0 * air * (1.0 - air)
	var dip := sin(PI * clampf(t / 0.15, 0.0, 1.0)) + sin(PI * clampf((t - 0.84) / 0.16, 0.0, 1.0))
	actor.position.y = 0.57 * height
	actor.rotation.y = -0.30 + TAU * smoothstep(0.0, 1.0, air)
	actor.rotation.z = 0.13 * sin(TAU * air)
	actor.scale = Vector3(1.0 + 0.06 * dip, 1.0 - 0.15 * dip, 1.0)
