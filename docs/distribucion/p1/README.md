# Archers Lop · Preparación de la prueba privada

**Archers Lop, de Kenzah**. La [descripción de la demo, los controles y las preguntas ES/EN](../../ficha-demo.md) están preparados para revisar. El material de esta carpeta corresponde al ensayo interno de Windows. El titular aprueba los textos, la ficha, el ZIP, los invitados y la fecha antes de distribuir.

## Campos de la ficha

| Campo | Valor para el borrador |
| --- | --- |
| Nombre, firma y dirección | **Archers Lop**, **Kenzah**. Dirección propuesta `archers-lop`, pendiente de confirmar al crear el primer proyecto en el panel. |
| Tipo y descarga | Games · Downloadable · Windows x64 · In development. Archivo de campaña para un jugador. Idiomas español e inglés. |
| Género y etiquetas propuestas | Simulación · Incremental · First-Person · Archery · Singleplayer. |
| Precio y comentarios | **No payments** es la modalidad propuesta. El titular elige modalidad y canal de contacto, y decide si abre los comentarios. |
| Duración | Registrar el tiempo de una primera partida real en la candidata e indicar hasta dónde llegó la persona. Las [simulaciones de rutas](../../../practice/results/ajustes-021.md) sirven para comparar compras. |
| Versión y equipo | Ensayo interno **0.23.0**. Al cargar la candidata, copiar su versión exacta y los equipos probados. La meta de 60 FPS a 1080p se verifica por equipo. |

| Dato para la ficha | Español | English |
| --- | --- | --- |
| Alcance | La demo llega al árbol 20. Tras elegir la carta del 10, que te da una ventaja hasta el próximo reinicio, podés seguir o empezar otra vuelta con una mejora permanente. | The demo ends at tree 20. After picking your card at tree 10, you can keep playing or start over with a permanent upgrade. |
| Requisitos comprobables | Windows de 64 bits, teclado y mouse. | 64-bit Windows, keyboard and mouse. |
| Instalación y actualización | Extraé todo el ZIP en una carpeta nueva. Abrí `ArchersLop.exe`. Para retomar, usá el mismo usuario de Windows y elegí **Continuar**. | Extract the entire ZIP into a new folder. Run `ArchersLop.exe`. To resume, use the same Windows account and choose **Continue**. |
| Devoluciones | Si encontrás un error, contanos la versión, el idioma, qué hiciste y qué pasó al volver a abrir el juego. | If you find a bug, tell us the version, language, what you did and what happened when you reopened the game. |

Añadir a ambos idiomas el contacto elegido y los problemas que aún se puedan reproducir en el ZIP candidato. Probar el envío y la recepción de una respuesta en el canal elegido antes de invitar. El [informe de 0.19.0](../../pruebas/p1-demo/0.19.0.md) documenta el ensayo anterior y la corrección del aviso al exportar en `94c60f3`.

## Portada y capturas

![Portada de Archers Lop con el arco frente al tronco partido](portada.png)

La [portada PNG](portada.png) mide **630 × 500**. Usa un recorte de la toma de ensayo 0.18 del tronco partido, que al abrirse deja dos blancos. El título está compuesto con Palatino Linotype y rasterizado en la imagen. Se comprobó su lectura a 315 × 250 y 210 × 167. El formulario del proyecto solicita la portada como campo obligatorio. El titular aprueba el archivo antes de subirlo.

### Selección para la prueba 0.23.0

| Orden | Captura a 1920 × 1080 | Pie ES | Pie EN |
|---|---|---|---|
| 1 | [El claro](capturas-0.23.0/01-pipo.png) | Buscá a Pipo, el perro que te ayuda a mejorar el arco. | Find Pipo, the dog who helps you upgrade your bow. |
| 2 | [El tronco partido](capturas-0.23.0/03-tronco.png) | Al abrirse el tronco, hay que derribar cada mitad por separado. | Once the trunk splits, each half becomes a separate target. |
| 3 | [El taller](capturas-0.23.0/02-taller.png) | El taller fabrica flechas y lanza atados por el claro. | The workshop makes arrows and sends bundles flying across the clearing. |
| 4 | [El Atlas de mejoras](capturas-0.23.0/04-atlas.png) | En el Atlas podés comprar Lluvia de flechas para que caigan tres flechas más por cada proyectil directo. | Unlock Arrow rain on the upgrade map to bring down three extra arrows for each one you fire. |

Se prepararon los estados de los árboles 1, 5, 8 y 11 y la posición de la cámara. Godot 4.7.2 cargó el ejecutable extraído del ZIP con `--main-pack` y guardó directamente la imagen de juego en español, con la interfaz visible. Se revisó cada toma y se conservaron los PNG sin retoque. La portada mantiene el mismo encuadre del tronco partido. La selección queda para aprobación del titular y cotejo final si cambia el contenido visible.

| Archivo del ensayo local | SHA-256 |
|---|---|
| `ArchersLop-0.23.0-demo-win64.zip` | `654D1529BDEC8E8E21FDA2155D9A81E0C64A29C82FBAB829D7A51AA7D1E68CC8` |
| `ArchersLop.exe` extraído | `E2F20B741A700B038CB833EB0156C7E016CDCC4E9BC1CB434C01936D8BDA37FB` |

El ZIP contiene únicamente el juego, las instrucciones bilingües y los dos archivos de créditos. Se cotejaron `JUGAR.txt` y `CREDITOS.md` con los originales locales, la firma Kenzah, las nueve grabaciones del inventario y los avisos de Godot, FreeType y HarfBuzz en `GODOT.txt`. El ensayo de descarga privada sigue pendiente.

### Archivo de la prueba 0.19.0

| Orden | Toma de staging | Pie ES | Pie EN |
| --- | --- | --- | --- |
| 1 | [01-pipo.png](capturas/01-pipo.png) | El claro con Pipo, el perro que te ayuda a mejorar el arco. | Meet Pipo, the dog who helps you upgrade your bow. |
| 2 | [04-atlas.png](capturas/04-atlas.png) | Elegí la próxima compra en el Atlas del arco. | Choose your next upgrade in the Bow Atlas. |
| 3 | [02-taller.png](capturas/02-taller.png) | El taller fabrica flechas y reparte atados por el claro. | The workshop makes arrows and sends bundles into the clearing. |
| 4 | [03-tronco.png](capturas/03-tronco.png) | El tronco se abre y aparecen dos blancos. | The trunk splits into two targets. |

Las cuatro imágenes a 1920 × 1080 se tomaron del ZIP de ensayo de `staging` en `94c60f3`, que incorpora la revisión de P0 `af19f76` y la corrección del exportado. Se preparó el estado de cada escena y se guardó directamente la imagen renderizada, con la interfaz activa. Los cuatro PNG coincidieron byte por byte con los del diagnóstico de `c2ab91f` y con los del ensayo 0.18.

## Créditos y procedencia

| Material | Resultado de la revisión |
| --- | --- |
| Equipo, historia y textos | [Las instrucciones en español e inglés](../../../tests/windows/JUGAR.txt) llevan la firma **Kenzah**. El [catálogo de Brizno](../../../assets/charlas_de_brizno.tres) contiene siete relatos provisionales. El titular revisa los textos y confirma autores y permisos del material final. |
| Gráficos | Las [fuentes del juego](../../../assets/) contienen escenas y recursos del motor, un shader del mapa y cinco SVG locales. Son los anillos de Brizno, el arco del mapa, los pictogramas de las cartas, la vidriera y sus sellos. El titular confirma la procedencia de los originales y las contribuciones de terceros. |
| Tipografías y portada | [La interfaz](../../../scripts/field_journal.gd) y [los contadores](../../../scripts/interface.gd) solicitan familias instaladas en el equipo. Las fuentes WOFF2 de los estudios de diseño quedan fuera de la [exportación](../../../export_presets.cfg). La portada incluye el título rasterizado sobre una captura. |
| Sonidos | El [inventario de audio](../../../assets/audio/freesound/CREDITOS.md) describe nueve grabaciones con sus autores, fuentes y ediciones. Atribuye a CosmicEmbers los dos golpes de dardo bajo CC BY 3.0 y registra las otras siete bajo CC0. El juego también sintetiza efectos en [bow_audio.gd](../../../scripts/bow_audio.gd) y [arrow_timbres.gd](../../../scripts/arrow_timbres.gd). |
| Motor y bibliotecas | El [exportador](../../../tests/windows/check_pack.gd) prepara `GODOT.txt` con los avisos del motor y sus bibliotecas. Mantenerlo junto al ejecutable y a `CREDITOS.md`. |

### Declaración de IA para revisar con el titular

| Categoría | Evidencia y decisión |
|---|---|
| Código | Hubo asistencia de IA en programación, pruebas y revisión del juego. |
| Texto y diálogos | Hubo asistencia de IA en la redacción y adaptación de la ficha bilingüe y textos de interfaz. Confirmar qué relatos y traducciones definitivos la incluyen. |
| Gráficos | Las capturas son imágenes directas del juego. La portada combina una de ellas con el título. Confirmar el proceso de creación de los modelos, iconos e ilustraciones utilizados en el juego. |
| Sonido | Se identificaron grabaciones acreditadas y efectos sintetizados por el motor. Confirmar si se usaron herramientas generativas para otros recursos sonoros o durante su creación. |

**Texto de partida para el titular.** «Usé herramientas de IA para programar y probar el juego y para preparar textos de interfaz y la descripción en español e inglés. Las capturas se tomaron directamente del juego».

**English.** “I used AI tools to help write and test the game code and prepare interface text and the store description in English and Spanish. The screenshots come directly from the game.”

Completar ambas versiones con cualquier uso adicional confirmado antes de trasladar las categorías a la ficha. Referencias de la revisión anterior para el titular · [Fuentes de Windows](https://learn.microsoft.com/en-us/typography/fonts/font-faq#frequent-questions) · [Avisos de Godot](https://docs.godotengine.org/en/stable/about/complying_with_licenses.html) · [Declaración de itch.io](https://itch.io/t/4309690/generative-ai-disclosure-tagging).

## Ensayo de descarga y prueba en frío

1. Confirmar el commit de P0 en `staging`, probarlo y registrar en el informe de la candidata el commit completo, versión, SHA-256 del archivo, contenido del ZIP y equipo. Guardar el ZIP anterior y una copia de la partida de prueba. Verificar la firma en `JUGAR.txt`.
2. Con autorización, buscar primero el proyecto en el panel del titular. Completar el borrador existente o crearlo si falta. Aplicar los campos aprobados, subir solo el ZIP de campaña y marcar Windows. Pasar a **Restricted** y facilitar acceso a la persona elegida. [Primer proyecto](https://itch.io/docs/creators/getting-started) · [Precio](https://itch.io/docs/creators/pricing) · [Control de acceso](https://itch.io/docs/creators/access-control)
3. Desde otra sesión y, si está disponible, otro equipo, descargar, comparar SHA-256, extraer en carpeta nueva y abrir el EXE sin editor. Registrar el texto de cualquier aviso de Windows. Crear y guardar una partida, cerrar, extraer el ZIP de reemplazo en otra carpeta vacía y comprobar que **Continuar** recupera árbol, vida y compras con el mismo usuario.
4. Usar una copia de la [hoja de observación](observacion.md) y dejar jugar sin indicaciones. Registrar tiempos, árbol alcanzado, la primera compra y los momentos en los que la persona pidió ayuda o decidió parar. Al terminar, preguntar «¿Qué cambiaste después de comprar?» y «¿Qué te quedó de Brizno?». Repetir los tramos corregidos con la candidata correspondiente.
5. Con el resultado del ensayo y la aprobación del titular, verificar que `main` contiene el commit probado de `staging`. La apertura en **Public** requiere una autorización expresa. Tras abrir, revisar desde una sesión sin identificar la ficha, descarga, huella, arranque, guardado y contacto.
