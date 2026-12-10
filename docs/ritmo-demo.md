# Archers Lop · Ritmo hasta el árbol 20

10 de diciembre de 2026 · Prueba interna 0.19.0 · Se conservaron los precios y las recompensas de 0.18.

**Dos cosas para observar jugando.** En el 13–18, ¿seguís encontrando compras que quieras hacer? En el 20, ¿buscar flechas todavía se siente como una decisión? La ruta de referencia tarda casi dos horas, pero pasa una hora entera sin comprar y dos tercios del último combate con el carcaj vacío. Otra ruta llega al mismo cierre en 73 minutos.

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
- **Faltan flechas en el cierre.** En el 20 de referencia, el carcaj está vacío 14 min 43 s de 22 min 17 s activos. Ese tiempo incluye caminar a buscar atados. Se solapan las mediciones de caminar, ahorrar para la siguiente compra y estar sin munición. No se pueden sumar como tiempo perdido. Conviene distinguir en la prueba humana si el problema es esperar producción o recorrer siempre el mismo circuito.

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
```

Para jugar el 9 con Buena racha en otro perfil de prueba, seguí en esa ventana. El preparador requiere un perfil sin campaña previa.

```powershell
$env:APPDATA = Join-Path $env:ARCHER_QA_DIR 'jugable'
New-Item -ItemType Directory -Path $env:APPDATA | Out-Null
godot --headless --path . --script res://tests/demo_pacing.gd -- --prepare-nine
godot --path .
```
