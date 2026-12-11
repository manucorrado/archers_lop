# Archers Lop · Ritmo hasta el árbol 20

11 de diciembre de 2026 · Pruebas sobre la versión 0.19.0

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

Para la demo, mantener el primer retiro en el 20 conserva el encuentro acordado con Brizno. Adelantarlo al 15 haría repetir bastante juego para obtener la ventaja. La alternativa en el 10 merece un ensayo para la campaña completa, donde también habrá que medir el tiempo necesario para conseguir cada mejora permanente. [Reglas del retiro](prestigio.md)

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
