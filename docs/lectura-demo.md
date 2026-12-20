# Archers Lop · Primera compra y lectura de los árboles

## Revisión de pantallas · 0.21.0

En el video de la prueba del árbol 10 a un golpe se ve «Punto débil» junto al daño (00:06), a Brizno dentro del resumen (00:14) y el saldo repetido sobre la Vidriera con franjas blancas (00:19). La captura de confirmación tenía tres párrafos además del título, la elección y los botones. El video termina antes de los disparos de la vuelta nueva. Para comprobarlos usamos [pruebas de daño y savia](../tests/sap_continuity.gd).

| Pantalla | Qué se ve y qué se conserva |
|---|---|
| Inicio y Ajustes | Solo ahí se cambia el idioma. Inicio muestra las acciones principales. Los controles, el audio y las opciones de lectura mantienen los valores y las acciones para probarlos. |
| Claro y jefes | Un impacto en la zona vulnerable muestra el número en dorado. Las dos mitades del árbol 5 tienen vida propia. En el 10, la indicación del hueco o la raíz iluminada desaparece al abrirlo. La diana temporal y los brotes del 15 conservan una pista breve sobre el daño adicional. |
| Munición y savia | Al principio, si faltan flechas, aparece una sola pista según lo que haya en el suelo. Tras aprender a recoger, bastan el contador de munición y el sonido de vacío. La gota junto al saldo se llena al acumular fracciones de savia, la moneda de las compras. |
| Atlas de Pipo | El mapa de compras compara valores actuales y siguientes. La producción incluye las mejoras y cartas activas. Al comprar, el aviso queda dentro del mapa. |
| Pausa y nueva partida | El resultado de guardar queda en la pausa. El reinicio conserva la advertencia de pérdida y el foco en conservar la partida. |
| Cartas y resumen | Cada carta muestra el efecto para el resto de la vuelta. Al romper el 10 y elegir carta, la cámara muestra a Brizno saltando en el claro. Se puede omitir. El resumen destaca las medallas y «Mejoras permanentes» antes de seguir al 11. |
| Brizno y relatos | Brizno sigue flotando mientras habla. La primera interacción muestra las mejoras permanentes y la segunda abre el relato disponible. Se conservaron las palabras del autor. |
| Vidriera del alba | Se eligen las ventajas de prestigio que siguen al volver al árbol 1. La primera iteración quitó cabeceras, franjas y saldo duplicado. La segunda ubica el efecto sobre cada sello y el coste o la marca de selección debajo. Las curvas unen las ramas con los anillos de Brizno. |
| Confirmación | Se ven las ventajas elegidas y el saldo restante, una línea sobre lo que se pierde y dos acciones. El foco inicial queda en «Cancelar». El lector de pantalla conserva el detalle del equipo inicial. |
| Registro y tiempos | Las métricas se leen por columna, con una marca para los datos ausentes. Los tiempos distinguen juego activo y tiempo con pausas. |

**Prueba visual.** Revisamos las pantallas en español e inglés, y la Vidriera en 4∶3, 16∶9 y 21∶9. [Interfaz](../scripts/interface.gd) · [Vidriera](../scripts/prestige_tree.gd) · [Interacción y relatos](../tests/brizno_prestige.gd) · [Continuidad entre sesiones](../tests/prestige_checkpoint_journey.gd). El panel de la sala de pruebas y el estudio de brotes son herramientas internas. Conservan identificadores y medidas de diagnóstico.

**Pendiente con jugadores.** Observar si identifican la primera compra, cómo recuperan flechas, si entienden qué queda después del reinicio y si reconocen que la gota se llena antes de recibir un punto entero.

## Historial · 0.19

Revisión de la demo 0.19 en Godot 4.7.2 para Windows. Se probaron las acciones del juego con un perfil aislado y se revisaron capturas a 1280 × 720 con sacudidas y destellos en cero. Para observar los encuentros se prepararon estados concretos de la partida. Falta observar a alguien que llegue sin conocer las reglas.

### Desde el primer tiro

| Momento | Qué se ve y qué se comprobó |
|---|---|
| Primer acierto | La huella señala a Pipo, el perro que abre las mejoras de la vuelta. A los 90 segundos desaparece. La pista pasa a indicar el pino donde está sentado. Al acercarse y mirarlo aparece la tecla de interacción. |
| Primera compra | El Atlas, mapa de mejoras de Pipo, ahora señala en el pie que la flecha central es gratis. Al comprar, el aviso cambia y el daño inicial por impacto sube de 10 a 12. |
| Sin flechas | Al intentar disparar, la ayuda recuerda la tecla asignada al golpe de rama, que permite recuperar munición junto al tronco. La prueba cambió F por G y comprobó el aviso en ambos idiomas aun después del aprendizaje inicial. Con la guía desactivada queda el aviso corto. |
| Recuperación | Con el carcaj vacío, un golpe cercano dejó cuatro flechas al pie del árbol. Caminar sobre el atado cargó las cuatro. El tiro siguiente hizo daño y quedaron tres. El golpe puede volver a soltar flechas tras cuatro segundos. |

### Qué se distingue durante el combate

| Árbol | Observación y cambio |
|---|---|
| 5 | Al abrirse el tronco hay que derribar ambas mitades. Se revisaron la apertura en V y la diagonal desde ambos lados del frente. Al caminar de costado y seguir automáticamente el centro de la mitad derecha con la mira, las 60 consultas de colisión por variante identificaron esa mitad. Es una comprobación de geometría. Al caer una mitad, la pista nombra la que sigue en pie para que también sirva al rodear el tronco. |
| 6 | La diana temporal aumenta el daño de la flecha que la acierta antes de desaparecer. Se corrigió el aviso de inicio de acto en español e inglés, que todavía prometía recuperar hasta tres flechas. |
| 10 | En cada tercio hay que acertar al hueco iluminado o golpear con la rama la raíz conectada. La línea dorada sigue visible con los efectos al mínimo. Las tres raíces respondieron sin munición y permitieron completar el árbol. |
| 15 | La Horquilla suelta pares de brotes que transmiten daño doble al tronco cuando se les acierta. Al apuntar a la base, la primera pareja puede salir por encima del encuadre. El aviso invita a mirar arriba. Al retroceder y levantar la vista se distinguen la salida central y las dos laterales. El cuerpo sigue siendo un blanco válido. |
| 20 | Con un punto de vida restante, el impacto sobre la diana mostró el daño efectivo, la vida llegó a cero, cayó el tronco y se abrió el fin de la demo con acceso a Brizno. |

Las correcciones son de interfaz. Se conservaron los costes, premios y tiempos.

### Cómo repetir y qué falta observar

La [batería de pruebas](../tests/run-tests.ps1) incluye [pistas y recuperación](../tests/field_feedback.gd), [colisiones del tronco](../tests/timber_geometry.gd), [daño de precisión](../tests/telemetry_precision.gd), [brotes](../tests/fork_boss.gd) y el [recorrido de campaña](../tests/prototype_smoke.gd). Para repetir la revisión visual, bajar sacudidas y destellos, caminar de costado durante la apertura del 5 en dos vueltas y comparar el 15 mirando primero la base y después la copa.

En la prueba con alguien nuevo, registrar sin darle pistas cuánto tarda en acertar, encontrar a Pipo, comprar y volver a disparar después de vaciar el carcaj. Si llega al 15, preguntarle qué hacía cada blanco y por qué eligió uno. Si se perdió los brotes, anotar hacia dónde miraba cuando salieron. Esto permite decidir si hace falta una señal adicional.
