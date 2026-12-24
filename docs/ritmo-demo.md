# Archers Lop · Ritmo hasta el árbol 20

## Ensayo 0.23.0 · 24 de diciembre de 2026

**Para jugar en el equipo de desarrollo**, abrí [Daño](../tests/windows/Jugar-dano.cmd) y priorizá el arco. Después probá [Producción](../tests/windows/Jugar-produccion.cmd) y priorizá el taller, que fabrica flechas y las reparte por el claro. Los dos perfiles empiezan con las mismas reglas y semilla. Vos elegís las compras. Cerrá el juego antes de cambiar. Para retomar, abrí el mismo acceso y elegí **Continuar**. Cada partida deja un registro privado en `build/ensayo-demo/<perfil>/local/partida.jsonl`. No hace falta copiarlo ni enviarlo.

Importa saber cuándo decidiste esperar, si la compra cambió tu manera de jugar, en qué momento te cansó el sonido y qué hiciste frente al árbol 11. La partida del 21 duró 1 h 06 min 19 s con el juego en foco y el autor aceptó esa duración. Las dos horas dejaron de ser un requisito. Los tiempos siguientes son mediciones de pruebas con Godot 4.7.2 a 60 pasos por segundo.

### Munición y compras

- **El disparo triple** lanza tres proyectiles por una sola flecha desde el desbloqueo. En el árbol 9, con reserva de 310 y cuatro sueltas por segundo, el combate con colisiones reales mantuvo intervalos de hasta 15 cuadros. Hicieron falta 40 sueltas en 9,95 s o 31 en 7,70 s con Buena racha, que aumenta el daño por aciertos consecutivos. [Prueba del árbol 9](../tests/demo_pacing.gd)
- **Las cartas**, que dan ventajas hasta el próximo reinicio, ofrecen apoyo al romper los árboles 5 y 10 y daño al romper el 15. Al elegir Cosecha abundante en el 5 caen **64 flechas** por cada árbol posterior. Del 5 al 11, la ruta de daño y apoyo pasó de 38 vaciados con la carta de velocidad anterior a 26 con 64 flechas y 23 con 80. Recogió 360 de 424 y 477 de 520 respectivamente. La ruta que prioriza producción recogió solo 8 en ambos casos. Se eligió 64 para el ensayo. [Comparación de cartas y blancos](../tests/compare_rewards.gd)
- **Precios.** Se mantienen los de 0.21. En las [cuatro comparaciones de E y F](../practice/results/ajustes-021.md#prueba-de-precios-con-las-cartas-de-023), F reduce la mayor tanda de 76 a 39 compras pero alarga el recorrido entre el 3,3 % y el 9,5 %. Si el piloto prioriza producción y espera al siguiente árbol para volver a comprar, puede pasar 13 min 29 s sin una compra útil en el 11. Conviene observar si una persona decide volver a comprar o reiniciar.

### Árbol 11

En la simulación que prioriza producción, volver a comprar durante el combate en cuanto se juntan 9.600 de savia, la moneda de la vuelta, redujo el tiempo del árbol 11 de **13 min 41 s a 3 min 27 s**. Bastó comprar Arco largo, que sube el daño base a 22, y Lluvia de flechas, que suma tres impactos desde arriba por cada proyectil directo. La prueba mantiene idénticos los primeros diez árboles. [Datos y límites de la comparación](../practice/results/ajustes-021.md#prueba-de-precios-con-las-cartas-de-023)

### Árbol 15

Los **brotes móviles** son blancos opcionales que transmiten daño al árbol. En la campaña, acertar uno suma un segundo de daño sostenido del equipo, hasta el 4 % de la vida máxima. Se midió con el mismo equipo, 675 flechas en el puesto 3 y 56 en el carcaj, sin preparación adicional. Desviar la mira cuesta 0,4 s en esta prueba. Ningún intento se quedó sin munición.

| Objetivo y regla | Combate | Brotes acertados / intentados |
|---|---:|---:|
| Solo tronco | 91,73 s | Sin intentos |
| Brotes con impacto doble de 0.22 | 103,62 s | 19 / 37 |
| Brotes con 1 s de daño, tope 4 % | 80,17 s | 15 / 29 |
| Brotes con 1,5 s de daño, tope 5 % | 70,67 s | 14 / 26 |

La opción de 1 s ya compensa el desvío y permite ganar apuntando solo al tronco. La barra de vida se actualizó en el primer premio. La alternativa de 1,5 s sigue disponible para comparar. Las vueltas guardadas antes de 0.23 conservan sus reglas de brotes y cartas hasta reiniciar.

### Árbol 20

El **prestigio** permite reiniciar con una ventaja permanente. En la simulación se reinició tras el 10 con Daño del arco +50 %, que potencia cada flecha. Atados abundantes aumenta los envíos del taller de tres a seis y después a nueve flechas. Se pudo comprar el primer nivel al entrar al 12 y el segundo al entrar al 16. [Prueba de abastecimiento](../tests/late_supply_pacing.gd)

| Probar el árbol 20 en Windows | Combate | Caminando | Carcaj vacío | Espera inmóvil por munición |
|---|---:|---:|---:|---:|
| [3 por envío](../build/itch/0.23.0/Probar-atados-base.cmd) | 297,67 s | 241,21 s | 116,10 s | 0 s |
| [6 por envío](../build/itch/0.23.0/Probar-atados-intermedio.cmd) | 75,40 s | 10,33 s | 2,50 s | 0 s |
| [9 por envío](../build/itch/0.23.0/Probar-atados-comprados.cmd) | 75,92 s | 11,07 s | 2,59 s | 0 s |

El primer nivel elimina casi toda la caminata en esta ruta. El segundo queda opcional. Con ambos niveles, el recorrido simulado hasta el 20, incluida la subida inicial al 10, tarda 32 min 14 s. Los accesos de esta tabla restauran el escenario inicial al abrir. Para conservar el intento usá [Continuar](../build/itch/0.23.0/Continuar/).

## Historial de ensayos

Los ensayos de abajo conservan sus condiciones originales. [Plan de ajustes tras la partida del 21](plan-ajustes-demo-021.md)

## Ensayo 0.21.0 · Tres tamaños de envío

**Atados abundantes** suma tres flechas a cada envío del taller sin cambiar la frecuencia. El primer nivel baja de 2.000.000 a **400.000 de savia**, la moneda de la vuelta. Se habilita desde el árbol 11 tras **Recogida de hojas**, que amplía el radio de recogida. El segundo cuesta **32.000.000**. El piloto pagó el primero al entrar al 12 y el segundo al entrar al 16. Con la **Rueda de savia**, que duplica la frecuencia de envío, el taller entrega 3, 6 o 9 flechas cada 1,2 s.

El **prestigio** permite reiniciar con una ventaja permanente. Las tres pruebas del 20 parten del primer retiro tras el árbol 10 con **Daño del arco +50 %**, que aumenta el daño de cada flecha. Una ráfaga cuenta cuántas sueltas de tres flechas seguidas sostiene el arquero sin interrumpir la cadencia.

| Abrir el árbol 20 | Combate | Caminando | Carcaj vacío | Veces que se vació | Triples seguidos, media / máximo |
|---|---:|---:|---:|---:|---:|
| [3 flechas por envío](../build/itch/0.21.0/Probar-atados-base.cmd) | 14 min 50 s | 14 min 16 s | 9 min 45 s | 459 | 2,12 / 6 |
| [6 flechas por envío](../build/itch/0.21.0/Probar-atados-intermedio.cmd) | 7 min 27 s | 6 min 36 s | 4 min 05 s | 221 | 4,42 / 10 |
| [9 flechas por envío](../build/itch/0.21.0/Probar-atados-comprados.cmd) | 4 min 57 s | 4 min 01 s | 2 min 33 s | 134 | 7,31 / 18 |

El segundo nivel recorta **39 % de la caminata** frente al primero. El tiempo sin flechas está incluido en la caminata. Incluso con los dos niveles, el arquero camina cuatro de los cinco minutos del combate. Al jugar, conviene observar cuándo volver al mismo puesto se vuelve repetitivo.

**Cómo jugar.** Cerrá el juego antes de cambiar de prueba. Abrí el enlace de la tabla y elegí **Continuar → Volver al claro**. Cada acceso reinicia su propio escenario. Para retomar tu último intento, usá la [carpeta Continuar](../build/itch/0.21.0/Continuar/) o agregá `continuar` al comando. Los tres guardados conservan las reservas de su recorrido y empiezan con 12, 6 y 9 flechas en el carcaj, respectivamente. [Probar también el primer retiro en el árbol 10](../build/itch/0.21.0/Probar-prestigio.cmd).

### Duración hasta romper el 20

| Ruta de daño con abastecimiento | Sin retiro | Con retiro tras el 10, incluida la subida inicial |
|---|---:|---:|
| 3 flechas por envío | 1 h 59 min 32 s | 1 h 30 min 17 s |
| 6 flechas por envío | 1 h 08 min 44 s | 56 min 27 s |
| 9 flechas por envío | 57 min 30 s | 48 min 56 s |

**Balance provisional.** La ruta básica se acerca a las dos horas previstas. Las dos compras y el retiro la acortan a menos de una hora. Falta comparar la duración y la repetición de viajes con jugadores antes de fijar precios. Con ambas compras y sin retiro, priorizar el taller lleva 1 h 43 min 26 s. Priorizar daño sigue siendo más rápido.

El [piloto](../tests/late_supply_pacing.gd) usa la semilla 1129, recoge el montón más cercano y mantiene el orden de las demás compras. Cuenta viajes y tiempo modelado de cartas y compras. La puntería, la lectura y las decisiones humanas pueden cambiar los tiempos. [Preparación de los tres guardados](../tests/windows/prepare_supply_trials.gd).

### Daño y cobro de savia

Se quitó el multiplicador automático de ×1,52 por árbol y se ajustó la vida de cada blanco para conservar aproximadamente los impactos necesarios. Con el mismo arco, las mismas mejoras y el mismo tipo de impacto, pasar al árbol siguiente ya no aumenta el daño. Cada árbol conserva su presupuesto de savia. La gota junto al saldo muestra la fracción acumulada hacia el próximo cobro. Al empezar el árbol 2, tres golpes de 18 suman dos unidades de savia. [Reglas de daño y pago](../scripts/run.gd).

## Resultados anteriores · 0.20.0

Mediciones del 14 de diciembre de 2026 con un único nivel de Atados abundantes a 2.000.000 de savia y la escala anterior de daño y vida. Para reproducir estas cifras, usá la [versión del piloto de 0.20](https://github.com/manucorrado/archers_lop/blob/d88332af83c9062cd45a17e7aae5c16c804735e9/tests/late_supply_pacing.gd) con el juego de esa revisión.

### Primer retiro antes del 20 y compra de abastecimiento

El **prestigio** permite volver al árbol 1 conservando mejoras permanentes. En este ensayo, las primeras tres medallas se habilitan al romper el **árbol 10**. La referencia es el salto de resistencia del 11, donde la ruta de daño y abastecimiento básico pasa de unos 35 segundos por árbol a unos siete minutos. Es un hito fijo de esta versión, no una detección del DPS de cada jugador. Se puede seguir al 11, comprobar la dificultad y volver a Brizno para reiniciar.

**Atados abundantes** es una compra nueva del Atlas, el árbol de mejoras de una vuelta. Pasa de tres a seis flechas por envío y duplica la producción, manteniendo el intervalo de reparto. Cuesta **2.000.000 de savia**, está disponible desde el 11 y requiere **Recogida de hojas**, que amplía el radio para levantar flechas. La ruta comparada la paga al entrar al 13 con 4.410.605 de savia. El coste y el multiplicador son provisionales.

### Comparación con el mismo plan de daño

El retiro elige **Daño del arco +50 %**, que reduce los impactos necesarios para romper cada árbol. Conservamos la semilla 1129, el resto del orden de compras y la regla de recoger el montón más cercano. Los tiempos totales incluyen la primera subida al 10, el reinicio y la vuelta desde el 1 cuando corresponde.

| Ruta | Tiempo hasta completar el 20 | Caminata durante el 20 | Carcaj vacío en el 20 | Mayor ráfaga de triples |
|---|---:|---:|---:|---:|
| Sin retiro ni compra nueva | 1 h 59 min 41 s | 21 min 26 s | 14 min 43 s | 6 |
| Retiro tras el 10, sin compra nueva | 1 h 30 min 13 s | 14 min 10 s | 9 min 42 s | 5 |
| Sin retiro, con Atados abundantes | 1 h 12 min 11 s | 9 min 54 s | 6 min 25 s | 14 |
| Retiro tras el 10 y Atados abundantes | **58 min 44 s** | **6 min 36 s** | **4 min 30 s** | **10** |

La compra reduce **53,4 % la caminata del 20** después del retiro y duplica de cinco a diez las sueltas triples seguidas a la cadencia disponible. El combate final pasa de 14 min 44 s a 7 min 26 s. El tiempo sin flechas baja 53,6 %. El arquero sigue caminando durante buena parte del combate, así que la prueba humana debe valorar también cuántas veces repite el viaje y cómo se siente.

Aumentar el lote también aumenta la producción. Por eso esta comparación mide el efecto conjunto de abastecimiento y recogida. El control de priorizar taller con la misma compra tarda 1 h 56 min 38 s, frente a 1 h 12 min 11 s priorizando daño con abastecimiento. Se conserva la ventaja de la ruta de daño.

**Pendiente de balance.** La combinación de retiro temprano y compra acorta mucho el objetivo anterior de unas dos horas para la demo. Este ensayo comprueba la mejora del ritmo. Falta jugarlo y decidir cuánto conservar antes de cerrar los precios. Tampoco demuestra todavía que el prestigio sea necesario para completar los 50 árboles en unas cuatro horas. Las medallas de regreso continúan señaladas como provisionales.

### Accesos para jugar la comparación

- [Probar el primer retiro](../build/itch/0.20.0/Probar-prestigio.cmd) deja el árbol 10 a un golpe. Romperlo, elegir carta y hablar con Brizno para comprar una mejora permanente. También permite continuar al 11 y volver después.
- [Árbol 20 sin Atados abundantes](../build/itch/0.20.0/Probar-atados-base.cmd).
- [Árbol 20 con Atados abundantes](../build/itch/0.20.0/Probar-atados-comprados.cmd).

Cada vez que abrís uno de estos accesos, vuelve al punto de partida del ensayo. Dentro del juego elegí **Continuar** y **Volver al claro** para cargar ese estado. Si querés retomar el avance de tu último intento, abrí el acceso de la [carpeta Continuar](../build/itch/0.20.0/Continuar/) o usá, por ejemplo, `.\Probar-atados-base.cmd continuar`. Cerrá el juego antes de volver a abrir la prueba.

Cada acceso tiene un perfil separado de la campaña y del otro ensayo. Ambos guardados del 20 llegan mediante la ruta simulada, después del retiro del 10 con daño permanente. La compra se paga en el 13. El saldo y las reservas de munición de cada guardado reflejan esa vuelta, por lo que pueden diferir al iniciar el 20.

### Alcance de las cifras

Son mediciones del piloto con puntería y recorridos programados. Incluyen desplazamientos, producción y tiempo modelado de cartas y compras, pero no la lectura de relatos ni el tiempo humano para decidir. La mayor ráfaga cuenta sueltas de tres flechas consecutivas sin retrasar la cadencia. No promete sostenerlas durante todo el árbol. [Prueba reproducible](../tests/late_supply_pacing.gd) · [Preparación de guardados pagados](../tests/windows/prepare_supply_trials.gd)

## Resultados anteriores · 0.19

Las secciones siguientes conservan las mediciones del 11 de diciembre. En esa versión el primer retiro se habilitaba al completar el 20 y todavía no existía Atados abundantes.

## Primera vuelta y regresos

En la primera vuelta, Brizno ofrece el **prestigio**, un reinicio con una mejora permanente, una vez que cae el árbol 20. Quien está en el 13 o todavía pelea contra el 20 depende de las compras y las flechas de esa vuelta. La demo conserva el momento de poder confirmado por el autor, cuando la inversión en el arco y en munición permite sostener tres flechas por suelta durante un árbol entero.

### Qué podía comprar entre el 13 y el 18

La ruta de daño y abastecimiento básico pasó **60 min 07 s sin comprar** desde el inicio del árbol 13 hasta el final del 18. Al comenzar cada uno había diez mejoras distintas al alcance. Al entrar al 13 llevaba **4.410.605 de savia**, la moneda de la vuelta. Podía comprar **Buena racha**, que aumenta el daño por aciertos consecutivos, por 100, **Salto al atado**, que acerca al arquero a las flechas que está mirando, por 400, o el primer **Disparo adicional**, que suma una suelta por segundo, por 409.600. El piloto dejó pasar esas compras mientras ahorraba 108.160.000 para el último nivel de **Potencia multiplicada**, que aumenta el daño un 20 %.

Repetimos las mismas compras hasta el árbol 12. Desde el 13, el piloto compró Buena racha y priorizó los ocho niveles de Disparo adicional en cuanto pudo pagarlos. Dentro del tramo hizo nueve compras y el intervalo más largo sin comprar bajó a **9 min 59 s**. Si se mide entre compras reales a ambos lados de los límites, el mayor intervalo baja de **1 h 06 min 41 s a 13 min 55 s**. Llegó al 20 en **1 h 49 min 47 s**. En la prueba humana interesa si se ve una alternativa que cambie cómo se juega y si vale la pena desviarse de la compra planeada. [Reproducir la comparación de compras](../tests/late_purchase_pacing.gd)

### Qué aporta retirarse

Con el primer premio actual se puede elegir una ventaja. Repetimos la misma ruta de compras con la misma semilla y medimos el combate final. Las tres ventajas se probaron por separado.

| Ventaja al comenzar la vuelta | Duración del combate del 20 | Parte con el carcaj vacío |
|---|---:|---:|
| Primera vuelta | 22 min 17 s | 14 min 43 s |
| Daño del arco +50 %, que reduce los impactos necesarios | 14 min 44 s | 9 min 42 s |
| Cadencia del arco +50 %, que permite disparar más seguido | 22 min 15 s | 14 min 56 s |
| Savia del árbol ×2, que adelanta las compras | 22 min 21 s | 14 min 45 s |

Con daño permanente, la ruta de ahorro también atraviesa los árboles 13–18 en 40 min 02 s sin comprar. La ventaja acorta los combates. La decisión de ahorrar sigue produciendo un largo tramo sin visitas a la tienda.

**Variante hipotética.** ¿Qué pasaría si Brizno ofreciera el daño permanente antes del 20? Sumamos el tiempo hasta retirarse y la vuelta completa desde el árbol 1 con el mismo plan de compras. El modelo incluye los menús de compra y las cartas de ambas vueltas. El diálogo y el tiempo personal para decidir quedarían por añadir.

| Cuándo retirarse por primera vez | Tiempo hasta retirarse | Regreso con daño +50 % | Tiempo total hasta el primer 20 |
|---|---:|---:|---:|
| Avanzar directamente al 20 | — | — | 1 h 59 min 41 s |
| Al terminar el 10 | 10 min 17 s | 1 h 19 min 56 s | 1 h 30 min 13 s |
| Al terminar el 15 | 51 min 34 s | 1 h 19 min 56 s | 2 h 11 min 30 s |

La propuesta de mantener el primer retiro en el 20 quedó sustituida por el ensayo 0.20 descrito arriba. El coste de repetir la primera vuelta favoreció probar el retiro tras el 10. [Reglas del retiro](prestigio.md)

### Qué hacía el arquero cuando se quedaba sin flechas

En el árbol 20 de la primera vuelta, el piloto disparó 1.456 veces. Los **14 min 43 s con el carcaj vacío** se dividieron en **689 episodios** caminando hacia flechas disponibles. El período vacío más largo duró **2,50 s**. La espera inmóvil por producción sumó **0 s**. El tiempo total caminando, también con flechas en el carcaj, fue **21 min 26 s de los 22 min 17 s** de combate. El riesgo para el ritmo es la cantidad de veces que se repite la búsqueda.

Con las mismas compras y la misma producción, probamos juntar hasta 24 flechas antes de reanudar el tiro, eligiendo el montón visiblemente mayor si el desvío era corto. Si ya había flechas en el carcaj y se acababan los montones, el piloto volvía a disparar.

| Durante el 20 | Recoger el atado más cercano y disparar | Juntar hasta 24 y disparar en ráfagas |
|---|---:|---:|
| Episodios con el carcaj vacío | 689 | 156 |
| Tiempo con el carcaj vacío | 14 min 43 s | 4 min 49 s |
| Tiempo total caminando | 21 min 26 s | 20 min 51 s |
| Mayor intervalo entre dos sueltas | 2,88 s | 9,26 s |
| Mayor ráfaga de triples a cadencia máxima | 6 | 11 |

Ambas formas de recoger llevaron unos 22 minutos de combate. Juntar una reserva dio ráfagas más largas. El ahorro efectivo de caminata fue de **35 s**. Una primera vuelta que además reinvierte en más ramas sí acorta el último árbol, a **13 min 44 s** con menús y **6 min 26 s** de carcaj vacío. Son modelos con puntería y recorridos programados. En la prueba humana conviene observar cuándo volver al mismo puesto deja de ser una elección interesante. Si se repite el problema, la primera comparación de balance sería mejorar cuánto se recoge por viaje en el tramo final y comprobar que la inversión en el arco sigue permitiendo disfrutar una ráfaga completa. [Reproducir la prueba de abastecimiento](../tests/late_supply_pacing.gd)

## Un árbol entero a cuatro sueltas por segundo

**Se puede con reserva.** El disparo triple consume hasta tres flechas por suelta desde el nivel 10 de daño. Probé el árbol 9 desde sus 144.178 puntos de vida hasta la rotura en la escena de campaña, manteniendo el disparo. En ambos intentos salieron siempre tres flechas y hubo exactamente un intervalo de 0,25 s entre sueltas. El carcaj nunca se vació.

| Compra opcional | Sueltas | Flechas gastadas y repuestas | Hasta romperlo |
|---|---:|---:|---:|
| Sin Buena racha, la mejora que potencia los tiros al encadenar aciertos | 40 | 120 | 9,95 s |
| Con Buena racha por 100 de savia, la moneda de la vuelta | 31 | 93 | 7,70 s |

La racha llegó al tope de +50 % de daño por flecha. Ahorró nueve sueltas y 27 flechas. Los tiempos incluyen la llegada del último impacto.

**Cómo probarlo.** Si usás el guardado preparado, elegí **Continuar** y **Volver al claro**. Quedate sobre el atado y mantené el clic apuntando al centro del tronco. Para conseguir una situación parecida desde cero, seguí estos pasos.

1. Comprá el taller, que fabrica flechas y las reparte entre cuatro puestos. Adelantá al árbol 3 la Rueda de savia, que duplica la producción base por 21 de savia. Dejá acumular flechas en un puesto cerca de Pipo, el perro que abre la tienda.
2. En el 5 elegí Pulso de liebre, la carta que multiplica la velocidad de disparo por 1,5, si aparece. Llegá al daño 10 y comprá el arco rápido, que permite 2,5 sueltas por segundo de base, junto con un nivel de velocidad que aumenta esa base un 12 %. Ampliá a 56 el carcaj, donde llevás las flechas.
3. En el 9 parate sobre la reserva. En esta prueba había 253 flechas en el suelo y 56 en el carcaj. Las demás compras de daño y el orden exacto están en el [ensayo](../tests/demo_pacing.gd) y la [ruta de partida](../practice/route_pilot.gd).

A 60 pasos de física por segundo, las 4,2 sueltas teóricas quedan en 4 efectivas. Son **12 flechas por segundo**. El taller en ese momento fabrica 2,5 para repartir entre cuatro puestos. La reserva explica por qué se puede mantener esa velocidad durante este árbol corto. Queda por probar si alguien descubre la estrategia y la disfruta jugando.

## Cuándo conviene volver a comprar

El **Atlas de Pipo** reúne las compras de una vuelta. **Potencia multiplicada** aumenta un 20 % el daño actual por nivel. **Disparo adicional** suma una suelta por segundo por nivel. Comparamos seis recorridos desde cero, sin prestigio, el reinicio que permite conservar ventajas para la siguiente vuelta.

| Plan de compras | Tiempo al 20 con menús | Niveles comprados de 141 | Savia al cierre |
|---|---:|---:|---:|
| Daño y suministro básico, visitar a Pipo al empezar un árbol | 1 h 59 min 41 s | 48 | 484.448.257 |
| Mismo orden, volver durante el combate desde el 11 | 1 h 56 min 52 s | 48 | 484.448.257 |
| Volver durante el combate y adelantar los ocho niveles de Disparo adicional al último de Potencia | 1 h 59 min 46 s | 48 | 484.448.257 |
| Volver durante el combate, conservar el orden inicial y sumar Buena racha en el 11 | 1 h 45 min 04 s | 49 | 484.448.157 |
| Explorar el Atlas, priorizar el nivel habilitado más barato y comprar al empezar cada árbol | 1 h 14 min 17 s | 135 | 404.532.697 |
| Misma exploración, volver durante el combate desde el 11 | **1 h 13 min 12 s** | **140** | **79.532.697** |

- **El orden importa más que adelantar la visita.** En la ruta de referencia, volver apenas alcanza ahorra 2 min 48 s. Sumar Buena racha a esa variante ahorra otros 11 min 48 s. Al comparar las dos estrategias del Atlas, adelantar las visitas permite comprar cinco niveles más y ahorra 1 min 05 s.
- **La referencia concentra el gasto.** De sus 226.979.245 de savia gastados, 117.964.800 van a los ocho niveles de Disparo adicional y 108.160.000 al último de Potencia. Es el 99,6 % del gasto entre esas dos compras. Del 13 al 18 pasan 60 min 07 s sin comprar. En el 18 ya alcanza para Potencia a los 22 s de combate, pero el piloto posterga la visita hasta el 19. Si prioriza velocidad, reparte compras entre el 11 y el 19 y tarda prácticamente lo mismo.
- **El saldo depende de dónde se invierta.** La ruta que explora y vuelve durante el combate gasta 631.894.805 en total, incluidos 325 millones en cinco niveles del borde durante el 20. Solo queda el último de Potencia. Incluso contando lo que paga la rotura final faltarían 28.627.303 para comprarlo. La savia cobrada al romper el 20 ya no sirve para comprar en esa vuelta.

## Ingreso entre los árboles 10 y 12

La [prueba de continuidad](../tests/sap_continuity.gd) confirmó **509 de savia por los primeros 10.000 de daño efectivo** en cada árbol del 10 al 20. Los golpes pequeños acumulan sus fracciones y la rotura paga el resto. Estos son los totales en la ruta de referencia.

| Árbol | Savia ganada | Gasto | Tiempo con el carcaj vacío |
|---|---:|---:|---:|
| 10 | 20.239 | 6.467 | 12,7 s |
| 11 | 1.948.338 | 11.311 | 256,1 s |
| 12 | 3.285.266 | 832.000 | 223,8 s |

La vida pasa de 357.311 a 34.397.100 entre el 10 y el 11. La tasa por daño se mantiene. Si se siente un freno, anotá la compra que estabas buscando y cuántas flechas tenías.

## Alcance y reproducción

La comparación usa la semilla 1129 y el [piloto de rutas](../practice/results/lectura.md). Modela desplazamientos, aciertos y menús. En las variantes que compran durante el combate, el piloto decide ir a Pipo cuando le alcanza en el momento de la próxima suelta. En las dos variantes del Atlas compra Buena racha temprano y, una vez que obtiene la mejora que añade tres impactos por flecha, elige el nivel habilitado más barato. La duración real depende de la puntería, la exploración, las cartas y el tiempo para decidir. Solo la prueba del 9 usa la escena completa, con colisiones, recogida y disparo mantenido, después de simular los ocho árboles anteriores.

En una **ventana nueva de PowerShell** en la raíz del proyecto, usá Godot 4.7.2. Estos comandos aíslan el perfil y muestran el detalle por árbol. Cerrá esa ventana al terminar para seguir usando tu perfil habitual.

```powershell
$env:ARCHER_QA_DIR = Join-Path $env:TEMP ([guid]::NewGuid().ToString())
$env:APPDATA = Join-Path $env:ARCHER_QA_DIR 'mediciones'
New-Item -ItemType Directory -Path $env:APPDATA | Out-Null
godot --headless --path . --script res://tests/sap_continuity.gd
godot --headless --fixed-fps 60 --path . --script res://tests/demo_pacing.gd
godot --headless --path . --script res://tests/late_purchase_pacing.gd
godot --headless --path . --script res://tests/late_supply_pacing.gd
```

Para jugar el 9 con Buena racha en otro perfil de prueba, seguí en esa ventana. El preparador requiere un perfil sin campaña previa.

```powershell
$env:APPDATA = Join-Path $env:ARCHER_QA_DIR 'jugable'
New-Item -ItemType Directory -Path $env:APPDATA | Out-Null
godot --headless --path . --script res://tests/demo_pacing.gd -- --prepare-nine
godot --path .
```
