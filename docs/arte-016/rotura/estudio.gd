extends SceneTree
## godot --path . --script res://docs/arte-016/rotura/estudio.gd -- r1 [frames]
const Clearing := preload("res://scripts/clearing.gd")
const FPS := 24
const SECONDS := 5
var clip: Node3D
var time := 0.0
var playing := true
var recording := false


func _initialize() -> void:
	_setup.call_deferred()


func _setup() -> void:
	var args := OS.get_cmdline_user_args()
	var variant := args[0] if not args.is_empty() else "r1"
	if variant not in ["r1", "r2"]:
		quit(1)
		return
	var world := Clearing.new()
	root.add_child(world)
	world.sync_encounter({"stage": 5, "hp": 1, "max_hp": 1})
	world._knot.hide()
	var camera := Camera3D.new()
	world.add_child(camera)
	camera.fov = 49
	camera.position = Vector3(0, 2.0, 7.0)
	camera.look_at(Vector3(0, 3.65, -5))
	camera.current = true
	clip = load("res://docs/arte-016/rotura/%s/tronco.gd" % variant).new()
	world.add_child(clip)
	clip.position = Vector3(0, 0, -5)
	root.title = "Rotura · " + variant + " · Espacio para pausar · Flechas para avanzar o retroceder"
	if "frames" not in args:
		return
	recording = true
	var folder := ProjectSettings.globalize_path("res://build/qa/rotura016/" + variant)
	DirAccess.make_dir_recursive_absolute(folder)
	for i in FPS * SECONDS:
		clip.call("pose", float(i) / FPS)
		await RenderingServer.frame_post_draw
		var frame := root.get_texture().get_image()
		if frame.save_png(folder.path_join("%03d.png" % i)) != OK:
			quit(1)
			return
	print("PASS: ", variant, " · ", FPS * SECONDS, " frames")
	quit()


func _process(delta: float) -> bool:
	if not clip or recording:
		return false
	if Input.is_action_just_pressed("ui_accept"):
		playing = not playing
	for step in [-1, 1]:
		if Input.is_action_just_pressed("ui_left" if step < 0 else "ui_right"):
			playing = false
			time = fposmod(time + float(step) / FPS, SECONDS)
	if playing:
		time = fposmod(time + delta, SECONDS)
	clip.call("pose", time)
	return false
