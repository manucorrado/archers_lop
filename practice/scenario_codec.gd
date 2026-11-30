extends RefCounted
## A practice scenario uses only JSON scalars, arrays and dictionaries.


static func read(path: String) -> Dictionary:
	var file := FileAccess.open(path, FileAccess.READ)
	if not file:
		return {}
	var source := file.get_as_text()
	var json := JSON.new()
	if json.parse(source) != OK or not json.data is Dictionary:
		return {}
	# JSON parsers normally cast every number to float. Our files preserve the
	# literal distinction (2 versus 2.0) required by Run.restore_state().
	var scenario: Variant = str_to_var(source)
	if not scenario is Dictionary or scenario.get("version") != 1 or not scenario.get("run") is Dictionary:
		return {}
	return scenario
