extends RefCounted
## A pair leaves one fork every cycle. The serial prevents an old arrow from
## claiming a new pair. Only the clock and the two consumed bits need saving.
const FIRST := 1.25
const PERIOD := 5.7
const DELAY := 0.35
const LIFE := 4.8
const DETACHED := 0.24
const MULTIPLIER := 2
const IDS := ["sprout_left", "sprout_right"]

var time := 0.0
var taken := 0


func serial() -> int:
	return floori((time - FIRST) / PERIOD)


func age(index: int) -> float:
	var second := index == posmod(serial(), 2)
	return time - FIRST - serial() * PERIOD - (DELAY if second else 0.0)


func tick(delta: float) -> void:
	var previous := serial()
	time += delta
	if previous != serial():
		taken = 0


func active(index: int) -> bool:
	return serial() >= 0 and not (taken & (1 << index)) and age(index) >= 0.0 and age(index) < LIFE


func hit(id: String, wave: int) -> bool:
	var i := IDS.find(id)
	if wave != serial() or i < 0 or not active(i) or age(i) < DETACHED:
		return false
	taken |= 1 << i
	return true


func save_state() -> Dictionary:
	return {"time": time, "taken": taken}


func restore_state(data: Variant) -> bool:
	if not data is Dictionary or not data.get("time") is float or not data.get("taken") is int:
		return false
	if not is_finite(data.time) or data.time < 0 or data.taken < 0 or data.taken > 3:
		return false
	time = data.time
	taken = data.taken
	return true
