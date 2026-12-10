extends RefCounted

## Fixed-FPS tests can end before the wall-clock mixer releases even a short cue.
static func drain(scene: Node) -> void:
	for voice: AudioStreamPlayer in scene.find_children("*", "AudioStreamPlayer", true, false):
		voice.stop()
	for source: AudioStreamPlayer3D in scene.find_children("*", "AudioStreamPlayer3D", true, false):
		source.stop()
	for frame in 4:
		await scene.get_tree().process_frame
		OS.delay_msec(30)
