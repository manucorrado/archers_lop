# Archers Lop | Plan de ajustes tras la partida de la demo 0.21.0

**24 de diciembre de 2026 · Ensayo 0.23.0.** En vueltas nuevas, las cartas que dan ventajas temporales ofrecen apoyo en el 5 y el 10 y daño tras el 15. Acertar un brote móvil del 15 suma un segundo de daño sostenido al tronco, hasta el 4 % de su vida máxima. La campaña conserva los precios anteriores. [Mediciones y accesos de juego](ritmo-demo.md) · [Comparación de precios](../practice/results/ajustes-021.md) · [Pendientes de salida](salida-demo.md). El resto del plan conserva las condiciones originales.

**21 de diciembre de 2026.** La referencia original de juego es `a36e145`. La [revisión 0.22.0](ajustes-demo-021/lectura.md) recoge los resultados, las capturas y las pruebas de audio. Las casillas indican implementación y comprobación técnica. Los precios C, los premios alternativos por brote y el nuevo orden de cartas quedan en perfiles de ensayo. La evaluación con jugadores y el trabajo posterior a la demo siguen pendientes.

## Qué está decidido y en qué orden trabajar

| Orden | Decisión | Primer resultado a entregar |
|---|---|---|
| P0.1 | El **disparo triple** lanza tres proyectiles con una suelta. Desde que se desbloquea va a gastar **una sola flecha**. Es una regla provisional de la demo. | Comparación de la versión actual con la misma partida cambiando únicamente ese consumo. Sin compra tardía adicional. |
| P0.2 | Revisar cómo se distribuye el gasto de **savia**, la moneda de cada vuelta, en el **Atlas**, donde se compran las mejoras. | Probar por separado la [curva propuesta](#propuesta-de-precios). Los importes están abiertos a revisión. |
| P0.3 | Mostrar el **prestigio**, que permite volver al árbol 1 con mejoras permanentes, recién al presentar la mecánica. Estabilizar los paneles y bajar la fatiga sonora. | Recorrido de primera partida y regreso en español e inglés, más una prueba de audio en juego. |
| P1 | Hacer más atractivos los blancos secundarios y cambiar el orden de las cartas, que dan ventajas hasta el próximo reinicio. Completar la limpieza visual. | Probar cada efecto por separado después de medir P0.1. |
| Después de la demo | Revisar los menús y reducir **Disparo adicional**, que suma una suelta por segundo antes de los multiplicadores, de ocho niveles a uno. | Nueva comparación de cadencia y costes, con migración de partidas. |

**La duración observada está bien para la demo.** El árbol 20 sigue siendo el cierre. Evitar alargar el recorrido aumentando vida, encareciendo todo o reduciendo los ingresos. El objetivo de completar el 100 % de unos 50 árboles en alrededor de cuatro horas con prestigio corresponde a la [campaña completa](prestigio.md#cómo-comprobar-que-el-prestigio-hace-falta).

**Cómo interpretar las esperas.** El jugador confirmó que todas fueron deliberadas. Acumuló flechas para disfrutar de la cadencia, la cantidad de sueltas que puede hacer por segundo. El problema que queremos resolver es cuánto necesita parar para sostener ese ritmo. Conservar la opción de preparar una reserva y la sensación de poder disparar durante un árbol entero.

## Qué pasó en la partida

Una persona, cuatro vueltas, tres reinicios con Brizno. Se analizaron 935 registros locales de `build/versiones/0.21.0/partida-completa/metricas/partida.jsonl`. El registro y el capturador `registro.gd` de esa carpeta son locales. Los datos resumidos acá permiten comparar otra partida sin subir el perfil. Los [ensayos del piloto](ritmo-demo.md) son una referencia aparte.

| Vuelta | Ventaja permanente que se suma a las anteriores | Hasta dónde llegó | Con foco | En juego | Sueltas | Triples | Vaciados del carcaj | Mayor racha triple |
|---|---|---|---:|---:|---:|---:|---:|---:|
| 1 | Ninguna | 11 intacto | 10:26 | 7:18 | 643 | 84 | 15 | 16 |
| 2 | Doble savia por árbol | 12 parcial | 11:29 | 8:10 | 903 | 458 | 60 | 18 |
| 3 | +50 % de cadencia del arco | 16 parcial | 20:11 | 16:24 | 2.189 | 1.759 | 121 | 133 |
| 4 | +50 % de daño del arco | 20 completado | 24:13 | 21:04 | 2.884 | 2.590 | 63 | 240 |

- **1 h 06 min 19 s** con el juego en foco, incluidos menús y pausas. **52 min 56 s** de juego activo. Se registraron 26 min 19 s en movimiento y 4 min 21 s con el carcaj vacío. Se pueden superponer.
- **6.619 sueltas**, 4.891 triples. Salieron 16.426 proyectiles directos, con 16.060 aciertos (97,8 %). Se recogieron 15.682 flechas del taller, que produce y envía munición a los puestos. Hubo 259 vaciados.
- **Al menos 11 min 43 s en 24 intervalos de 20 s o más sin disparar ni bajar vida**. Es un indicador de preparación que omite pausas cortas. El registro no permite identificar la intención ni la duración exacta de cada espera. El jugador aportó el motivo.
- **414 compras en unas 131 visitas** al Atlas, con 10 min 56 s en esa pantalla. Cada diferencia de saldo al comprar coincide con el coste vigente. El problema observado es cómo se reparten las decisiones.

### Dónde empieza a faltar munición

**Daño por flecha** aumenta el daño base un 20 % por nivel. Su décimo nivel habilitó el triple en el árbol 8 de la primera vuelta y en el 7 de las otras tres. El punto de comparación es la compra, aunque la escasez se perciba especialmente en el 9.

| Árbol | Encuentros completos | Proyectiles directos/s | Producción teórica media/s | Tiempo activo sin flechas | Vaciados |
|---|---:|---:|---:|---:|---:|
| 6 | 4 | 3,45 | 2,51 | 1,1 % | 1 |
| 7 | 4 | 4,02 | 2,53 | 10,1 % | 7 |
| 8 | 4 | 4,37 | 2,55 | 27,0 % | 13 |
| 9 | 4 | 4,43 | 2,61 | 21,8 % | 11 |
| 10 | 4 | 3,74 | 2,66 | 34,5 % | 19 |
| 11 | 3 | 4,13 | 5,33 | 15,1 % | 86 |
| 12 | 2 | 13,07 | 7,67 | 19,8 % | 27 |
| 13 | 2 | 8,49 | 6,98 | 27,2 % | 46 |
| 15 | 2 | 4,38 | 8,84 | 0,7 % | 2 |
| 18 | 1 | 46,28 | 9,45 | 0 % | 0 |
| 20 | 1 | 23,21 | 9,45 | 11,1 % | 4 |

Tasas ponderadas por tiempo activo, incluidas las esperas. **El 11 reúne 86 de los 259 vaciados** aun con una oferta media superior al consumo. En el 10 de la tercera vuelta se pasaron 20,55 de 37,12 s sin flechas (55,4 %). Medir también cuándo llegan los envíos y cuánto queda en cada puesto.

En el 15 de la última vuelta hubo **300,17 s seguidos de preparación**. Durante ese tramo salieron 278 envíos de nueve flechas y se recogieron 14 flechas. Después, una ráfaga de 23 s lanzó 729 proyectiles. En el 18 se recogieron 867 flechas y el taller envió 171 durante el encuentro. En el 20 se recogieron 1.363 y se enviaron 567. Los puestos tenían existencias de antes. Un árbol entero sin quedarse vacío puede depender de varios minutos de ahorro.

## P0.1 | Tres proyectiles por una flecha

### Contrato del disparo

| Flechas antes | Proyectiles con nivel 9 o menor | Proyectiles con nivel 10 | Flechas después en ambos casos |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 |
| 1 | 1 | 3 | 0 |
| 2 | 1 | 3 | 1 |
| 3 | 1 | 3 | 2 |

- [x] En [run.gd](../scripts/run.gd) y [game.gd](../scripts/game.gd), separar pago por suelta de creación de proyectiles. Revisar `begin_volley()`, `last_volley_size`, `note_shot()` y `_shoot()`. En 0.21 se recortaba la cantidad por el saldo y se descontaba una flecha por proyectil. Con cero, mantener la respuesta de vacío sin lanzar, cobrar ni avanzar la racha. Al perder el nivel 10 se vuelve al disparo simple.
- [x] Conservar dispersión, daño individual e identificadores. Mantener el **combo**, que aumenta el daño con aciertos consecutivos, y el **crítico**, que puede duplicar el daño, por suelta. **Lluvia de flechas** genera tres impactos desde arriba por cada proyectil directo. Un triple con lluvia sigue generando tres directos y nueve secundarios por una flecha. Respetar los fallos y los objetivos especiales.
- [x] Mantener `shots` como contador de proyectiles directos para la precisión y los vuelos guardados. Registrar aparte sueltas, flechas gastadas, secundarios y recogidas por origen. Evitar que un campo obligatorio nuevo en `SAVE_FIELDS` invalide partidas 0.21. Probar un vuelo viejo de dos proyectiles y guardar un triple nuevo tras el primer impacto. Cargar dos veces sin duplicar coste ni daño.
- [x] Aplicar la misma regla en [route_pilot.gd](../practice/route_pilot.gd). Revisar [final_rain.gd](../tests/final_rain.gd), [prototype_smoke.gd](../tests/prototype_smoke.gd) y [late_supply_pacing.gd](../tests/late_supply_pacing.gd). Actualizar ayuda, descripción y contadores de ambas lenguas cuando se implemente.

### Qué podría resolver y qué medir

Con las mismas 6.619 sueltas se habrían pagado 6.619 flechas en lugar de 16.426, un ahorro aritmético del **59,7 %**. El nuevo triple también cambia las sueltas parciales. La partida real puede tener menos esperas y más disparos por segundo.

| Tramo | Consumo actual/s | Una flecha por suelta a igual ritmo/s | Producción/s | Lectura |
|---|---:|---:|---:|---|
| Vuelta 1, árbol 9 | 3,54 | 1,18 | 2,59 | La producción media cubriría el gasto. |
| Vuelta 4, árbol 18 | 46,28 | 15,43 | 9,45 | Faltarían unas seis flechas/s aun con el cambio. |
| Vuelta 4, árbol 20 | 23,21 | 7,77 | 9,45 | Hay margen medio. Verificar los picos y la distancia a los puestos. |

El equipo final permite hasta **31,14 sueltas/s** en teoría. A ese ritmo el coste de un triple continuo pasaría de 93,42 a 31,14 flechas/s. Probar primero el consumo. Si persiste una espera larga para sostener la ráfaga del 18, ensayar aparte 16 y 18 flechas/s de producción final. Son valores de prueba para esa ráfaga. Mantener el valor de acumular reservas para los picos.

## P0.2 | Cómo repartir mejor el gasto

La recompensa base por completar el árbol pasa de **20.239 a 1.948.338** entre el 10 y el 11 (×96,3). Hay decenas de mejoras que siguen costando cientos o pocos miles. Al cruzar ese umbral se pueden comprar casi todas juntas. Conviene mover parte del coste de los extremos del Atlas a los niveles intermedios que hoy quedan regalados.

| Evidencia | Qué se concentró |
|---|---|
| Vuelta 2, árbol 11 | 63 compras, 40 en una sola visita. |
| Vuelta 3, árbol 11 | 74 de 83 niveles costaron hasta 8.000 cada uno. Sumaron 132.423 de 2.254.023 gastados (5,9 %). |
| Vuelta 4, árbol 15 | 53 compras en tres visitas de 1, 26 y 26. Las 41 de hasta 8.000 sumaron 102.078 de 67.398.078 (0,15 %). Solo tres se llevaron 53.299.200 (79,1 %). |
| Vuelta 4, árbol 20 | Al completar 143/143 quedaban 28.559.145. En los últimos 39,87 s activos, incluido el premio de rotura, entraron otros 621.841.054. |

Las tres compras grandes del 15 fueron el segundo nivel de **Atados abundantes**, que sube de seis a nueve las flechas de cada envío, y los niveles 3 y 4 de Disparo adicional. El jugador llegó con 33.694.403 y pudo pagar los 32 millones del atado antes de acumular la reserva.

**Separar el saldo final del saldo utilizable.** La última vuelta generó 1.422.855.004 con doble savia. Sobraron 650.400.199, pero el 95,6 % de ese sobrante llegó tras comprar el último nivel. Vaciar ese saldo encareciendo toda la partida perjudicaría las decisiones anteriores. Mantener el ingreso del 11 y medir cuándo se vuelve asequible cada próximo paso.

### Propuesta de precios

**Propuesta C ensayada, sin activar en campaña.** [Efecto sobre las dos aperturas](../practice/results/ajustes-021.md#distribución-de-compras). Conservar los 114 nodos, sus 143 niveles y sus efectos. Aplanar los escalones de precios de las ramas exteriores. El cambio principal es que el jugador siga eligiendo entre daño, ritmo y producción en los árboles 12 a 15.

| Indicador del catálogo completo | 0.21.0 | Propuesta C |
|---|---:|---:|
| Niveles de hasta 8.000, incluido el gratuito | 105 | 74 |
| Coste sumado de esos niveles | 141.205 | 36.132 |
| Coste de los 17 niveles más caros | 710.608.000 (92,0 %) | 613.710.400 (79,4 %) |
| Coste total | 772.454.805 | 772.469.732 |

La diferencia total es **+14.927** (aprox. +0,002 %). Los 56 cambios afectan solo a niveles con precio calculado automáticamente en [upgrade_paths.gd](../scripts/upgrade_paths.gd). **Punta reforzada** (`damage_step`) suma 1 de daño base, **Suelta ágil** (`rate_step`) suma 2 % de la cadencia base y cada **engranaje** (`wheel_step`) añade 0,025 flechas/s antes de los multiplicadores del taller. Probar un cuarto del precio de ataque para cada engranaje por su menor efecto individual.

| Profundidad en `build_tree()` | Precio por Punta o Suelta | Precio por engranaje | Niveles que cambian, incluidos engranajes |
|---:|---:|---:|---:|
| 5 | 200.000 | 50.000 | 6 |
| 6 | 500.000 | 125.000 | 7 |
| 7 | 1.300.000 | 325.000 | 10 |
| 8 | 3.000.000 | 750.000 | 8 |
| 9 | 6.000.000 | 1.500.000 | 6 |
| 10 | 13.000.000 | 3.250.000 | 8 |
| 11 | 22.000.000 | 5.500.000 | 5 |
| 12 | 36.000.000 | Sin nodos | 3 |
| 13 | 52.000.000 | Sin nodos | 2 |
| 14 | 68.800.000 | Sin nodos | 1 |

**Reglas para reproducir la propuesta**

1. Usar la profundidad del nodo en el grafo, con `damage` en −1. Mantener todo `COSTS` y las profundidades hasta 4. Esto preserva el precio del triple, los dos tamaños de atado por 400.000 y 32.000.000 y los ocho niveles actuales de Disparo adicional.
2. Mantener los precios 0.21 de `damage_step_03`, `damage_step_04`, `damage_step_18`, `damage_step_19`, `rate_step_20`, `rate_step_28`, `wheel_step_04`, `wheel_step_23` y `wheel_step_24`. Así se conservan **las 173 compras de los árboles 1 a 10** en las cuatro rutas observadas (34, 50, 31 y 58). Comprobar otras aperturas.
3. Aplicar la tabla a los demás niveles automáticos. Mantener requisitos y recompensas. En guardados existentes, respetar el historial `paid_prices` al devolver una compra y cobrar la tarifa nueva solo al volver a comprar. Probar que guardar, cargar y devolver dos veces no genera savia extra.

### Qué daría el presupuesto

Cálculo sobre el catálogo y `SAP_BUDGET` de [run.gd](../scripts/run.gd). Partir de los 58 niveles de la vuelta 4 al cerrar el 10 (29.086 gastados, 33.806 libres). Al cerrar cada árbol desde el 11, sumar al saldo el doble del ingreso de ese árbol. Comprar siempre el nivel habilitado más barato, desempatar por identificador y rango, y repetir hasta agotar las opciones. Respetar padres, niveles previos, el requisito de Daño 10 de `pet` y el acceso a atados desde el 11. Sin reembolsos. Si falta el perfil local, se obtiene el mismo cuadro reconstruyendo cada corte desde cero con el presupuesto acumulado y esa prioridad.

| Niveles que se podrían pagar al cerrar cada árbol | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Precios 0.21 | 116 | 119 | 120 | 123 | 127 | 129 | 133 | 137 | 141 | 143 |
| Propuesta C | 87 | 96 | 104 | 110 | 119 | 123 | 129 | 135 | 141 | 143 |

Con esa prioridad, el salto en el 11 baja de **58 a 29 compras adicionales**. Entre el cierre del 11 y el del 15 se abren **32 compras en vez de 11**. Con ingreso simple, ambas tablas permiten 142 niveles al cerrar el 20 bajo la misma regla. Son cálculos de poder de compra. No predicen elecciones, daño efectivo ni duración.

**Qué pasa con el taller según la estrategia**

- **Siguiendo las compras reales** de la vuelta 4 se mantienen los 66 niveles previos al 15, los 33.694.403 disponibles y la compra inmediata del segundo nivel de atados. Las 53 compras del 15 pasarían de 67.398.078 a 131.957.805. Habría que elegir cuáles postergar.
- **Comprando siempre lo más barato**, el segundo nivel de atados se retrasa del cierre del 18 al del 19. Si en cambio se priorizan los atados antes de gastar el nuevo ingreso de cada cierre, se alcanza el segundo al cerrar el 15 con ambas curvas. Es importante comparar las tres conductas.

**Riesgo principal.** Los engranajes profundos pueden dejar de convenir y la mejora más cara sigue siendo el tercer nivel de **Potencia multiplicada**, que multiplica el daño por 1,2 y cuesta 108.160.000. Si se posterga todo el taller o aparece un tramo largo sin opciones útiles, probar primero bajar los engranajes intermedios. Si solo se traslada la tanda de clics a otro árbol, evaluar agrupar niveles pequeños en una compra con efecto visible antes de volver a subir costes.

### Comparación que debe entregar desarrollo

| Variante | Cambiar | Mantener |
|---|---|---|
| A | Nada. Usar la 0.21.0 como control. | Perfil limpio y registro actual. |
| B | Triple por una flecha desde el desbloqueo. | Precios, potencia, cartas, vida, ingresos, producción y ocho niveles de Disparo adicional. |
| C | Sobre B, únicamente la tabla de 56 precios. | Misma ruta inicial, prioridades, equipo de partida, semilla aleatoria y ventajas permanentes. |

- [x] Repetir con prioridad de daño y abastecimiento básico, y con prioridad de taller. Probar la primera vuelta y el regreso tras el 10. En los árboles 9, 11, 15, 18 y 20 comparar puestos vacíos con una reserva ganada durante la partida. Incluir el tiempo invertido en formar esa reserva.
- [x] Para A y B informar por árbol sueltas/s, directos/s, munición pagada/s, producción, envíos y recogidas por fuente, existencias iniciales y finales en carcaj y puestos, segundos caminando, esperando y sin flechas, y racha triple máxima. Usar el mismo criterio de continuidad en todas las variantes. El registro 0.21 tolera pausas de hasta el mayor entre 0,35 s y 1,55 intervalos de tiro. Se aplicó el mismo criterio al piloto.
- [x] Buscar menos preparación y menos vaciados entre el 7 y el 11, poder sostener cuatro triples por segundo en el 9 con reserva y conservar las ráfagas del final. Si mejora el tiempo vacío a costa de más espera previa, la escasez sigue pendiente.
- [x] Para B y C informar compras por visita y por árbol, visitas con más de 20 compras, porcentaje gastado en las tres mayores, mayor intervalo activo sin compra útil y disponibilidad de los atados. Aceptar C solo si reduce las tandas, reparte decisiones en 12–15 y conserva aperturas de producción viables y la ventaja de priorizar daño. Revisar también el tramo 16–20.
- [x] Al preparar el ensayo, incluir deliberadamente el capturador local o un equivalente. Regenerar las partidas de prueba con [prepare_supply_trials.gd](../tests/windows/prepare_supply_trials.gd), comparar rutas con [compare_routes.gd](../practice/compare_routes.gd) y pasar [run-tests.ps1](../tests/run-tests.ps1). Separar perfiles por variante, reiniciar por defecto y permitir continuar. Conservar la 0.21 y sus métricas.

## P0.3 | Pantallas y audio

### Acceso y lectura

- [x] **Vidriera del alba**. Es el árbol donde se invierten las medallas de prestigio. En 0.21 se puede abrir desde el primer árbol. Antes de la introducción, interactuar con Brizno debe ir al relato disponible o a su interacción habitual. Ocultar también atajos y accesos secundarios. Desbloquear desde el hito de presentación, hoy tras romper el 10 y resolver la carta. Eliminar el anticipo «Árbol 10 +3». El desbloqueo sobrevive a reiniciar con prestigio y a continuar. Reconocer el hito en partidas viejas aunque ya se hayan gastado todas las medallas. Probar teclado y botón lateral reasignado, con y sin relato. Revisar [interface.gd](../scripts/interface.gd) y [brizno_prestige.gd](../tests/brizno_prestige.gd).
- [x] **Saldo fijo**. Reservar ancho para diez dígitos con separadores de miles y un espacio propio para el incremento temporal. Conservar la gota que muestra el progreso fraccionario. Probar al pasar de 999 a 1.000, recibir varias ganancias seguidas y dejar que se desvanezcan. El anclaje y los bordes deben quedar quietos. **Mantener la palabra «Savia» y su traducción.** Evaluar en otra revisión si basta el icono.
- [x] **Ficha que crece al comprar**. En el video `20261221-1016-21.9035360.mp4`, entre 2,07 y 2,22 s, zoom al 400 %, Daño por flecha sube de 2/10 a 3/10, el saldo pasa de 17 a 3 y aparece «Faltan 18 de savia» con espacio vertical sobrante. Revisar `_update_offer()` y [atlas_detail.gd](../scripts/atlas_detail.gd) en `place()` y `reset_size()`. Comprobar si se mide antes del ajuste de líneas. Fijar ancho, medir el contenido final y mantener el anclaje al nodo. Repetir al comprar, devolver, cambiar el foco y llegar al máximo a 100 % y 400 %. Solo pueden crecer las líneas que requiere el contenido.
- [x] **Separadores**. Retirar los puntos centrados Unicode U+2022 y U+00B7 usados para separar datos de interfaz en español e inglés. Usar agrupación, espacio y jerarquía. Mantener la puntuación numérica. Revisar inicio, pausa, ajustes, juego, cartas, resúmenes, diálogos, Atlas, prestigio y final.

### Prueba de sonido

| Fuente | Ajuste pedido o punto de partida | Cómo comprobarlo |
|---|---|---|
| Golpe de rama, ataque cercano al tronco que ayuda a recuperar flechas | Dejar el impacto a un cuarto de amplitud (aprox. −12 dB). Revisar `branch_hit` y el `hit` común que pueda sumar [game.gd](../scripts/game.gd). | Comparar el golpe completo con el mismo volumen de efectos. Conservar el resto de los impactos. |
| Recogida de atados, que repone el carcaj al acercarse | Sustituir el intervalo aleatorio de 240 a 520 ms de [bow_audio.gd](../scripts/bow_audio.gd) por un máximo de dos sonidos en cualquier ventana móvil de diez segundos. Probar además dos segundos de separación. | Disparar 60 s sobre un puesto con reserva. Verificar los tiempos, incluso al cruzar el segundo diez. Cada recogida suma flechas aunque se silencie. Mantener las preescuchas de ajustes independientes. |
| Ballesta, que dispara automáticamente al tronco una vez cargada | Probar −6 dB solo en el disparo de [sentinel.gd](../scripts/sentinel.gd) y ajustar de oído. | Comparar desde cerca y lejos. Solo aportó 48 de 15.091.855 de daño registrado entre vueltas. Registrar tiempo cargada, munición y disparos antes de sacar conclusiones sobre su potencia. |

## P1 | Remates visuales y mecánicas

### Indicaciones y Atlas

- [x] Para los avisos verdes como «Recogé el atado al caer», probar una indicación compacta con icono de atado, contraste y margen fijo. Evitar tapar la mira, el arco o el objeto que debe recoger el jugador. Comprobar que se retira al completar la acción.
- [x] En [impact_numbers.gd](../scripts/impact_numbers.gd) quitar «Lluvia» sobre las cifras de daño normal y crítico de los impactos que caen desde arriba. Mantener número, diferenciación visual y nombre de la mejora en el Atlas.
- [x] Al completar 143/143, integrar el dibujo del arco al fondo. En [upgrade_map.gd](../scripts/upgrade_map.gd) se pintan explícitamente el rectángulo crema y su borde en el tema Nogal (`draw_rect(mat…)`). Retirar ambos y adaptar el contraste del trazo. Verificar ambos temas, zoom, cambio de tamaño, reapertura y «Ver mejoras».

### Semillas aladas

Son tres blancos que caen y dejan flechas al acertarles. La indicación es que se vean mejor, salgan al menos desde la altura del árbol, exploten y dejen atados separados con **diez veces más munición**.

- [x] En [clearing.gd](../scripts/clearing.gd), probar tamaño ×1,5, contorno oscuro y halo ligero. Hacer coincidir modelo y colisión. Sustituir los 4,05 m iniciales fijos por la altura de la copa actual y comparar con 15 % por encima. Comprobar visibilidad y tiempo para apuntar en árboles bajos y altos.
- [x] Dispersar dos o tres atados accesibles por acierto. Repartir el premio entre ellos. En 0.21 los tres aciertos daban 4 + 4 + 16 contando el bono de pleno. Deben dar **40 + 40 + 160 = 240** en total. Verificar uno, dos y tres aciertos. Con un carcaj de 56, lo que no entra debe seguir en el suelo.
- [x] Revisar identificadores, posiciones, recogida parcial y persistencia de `seed_drops` en la partida, el claro y el guardado. Probar continuar con restos previos y durante otra oleada. Medir aparte cuánto sustituye a la producción del taller.

### Árbol 15, La Horquilla

Las tres bifurcaciones lanzan pares de brotes cada 5,7 s. Acertar un brote transmite el doble del daño de un impacto directo al tronco. Con tres directos y nueve impactos de lluvia de potencia comparable, duplicar uno aporta apenas alrededor del 8 % adicional a esa suelta. En una ráfaga observada se hicieron 838.177 de daño en 23 s, unos **36.442 de daño/s**.

- [x] Mantener bifurcaciones y trayectorias. Probar borde más claro, pulso breve al salir y destello que recorra la rama al acertar. Revisar [fork_wave.gd](../scripts/fork_wave.gd), el claro y la resolución del impacto.
- [x] Probar por brote un premio equivalente a 1 y a 1,5 s de daño sostenido del equipo contra el tronco, con tope de 4 % y 5 % de la vida máxima respectivamente. Estimar con el equipo al salir el brote, excluyendo premios previos y tiempos de ahorro. Evitar que varios proyectiles cobren dos veces el mismo brote.
- [x] Comparar apuntar al tronco con desviarse a los brotes usando el mismo equipo y reserva. El acierto tiene que compensar el tiempo de apuntar y ser visible en la barra de vida. Verificar que se pueda superar el jefe concentrándose en el tronco.

### Cartas de los árboles 5, 10 y 15

En las cuatro primeras elecciones se eligió daño tres veces y cadencia una. Probar este orden después de B para identificar el coste de retrasar las dos cartas ofensivas.

| Árbol | Oferta propuesta |
|---|---|
| 5 | **Paso ligero** acelera la marcha un 15 %. **Manantial** añade 30 % de producción al taller. **Cosecha doble** sube de 8 a 16 las flechas de cada rotura y se probaría con **64 u 80 en total**. Revisar el nombre si pierde el sentido de doble. |
| 10 | **Carcaj profundo** añade 24 de capacidad. **Hojas imantadas** amplía dos metros la recogida. **Aliento largo** suma dos segundos antes de perder la racha. |
| 15 | **Corteza viva** aumenta un 20 % el daño directo. **Pulso de liebre** aumenta un 50 % la cadencia. **Ojo de búho** suma 0,5 al multiplicador de daño por acertar la zona vulnerable. |

- [x] En `prepare_gifts()` garantizar tres elecciones válidas por pantalla. Si falta el taller en el 5, ofrecer Carcaj profundo en lugar de Manantial. En el 10 excluir la elegida en el 5 y Aliento largo si falta el combo. Completar las vacantes con cartas de apoyo que el jugador dejó pasar en el 5, o con Manantial si ya hay taller. Conservar ofertas guardadas, efectos y pictogramas en ambos idiomas.
- [x] Repetir los árboles 5 a 11 sin la carta de daño inicial. Medir tiempo hasta el primer prestigio, vaciados, excedentes y cuánto se aprovecha de la nueva cosecha. Probar una sola recompensa por árbol aunque tenga varias partes.

## Después de la demo

1. **Menús**. Revisar inicio, selección y continuación de partida, pausa y ajustes como conjunto. Probar foco, jerarquía, escalado y navegación con teclado y ratón en ambos idiomas.
2. **Disparo adicional**. Dejar **un único nivel de +1 suelta/s**. Sin otros cambios, el Atlas pasaría de 143 a 136 niveles y perdería 117.555.200 de coste acumulado. En el equipo final observado el máximo teórico pasaría de 31,14 a 15,39 sueltas/s. Recalcular la curva y la producción con ese techo. No mezclar con A, B y C.
3. **Partidas antiguas**. Proponer conservar el primer nivel y devolver una sola vez lo efectivamente pagado por los niveles 2 a 8. Revisar `_valid_holdings()`, historial de pagos y la copia de entrada al árbol 10 antes de limitar rangos. Probar cargas sucesivas y completar el dibujo del Atlas con el nuevo total.
4. **Campaña**. Las medallas extra tras el primer reinicio son provisionales. Ampliar el [inventario de prestigio](prestigio.md#ampliación-después-de-la-demo) y medir rutas con y sin permanentes al crecer la campaña.

## Cierre de la próxima revisión

Entregar un resumen Markdown con resultados A/B/C, versión y condiciones de cada prueba, regresiones detectadas y recomendación sobre la curva. Adjuntar capturas comparables de los paneles y registrar los cambios de audio. Mantener aparte los [pendientes de publicación](salida-demo.md), los [textos de Brizno](textos-de-brizno.md) y el [inventario de mejoras](lista-de-mejoras.md).
