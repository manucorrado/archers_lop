# Archers Lop · Primera compra y lectura de los árboles

Revisión de la demo 0.19 en Godot 4.7.2 para Windows. Se probaron las acciones del juego con un perfil aislado y se revisaron capturas a 1280 × 720 con sacudidas y destellos en cero. Para observar los encuentros se prepararon estados concretos de la partida. Falta observar a alguien que llegue sin conocer las reglas.

## Desde el primer tiro

| Momento | Qué se ve y qué se comprobó |
|---|---|
| Primer acierto | La huella señala a Pipo, el perro que abre las mejoras de la vuelta. A los 90 segundos desaparece. La pista pasa a indicar el pino donde está sentado. Al acercarse y mirarlo aparece la tecla de interacción. |
| Primera compra | El Atlas, mapa de mejoras de Pipo, ahora señala en el pie que la flecha central es gratis. Al comprar, el aviso cambia y el daño inicial por impacto sube de 10 a 12. |
| Sin flechas | Al intentar disparar, la ayuda recuerda la tecla asignada al golpe de rama, que permite recuperar munición junto al tronco. La prueba cambió F por G y comprobó el aviso en ambos idiomas aun después del aprendizaje inicial. Con la guía desactivada queda el aviso corto. |
| Recuperación | Con el carcaj vacío, un golpe cercano dejó cuatro flechas al pie del árbol. Caminar sobre el atado cargó las cuatro. El tiro siguiente hizo daño y quedaron tres. El golpe puede volver a soltar flechas tras cuatro segundos. |

## Qué se distingue durante el combate

| Árbol | Observación y cambio |
|---|---|
| 5 | Al abrirse el tronco hay que derribar ambas mitades. Se revisaron la apertura en V y la diagonal desde ambos lados del frente. Al caminar de costado y seguir automáticamente el centro de la mitad derecha con la mira, las 60 consultas de colisión por variante identificaron esa mitad. Es una comprobación de geometría. Al caer una mitad, la pista nombra la que sigue en pie para que también sirva al rodear el tronco. |
| 6 | La diana temporal aumenta el daño de la flecha que la acierta antes de desaparecer. Se corrigió el aviso de inicio de acto en español e inglés, que todavía prometía recuperar hasta tres flechas. |
| 10 | En cada tercio hay que acertar al hueco iluminado o golpear con la rama la raíz conectada. La línea dorada sigue visible con los efectos al mínimo. Las tres raíces respondieron sin munición y permitieron completar el árbol. |
| 15 | La Horquilla suelta pares de brotes que transmiten daño doble al tronco cuando se les acierta. Al apuntar a la base, la primera pareja puede salir por encima del encuadre. El aviso invita a mirar arriba. Al retroceder y levantar la vista se distinguen la salida central y las dos laterales. El cuerpo sigue siendo un blanco válido. |
| 20 | Con un punto de vida restante, el impacto sobre la diana mostró el daño efectivo, la vida llegó a cero, cayó el tronco y se abrió el fin de la demo con acceso a Brizno. |

Las correcciones son de interfaz. Se conservaron los costes, premios y tiempos.

## Cómo repetir y qué falta observar

La [batería de pruebas](../tests/run-tests.ps1) incluye [pistas y recuperación](../tests/field_feedback.gd), [colisiones del tronco](../tests/timber_geometry.gd), [daño de precisión](../tests/telemetry_precision.gd), [brotes](../tests/fork_boss.gd) y el [recorrido de campaña](../tests/prototype_smoke.gd). Para repetir la revisión visual, bajar sacudidas y destellos, caminar de costado durante la apertura del 5 en dos vueltas y comparar el 15 mirando primero la base y después la copa.

En la prueba con alguien nuevo, registrar sin darle pistas cuánto tarda en acertar, encontrar a Pipo, comprar y volver a disparar después de vaciar el carcaj. Si llega al 15, preguntarle qué hacía cada blanco y por qué eligió uno. Si se perdió los brotes, anotar hacia dónde miraba cuando salieron. Esto permite decidir si hace falta una señal adicional.
