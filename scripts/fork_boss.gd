extends Node3D
## Presentation and aiming for the fifteenth tree. The run owns the clock.
const Wave := preload("res://scripts/fork_wave.gd")
const Pods := preload("res://scripts/fork_pods.gd")
const Sprout := preload("res://scripts/fork_sprout.gd")
const RADIUS := 0.41

var pods := Pods.new()
var sprouts: Array[Node3D] = []
var targetable := [false, false]
var current := 0
var recoil := 0.0


func _ready() -> void:
	add_child(pods)
	for i in 2:
		var sprout := Sprout.new()
		add_child(sprout)
		sprouts.append(sprout)


func sync(wave: Wave) -> void:
	var elapsed := wave.time - Wave.FIRST - wave.serial() * Wave.PERIOD
	var warning := smoothstep(Wave.PERIOD - 0.5, Wave.PERIOD, elapsed)
	current = posmod(wave.serial() + (1 if warning > 0 or wave.serial() < 0 else 0), pods.pods.size())
	var opening := 0.0
	for i in 2:
		sprouts[i].visible = wave.active(i)
		var age := wave.age(i)
		targetable[i] = sprouts[i].visible and age >= Wave.DETACHED
		if wave.serial() >= 0 and age >= 0:
			opening = maxf(opening, 1.0 - smoothstep(0.04, 0.53, age))
		if sprouts[i].visible:
			sprouts[i].launch(age, -1 if i == 0 else 1, pods.point(current))
	pods.pose(current, warning, opening, recoil)


func intercept(origin: Vector3, endpoint: Vector3) -> Dictionary:
	# The existing ray already stops at the first wall, trunk or other target.
	var result := {}
	for i in sprouts.size():
		if not targetable[i]:
			continue
		var sprout := sprouts[i]
		var hit := Geometry3D.segment_intersects_sphere(origin, endpoint, sprout.global_position, RADIUS * sprout.scale.x)
		if not hit.is_empty():
			endpoint = hit[0]
			result = {"id": Wave.IDS[i], "end": endpoint}
	return result


func pulse(origin: Vector3) -> void:
	var destination := to_global(pods.point(current))
	var trail := pods.ribbon()
	add_child(trail)
	Pods.trace(trail, origin, destination, 0.0)
	var tween := trail.create_tween()
	tween.tween_method(func(t: float): Pods.trace(trail, origin, destination, t), 0.0, 1.0, 0.46)
	# Carry the hit from the fork down the branch to the trunk.
	var trunk := to_global(Vector3(0.0, destination.y * 0.65, 0.85))
	tween.tween_callback(func(): recoil = 1.0)
	tween.tween_method(func(t: float):
		recoil = 1.0 - t
		Pods.trace(trail, destination, trunk, t), 0.0, 1.0, 0.25)
	tween.tween_callback(trail.queue_free)
