extends SceneTree
## Check the real bilingual catalogue before running the six-process journey.
## Internal rehearsals may still use the substitute pages in that journey.
const Stories := preload("res://assets/charlas_de_brizno.tres")


func _initialize() -> void:
	var catalogue := Stories.readable_stories()
	if catalogue.size() != Stories.entries.size():
		_reject("Hay entradas repetidas o relatos incompletos en español o inglés.")
		return
	var farewell := Stories.PRESTIGE_FAREWELL
	if not catalogue.has(farewell):
		_reject("Falta la despedida bilingüe del autor en el catálogo de la campaña.")
		return
	for language in ["es", "en"]:
		for page: String in catalogue[farewell][language]:
			if page.contains("Ensayo de despedida") or page.contains("Farewell test") or page.contains("[Escribí acá"):
				_reject("La despedida todavía contiene texto de prueba.")
				return
	if Stories.choose({}, 1, false, false) == farewell or Stories.choose({}, 2, false, false, true) != farewell \
			or Stories.choose({farewell: 1}, 2, false, false, true) == farewell:
		_reject("La despedida debe tener prioridad en el regreso y escucharse una sola vez.")
		return
	print("PASS: catálogo bilingüe y despedida disponibles sin texto de prueba.")
	quit(0)


func _reject(reason: String) -> void:
	printerr("FAIL: ", reason)
	quit(1)
