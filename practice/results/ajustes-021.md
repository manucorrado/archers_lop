# Ajustes de la demo 0.21 | Consumo y precios

**Recomendación para 0.23.** Mantener el consumo y los precios de B en la campaña y [comparar los perfiles E y F](#prueba-de-precios-con-las-cartas-de-023) antes de adoptar otra tarifa. El disparo triple lanza tres proyectiles con una flecha desde el décimo nivel de Daño por flecha, que aumenta un 20 % el daño base por nivel. En la primera vuelta con daño y apoyo, cambiar solo el consumo de A a B reduce los vaciados entre los árboles 7 y 11 de **177 a 27** y el tiempo con el carcaj vacío de **196,95 a 25,10 s**. El piloto no dedica más tiempo a preparar munición. El 7 conserva sus 14 vaciados porque aún falta el desbloqueo.

**Dejar C en pruebas.** Reparte mejor las compras del Atlas, el mapa de mejoras de la vuelta, pero castiga la apertura que prioriza el taller, que produce flechas y las reparte entre cuatro puestos. La alternativa con cuatro engranajes más baratos recupera esa apertura. Todavía concentra hasta 50 compras en una visita.

## Condiciones

[Datos por árbol](ajustes-021.csv) · [Piloto](../compare_adjustments.gd) · [Plan y precios](../../docs/plan-ajustes-demo-021.md)

Godot 4.7.2, 60 pasos por segundo, semilla 1129. Cada ruta empieza con 24 flechas, sin compras. La primera vuelta llega al 20. El regreso empieza de nuevo en el 1 tras el **prestigio**, un reinicio con mejoras permanentes al completar el 10. Se elige el doble de **savia**, la moneda de la vuelta, como en el primer regreso de la partida observada. Los tiempos del regreso excluyen la subida previa al 10.

| Variante | Regla por suelta | Precios |
|---|---|---|
| A | Control con el consumo de 0.21.0, una flecha por proyectil directo y hasta tres proyectiles según el saldo | 0.21.0 |
| B | Una flecha por suelta, incluso si es la última | 0.21.0 |
| C | Igual que B | Propuesta de 56 cambios automáticos del plan |
| C-taller | Igual que B | Ensayo posterior. Restituye en C los precios de 0.21 de los engranajes 06–09, que suman 0,025 flechas/s cada uno antes de multiplicadores |
| D | Igual que B | Redistribuye el coste de 62 niveles, conserva los nueve primeros engranajes y el coste total de B |
| E | Igual que B con las reglas de campaña de 0.23 | Precios de B |
| F | Igual que E | Precios de D |

Las dos aperturas comparten la compra inicial del taller. **Daño con apoyo** prioriza el triple y luego amplía producción, capacidad y radio de recogida. **Taller** adelanta esas mejoras y los nueve primeros engranajes antes de aumentar el daño. Se respeta ese orden aunque existan alternativas baratas. Ambas incluyen Buena racha, que aumenta el daño por aciertos consecutivos. Tras comprar Lluvia de flechas, que añade tres proyectiles desde arriba por cada directo, se compra el nivel habilitado más barato y se desempata por identificador. Se entra al Atlas al iniciar el árbol si alcanza para la siguiente compra. Durante el 20 se admite otra visita si se puede completar el mapa.

Las cartas, que dan ventajas hasta el reinicio, conservan en A–D el orden y los efectos originales. El piloto elige Pulso de liebre en el 5 (+50 % de sueltas por segundo), Manantial en el 10 (+30 % de producción) y Cosecha doble en el 15 (16 flechas por rotura). En E y F elige Manantial en el 5, Hojas imantadas en el 10 (+2 m de recogida) y Pulso de liebre en el 15. El piloto apunta siempre al árbol. Las Semillas aladas, blancos que sueltan munición, y los brotes del 15, que transmiten daño al tronco, quedan sin usar en todas las variantes. La puntería, los trayectos y los tiempos de menú son [los del piloto](lectura.md#qué-mide-la-tabla). Los resultados son deterministas. Una persona puede cambiar de prioridad, acercarse antes a otro puesto o preparar una reserva distinta.

## Consumo y reservas

| Ruta | Vuelta | Total A / B con menús, s | Vaciados 7–11 A / B | Sin flechas 7–11 A / B, s |
|---|---|---:|---:|---:|
| Daño con apoyo | Primera | 2.454,7 / 1.215,9 | 177 / 27 | 196,95 / 25,10 |
| Daño con apoyo | Regreso | 2.154,1 / 1.044,6 | 158 / 24 | 131,88 / 15,17 |
| Taller | Primera | 4.625,0 / 2.833,8 | 473 / 21 | 414,69 / 9,75 |
| Taller | Regreso | 2.766,9 / 1.962,6 | 13 / 9 | 6,25 / 2,89 |

Con daño y apoyo, la primera vuelta de A gasta 15.361 flechas por 15.361 directos. B gasta 5.181 por 14.451 directos. Cambian los disparos parciales y el daño efectivo. El ahorro aritmético del 59,7 % del [registro humano](../../docs/plan-ajustes-demo-021.md#qué-podría-resolver-y-qué-medir) suponía las mismas 6.619 sueltas.

En cada corte se duplica la partida después de comprar. Ambos intentos caminan al mismo puesto, el más lleno, y conservan el carcaj y los envíos en vuelo. **Vacío** retira solo los montones de los cuatro puestos y dispara al llegar. **Reserva** conserva lo acumulado y espera hasta reunir en ese puesto y el carcaj el coste de 20 s de tiro, limitado por las sueltas estimadas para romper el árbol al cuerpo sin bonificaciones de racha o crítico. El crítico puede duplicar el daño de una suelta. Los tiempos incluyen la caminata y la espera adicional. La producción previa transcurre durante la ruta normal y ya está incluida en el total de la vuelta. Los cortes independientes terminan al romper el árbol y no alimentan la ruta siguiente.

| Primera vuelta con daño y apoyo | Tiempo B vacío / reserva, s | Vaciados B vacío / reserva | Racha triple máxima B vacío / reserva | Espera adicional con reserva A / B, s |
|---|---:|---:|---:|---:|
| 9 | 11,33 / 9,69 | 1 / 0 | 19 / 28 | 29 / 0 |
| 11 | 93,66 / 53,87 | 36 / 4 | 49 / 187 | 401 / 0 |
| 15 | 67,67 / 50,58 | 17 / 1 | 78 / 458 | 265 / 0 |
| 18 | 66,20 / 35,49 | 23 / 0 | 66 / 493 | 407,75 / 0 |
| 20 | 89,68 / 55,53 | 29 / 3 | 124 / 696 | 381 / 0 |

En el 9 con reserva, B sostiene las 28 sueltas triples a cuatro por segundo, con 15 pasos de física entre ellas. La preparación de A en la tabla es el coste de cumplir la meta del piloto, no una espera mínima exigida al jugador. En el 18, B llega con 687 flechas en un puesto y 18 en el carcaj. Las cuatro rutas B con reserva completan ese árbol sin preparación adicional ni vaciados. Por eso se mantuvo la producción. El 20 aún registra tres vaciados en la prueba de reserva de la primera vuelta con apoyo.

## Distribución de compras

| Apertura y vuelta | Curva | Total con menús, s | Compras por árbol 11 / 12 / 13 / 14 / 15 | Compras 16–20 | Visitas de más de 20 | Mayor intervalo sin compra útil, s |
|---|---|---:|---|---:|---:|---:|
| Daño, primera | B | 1.215,9 | 47 / 40 / 4 / 2 / 1 | 16 | 2 | 159,1 |
| Daño, primera | C | 1.338,9 | 45 / 12 / 7 / 6 / 7 | 31 | 1 | 159,1 |
| Daño, primera | D | 1.322,6 | 37 / 13 / 6 / 6 / 8 | 40 | 1 | 159,1 |
| Daño, regreso | B | 1.044,6 | 47 / 23 / 3 / 1 / 3 | 20 | 3 | 144,2 |
| Daño, regreso | C | 1.137,2 | 28 / 13 / 9 / 8 / 6 | 33 | 2 | 144,2 |
| Daño, regreso | D | 1.124,9 | 25 / 11 / 8 / 9 / 11 | 35 | 1 | 144,2 |
| Taller, primera | B | 2.833,8 | 24 / 76 / 4 / 2 / 1 | 16 | 2 | 550,9 |
| Taller, primera | C | 96.207,4 | 0 / 2 / 1 / 79 / 9 | 32 | 1 | 33.787,7 |
| Taller, primera | D | 2.947,8 | 24 / 39 / 6 / 6 / 8 | 40 | 2 | 550,9 |
| Taller, regreso | B | 1.962,6 | 58 / 24 / 3 / 1 / 3 | 20 | 3 | 330,9 |
| Taller, regreso | C | 62.404,4 | 0 / 3 / 79 / 10 / 7 | 33 | 1 | 31.692,3 |
| Taller, regreso | D | 2.036,4 | 35 / 11 / 8 / 9 / 11 | 35 | 2 | 330,9 |

**El problema de C aparece antes del 11.** Los engranajes 06–09 pasan juntos de 12.800 a 5.825.000. El piloto de taller insiste en pagarlos antes de volver al arco. Así mantiene el daño inicial en los árboles 11 a 13 de la primera vuelta. Las 79 compras del 14 muestran que se traslada la tanda. Es una prueba extrema de una prioridad rígida. Un jugador podría abandonarla mucho antes.

**Ensayo separado C-taller.** Recuperar esos cuatro precios baja la ruta de taller a 2.938,9 s en la primera vuelta y 2.022,2 s al regresar. El máximo por visita baja a 50 y 44 niveles respectivamente. Daño con apoyo conserva la ventaja con 1.331,9 y 1.130,6 s. Esta alternativa cuesta 766.657.532 en total. Antes de aprobarla conviene ensayar cómo reunir pequeñas mejoras en decisiones más visibles.

**Concentración y envíos.** En el regreso con daño, las tres compras más caras del 15 pasan del 100 % del gasto de ese árbol con B al 50 % con C. Los dos niveles de Atados abundantes suben los envíos de tres a seis y nueve flechas. En ese regreso se pueden pagar por primera vez durante el 11 y el 15. Se compran al entrar al 12 y el 19 en B, al 12 y el 20 en C. En la primera vuelta de C con daño, el primer nivel llega en el 13 y el segundo sigue pendiente al terminar.

**Presupuesto y registro histórico.** La [prueba de precios](../../tests/demo_prices.gd) verifica los cortes del plan con ingresos acumulados. Al cerrar el 11 con doble ingreso se pueden comprar 116 niveles en B y 87 en C. Priorizando lo más barato, el segundo atado se paga al cierre del 18 en B y del 19 en C. Priorizando atados se paga al cierre del 15 en ambas. Comprar al cierre puede adelantar un árbol frente a la visita al entrar. La traza privada confirma que se preservan las 173 compras de apertura observadas. Las 53 compras del 15 de la última vuelta pasarían de 67.398.078 a 131.957.805. La prueba también guarda, carga, devuelve y recompra por el importe histórico y el nuevo.

## Prueba de precios con las cartas de 0.23

**La variante F reduce la mayor tanda en las cuatro rutas.** Para el taller en la primera vuelta pasa de 76 a 39 compras en el 12. En esa misma vuelta con prioridad de daño cae de 47 a 37 en el 11 y de 40 a 13 en el 12. El piloto compra de 6 a 8 niveles por árbol entre el 13 y el 15. Antes compraba 4, 2 y 1. En el 15, la participación de las tres compras más caras cae del 100 % al 40,6 % del gasto en la primera vuelta y al 31,7 % al regresar.

| Apertura y vuelta | Total E / F con menús, s | Máximo de compras por visita E / F | Visitas con más de 20 compras E / F | Mayor intervalo sin compra útil E / F, s | Sin flechas del 7 al 11 E / F, s |
|---|---:|---:|---:|---:|---:|
| Daño, primera | 1.267,2 / 1.387,9 | 47 / 37 | 2 / 1 | 212,8 / 212,8 | 3,58 / 4,83 |
| Daño, regreso | 1.081,6 / 1.180,3 | 47 / 25 | 3 / 1 | 144,2 / 144,2 | 3,16 / 3,25 |
| Taller, primera | 3.613,2 / 3.731,8 | 76 / 39 | 2 / 2 | 809,2 / 809,2 | 1,25 / 1,25 |
| Taller, regreso | 2.375,7 / 2.458,7 | 58 / 35 | 3 / 2 | 486,9 / 486,9 | 0,75 / 0,75 |

El primer nivel de Atados abundantes se puede pagar durante el 11 y el segundo durante el 17, o el 15 al regresar. En E y F el piloto los compra al entrar al 12 y el 20 en primera vuelta, al 12 y el 19 al regresar. La ruta de daño sigue siendo más rápida. F alarga las cuatro rutas entre un 3,3 % y un 9,5 %.

**Una visita extra en el 11.** En la primera vuelta de taller, el piloto deja pasar unos 13 min 29 s sin compras útiles tanto en E como en F. Solo compra al cambiar de árbol y llega sin Lluvia de flechas. En [una prueba aparte](../../tests/workshop_visit.gd) se repitieron los diez primeros árboles de E y se volvió a comprar una vez durante el 11 al juntar 9.600 de savia.

| Segunda visita al 11 | Duración del 11 con menús | Tiempo activo entre la última compra útil del 11 y la primera del 12 | Compras al entrar al 12 |
|---|---:|---:|---:|
| Ninguna | 820,99 s | 809,22 s | 76 |
| Arco largo, que sube el daño base a 22, y Lluvia de flechas | 207,42 s | 186,48 s | 74 |
| Las dos anteriores y ocho compras más con el saldo disponible | 158,02 s | 133,85 s | 66 |

La visita reduce el tiempo de combate. Persisten los 463,14 s sin compras útiles entre el 10 y el 11 y la gran cantidad de compras al iniciar el 12. En la [prueba sin indicaciones](../../docs/distribucion/p1/observacion.md) conviene observar si el jugador vuelve a comprar durante el combate, decide reiniciar o se queda atascado.

**Presupuesto de D y F.** El [catálogo](../../scripts/upgrade_paths.gd) conserva los 114 nodos, 143 niveles y 772.454.805 de savia de B. Protege las 173 compras de apertura del registro original, los nueve primeros engranajes y todos los niveles con coste explícito. Reparte el gasto entre 62 niveles automáticos, incluidos diez cercanos al centro que no se usaron en esas aperturas. Los 17 más caros concentran el 84,2 % del coste total, frente al 92,0 % de B. Las 53 compras del 15 de la última vuelta costarían 120.219.002 de savia. Con doble ingreso y prioridad al nivel más barato se alcanzan 80 niveles al cerrar el 11, 120 al cerrar el 15 y 143 al cerrar el 20. Si se prioriza el segundo atado sigue alcanzando el presupuesto al cerrar el 15.

Para comparar en Windows, ejecutá el [lanzador](../../tests/windows/ensayo-demo.ps1) con `-Variante E` y después `-Variante F`. Cada perfil empieza de cero. Agregá `-Continuar` para retomar el último intento del mismo perfil.

## Reproducir

```powershell
godot --headless --path . --script res://tests/demo_prices.gd
godot --headless --path . --script res://practice/compare_routes.gd -- --prestige
godot --headless --path . --script res://practice/compare_adjustments.gd
```

La primera orden acepta `-- --recording` si está disponible el registro local original en `build/versiones/0.21.0/partida-completa/metricas/partida.jsonl`. La segunda comprueba las [rutas de orden fijo](lectura.md) y sus partidas. La tercera contrasta las 840 filas de las siete variantes. Añadí `-- --write` a esta última para regenerar el CSV. Se usa una instancia nueva por recorrido y copias independientes en los cortes, sin leer ni modificar la campaña del jugador.

En el CSV, `ruta` mide desde la entrada hasta la caída, incluidas las compras y la transición. `vacio` y `reserva` son cortes independientes. `walking_s` incluye viajes a la tienda y a los puestos, `waiting_s` la espera inmóvil por falta de suministros y `prep_s` el ahorro deliberado. `empty_s` puede superponerse con cualquiera de ellos. Una suelta que lleva el carcaj a cero suma un vaciado. La racha admite una pausa de hasta el mayor entre 0,35 s y 1,55 intervalos de tiro. Las tasas usan tiempo activo. `dispatches` cuenta envíos, `sent` y `landed` flechas despachadas y aterrizadas. `workshop`, `knot` y `seeds` cuentan flechas recogidas de puestos, roturas y semillas, blancos opcionales que dan munición. El piloto no se desvía a estos blancos.

`visits` separa las compras de cada visita con `|`. `top_three_pct` calcula la parte del gasto del árbol en las tres mayores, con cero si no hay gasto. `max_buy_gap_s` mide el máximo tiempo activo acumulado sin comprar mejoras que afectan el modelo, incluso si empezó en un árbol anterior. Excluye del cómputo de compras útiles el reembolso, que permite devolver compras, el salto al atado, que acerca al arquero a las flechas, y Una caricia, que permite acariciar a Pipo. `bundles_available` indica qué niveles llegaron a ser asequibles durante ese árbol.
