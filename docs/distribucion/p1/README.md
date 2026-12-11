# Archers Lop · Preparación de la prueba privada

**Kenzah** es la firma pública confirmada. La portada y los datos de esta carpeta están preparados para revisar la ficha. La [descripción de la demo, instrucciones y preguntas ES/EN](../../ficha-demo.md) son el texto de referencia. El [informe técnico de P1](../../pruebas/p1-demo/0.19.0.md) identifica la versión que se ensayó. El 11 de diciembre, el panel autenticado de Kenzah ofrecía crear el primer proyecto. El titular aprueba el ZIP, la ficha, los invitados y la fecha.

## Campos de la ficha

| Campo | Valor para el borrador |
| --- | --- |
| Nombre, firma y dirección | **Archers Lop**, **Kenzah**. Dirección propuesta `archers-lop`, pendiente de confirmar en el panel. |
| Tipo y descarga | Games · Downloadable · Windows x64 · In development. Archivo de campaña para un jugador. Idiomas español e inglés. |
| Género y etiquetas propuestas | Simulación · Incremental · First-Person · Archery · Singleplayer. |
| Precio y comentarios | **No payments** es la modalidad propuesta. El titular elige modalidad y canal de contacto, y decide si abre los comentarios. |
| Duración | Registrar el tiempo de una primera partida en la candidata e indicar hasta dónde llegó la persona. Las simulaciones de rutas sirven para comparar compras. [Ensayos de ritmo](../../ritmo-demo.md) |
| Versión y equipo | Para el ensayo interno se usó 0.19.0. Al cargar la candidata, copiar su versión exacta y los equipos probados. El objetivo de 60 FPS a 1080p se comprueba por equipo. |

| Dato para la ficha | Español | English |
| --- | --- | --- |
| Alcance | La demo llega al árbol 20. Podés empezar otra vuelta con una mejora permanente. | Play through tree 20, then start a new run with a permanent upgrade. |
| Requisitos comprobables | Windows de 64 bits, teclado y mouse. | 64-bit Windows, keyboard and mouse. |
| Instalación y actualización | Extraé todo el ZIP en una carpeta nueva. Abrí `ArchersLop.exe`. Para retomar, usá el mismo usuario de Windows y elegí **Continuar**. | Extract the entire ZIP into a new folder. Run `ArchersLop.exe`. To resume, use the same Windows account and choose **Continue**. |
| Devoluciones | Si encontrás un error, contanos la versión, el idioma, qué hiciste y qué pasó al volver a abrir el juego. | If you find a bug, tell us the version, language, what you did and what happened when you reopened the game. |

Añadir a ambos idiomas el contacto elegido y los problemas que aún se puedan reproducir en el ZIP candidato. El aviso del editor al exportar quedó resuelto en `94c60f3`. Probar el envío y la recepción de una respuesta en el canal elegido antes de invitar.

## Portada y capturas

![Portada de Archers Lop con el arco frente al tronco partido](portada.png)

La [portada PNG](portada.png) mide **630 × 500**. Usa un recorte de la toma de ensayo 0.18 del tronco partido, que al abrirse deja dos blancos. El título está compuesto con Palatino Linotype y rasterizado en la imagen. Se comprobó su lectura a 315 × 250 y 210 × 167. La toma de origen conservó la misma huella al repetirla con el ZIP de ensayo de staging. La aprobación de la portada queda a cargo del titular.

| Orden | Toma de staging | Pie ES | Pie EN |
| --- | --- | --- | --- |
| 1 | [01-pipo.png](capturas/01-pipo.png) | El claro con Pipo, el perro que te ayuda a mejorar el arco. | Meet Pipo, the dog who helps you upgrade your bow. |
| 2 | [04-atlas.png](capturas/04-atlas.png) | Elegí la próxima compra en el Atlas del arco. | Choose your next upgrade in the Bow Atlas. |
| 3 | [02-taller.png](capturas/02-taller.png) | El taller fabrica flechas y reparte atados por el claro. | The workshop makes arrows and sends bundles into the clearing. |
| 4 | [03-tronco.png](capturas/03-tronco.png) | El tronco se abre y aparecen dos blancos. | The trunk splits into two targets. |

Las cuatro imágenes a 1920 × 1080 se tomaron del ZIP de ensayo de `staging` en `94c60f3`, que incorpora la revisión de P0 `af19f76` y la corrección del exportado. Se preparó el estado de cada escena y se guardó directamente la imagen renderizada, con el HUD activo. Los cuatro PNG coincidieron byte por byte con los del diagnóstico de `c2ab91f` y con los del ensayo 0.18. Falta la selección del titular y el cotejo con la candidata que incorpore el guion definitivo.

## Créditos y procedencia

| Material | Resultado de la revisión |
| --- | --- |
| Juego, textos ES/EN y arte | Firma pública confirmada **Kenzah**. Las instrucciones bilingües de campaña incluyen esa firma en el ZIP de ensayo de `94c60f3`. En 0.19.0 hay cinco SVG locales y modelos construidos en el motor. El titular confirma contribuyentes y procedencia del arte y de los textos definitivos antes de distribuir. |
| Tipografías y portada | La interfaz solicita familias instaladas en el sistema. Las fuentes WOFF2 de los estudios de diseño quedan fuera del preset de campaña. La portada incluye el título rasterizado sobre la toma del juego. [Uso gráfico de fuentes de Windows](https://learn.microsoft.com/en-us/typography/fonts/font-faq#frequent-questions) |
| Sonidos | Las dos grabaciones de dardos de CosmicEmbers usan CC BY 3.0. Las otras siete grabaciones usan CC0. El ZIP incluye `CREDITOS.md` con autores, fuentes, licencias y ediciones. [Créditos de las grabaciones](../../../assets/audio/freesound/CREDITOS.md) |
| Motor y bibliotecas | `GODOT.txt` acompaña al ejecutable e incluye el aviso MIT de Godot y los avisos de terceros, incluidos FreeType, HarfBuzz y las tipografías del motor. [Guía de licencias de Godot](https://docs.godotengine.org/en/stable/about/complying_with_licenses.html) |
| Declaración de IA | Esta entrega usó asistencia de IA para código y redacción. La portada compone una captura existente y tipografía. El titular debe confirmar el uso efectivo en el juego y la ficha completos para marcar las categorías de código, gráficos, sonido y textos o diálogos. [Declaración de itch.io](https://itch.io/t/4309690/generative-ai-disclosure-tagging) |

## Ensayo de descarga y prueba en frío

1. Confirmar el commit de P0 en `staging`, probarlo y registrar en el informe de la candidata el commit completo, versión, SHA-256 del archivo, contenido del ZIP y equipo. Guardar el ZIP anterior y una copia de la partida de prueba. Verificar la firma en `JUGAR.txt`.
2. Con autorización, buscar primero el proyecto en el panel del titular. Completar el borrador existente o crearlo si falta. Aplicar los campos aprobados, subir solo el ZIP de campaña y marcar Windows. Pasar a **Restricted** y facilitar acceso a la persona elegida. [Primer proyecto](https://itch.io/docs/creators/getting-started) · [Precio](https://itch.io/docs/creators/pricing) · [Control de acceso](https://itch.io/docs/creators/access-control)
3. Desde otra sesión y, si está disponible, otro equipo, descargar, comparar SHA-256, extraer en carpeta nueva y abrir el EXE sin editor. Registrar el texto de cualquier aviso de Windows. Crear y guardar una partida, cerrar, extraer el ZIP de reemplazo en otra carpeta vacía y comprobar que **Continuar** recupera árbol, vida y compras con el mismo usuario.
4. Dejar jugar sin indicaciones. Registrar tiempos, árbol alcanzado, la primera compra y los momentos en los que la persona pidió ayuda o decidió parar. Al terminar, preguntar «¿Qué cambiaste después de comprar?» y «¿Qué te quedó de Brizno?». Repetir los tramos corregidos con la candidata correspondiente.
5. Con el resultado del ensayo y la aprobación del titular, verificar que `main` contiene el commit probado de `staging`. La apertura en **Public** requiere una autorización expresa. Tras abrir, revisar desde una sesión sin identificar la ficha, descarga, huella, arranque, guardado y contacto.
