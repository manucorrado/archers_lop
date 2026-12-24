# Tres estrategias desde cero con los ajustes de la demo

La [comparación de consumo y precios](ajustes-021.md) usa otras dos rutas que también compran los niveles más baratos del Atlas, el mapa de mejoras de una vuelta. Acá se mantiene el orden fijo de compras de las tres estrategias de 0.21.0. En 0.23.0 el disparo triple lanza tres proyectiles con una flecha y cambian las cartas, que dan ventajas hasta el próximo reinicio. El piloto elige Manantial (+30 % de producción) en el 5, Hojas imantadas (+2 m de recogida) en el 10 y Pulso de liebre (+50 % de sueltas por segundo) en el 15.

El piloto recorre los veinte árboles con la semilla 1129 y el estado inicial de una partida nueva. Las tres rutas empiezan con 24 flechas, compran el primer nivel gratuito de daño por flecha y pagan 17 savias por el taller, que produce atados para recoger. Al llegar al árbol 3 tienen las mismas 26 savias y las mismas seis compras disponibles.

* La ruta de **taller** compra la rueda, que lanza tres flechas con el doble de frecuencia base, y amplía el carcaj y el radio de recogida. Completa nueve engranajes, que aumentan la producción, antes de invertir en daño.
* La ruta de **daño** ahorra para el décimo nivel. Esa compra desbloquea el disparo triple, que lanza tres proyectiles por una flecha. Compra después más cadencia y el arco rápido, que permite varias sueltas por segundo.
* La ruta de **daño con apoyo** sigue la apertura de daño hasta conseguir el arco rápido. Entonces compra la rueda, las dos ampliaciones del carcaj y el radio de recogida. Sirve para separar el efecto de priorizar daño del coste de pasar toda la vuelta con el suministro inicial.

En 0.21 cambiar de árbol ya no aumenta el daño de las armas. La vida de cada árbol se ajustó para conservar el ritmo anterior y la savia total por árbol se mantiene. A partir del 10, los mismos 1.000 puntos de daño efectivo pagan cada vez más savia. [Tarifas y migración](../../docs/curvas-de-costes-incrementales.md).

Las tres rutas visitan a Pipo, el perro que abre la tienda, al empezar cada árbol si les alcanza para la siguiente compra prevista. Una vez elegido el camino compran en el orden de [la política del piloto](../route_pilot.gd). Más adelante buscan el arco largo, que aumenta el daño base por flecha, y la lluvia de flechas, que añade tres proyectiles gratuitos por proyectil directo. Para aislar la decisión de compra aplican el mismo orden de preferencia a las cartas ofrecidas, cuyos efectos modifican la vuelta.

| Ruta | Hasta el 20 con menús en 0.21 | Hasta el 20 con menús en 0.23 | Tiempo activo hasta el 20 | Tiempo activo en el 11 | Tiempo sin flechas en el 20 |
|---|---:|---:|---:|---:|---:|
| Daño con apoyo | 1 h 59 min 32 s | **45 min 24 s** | 44 min 48 s | 2 min 12 s | 2 min 48 s |
| Taller | 2 h 40 min 05 s | 1 h 15 min 41 s | 1 h 15 min 02 s | 19 min 58 s | 3 s |
| Daño | 3 h 49 min 04 s | 1 h 20 min 23 s | 1 h 19 min 49 s | 2 min 08 s | 8 min 46 s |

En esta simulación conviene priorizar daño y después invertir 119 de savia en suministro. La ruta de taller ya puede comprar daño antes de la barrera del 11. La de daño puro sigue pasando buena parte del último combate sin flechas. La estrategia de compra y la semilla son las mismas que en 0.15, cuando la ruta con apoyo llevaba 6 h 45 min activas. Ninguna compra Buena racha, que ahora aumenta el daño al encadenar aciertos. Probar esa compra, visitar la tienda durante el combate o cambiar de carta puede adelantar el cierre.

El piloto se limita a su plan de compras. Estas tres rutas omiten **Atados abundantes**, la mejora que aumenta la producción y las flechas de cada envío del taller. Para comparar sus dos niveles con el primer reinicio tras el 10, ver [Ritmo hasta el árbol 20](../../docs/ritmo-demo.md). La ruta con apoyo termina con 484.448.257 de savia. La duración real se debe contrastar jugando.

## Repetir y jugar

Desde la raíz del proyecto, con Godot 4.7.2, ejecutá la comparación. Tarda unos segundos aunque las partidas simuladas duren horas. El proceso devuelve un error si cambian los resultados guardados o alguno de los estados deja de cargar.

```powershell
godot --headless --path . --script res://practice/compare_routes.gd
```

La comprobación compara cada fila y los dos escenarios con los archivos guardados. También avisa si la ruta con apoyo deja de ganar. La [duración de dos horas dejó de ser un requisito de la demo](../../docs/ritmo-demo.md).

### Cuánto cuestan las repeticiones

Añadí `-- --prestige` al comando para continuar la ruta con apoyo usando los reinicios reales del modelo. El prestigio permite conservar mejoras al volver al primer árbol. Esta comparación posterga hasta el 20 el cobro de las tres medallas disponibles desde que cae el 10. Solo como ajuste provisional de la demo, después podés acumular las de los hitos 5, 10 y 15 sin retirarte entre ellos. Cada mejora cuesta dos.

| Tramo | Qué se prueba | Duración con menús |
|---|---|---:|
| Primera vuelta hasta el 20 | Comprar un 50 % más de daño del arco y guardar una medalla | 45 min 24 s |
| Segunda hasta el 15 | Cobrar tres medallas y sumar dos mejoras que duplican el ingreso de savia y aumentan un 50 % las sueltas por segundo | 15 min 44 s |

Las tres mejoras se reúnen a **1 h 01 min 07 s**. El ensayo histórico de 0.16 con las caídas más cortas y el reparto anterior exigía cuatro cierres, con daño desde la segunda vuelta y doble ingreso desde la tercera. Llevaba **5 h 55 min 42 s**.

Desde ese mismo retiro, el comando compara **dos alternativas** para volver al 20 con las tres permanentes. Cada fila suma un solo regreso a las primeras dos vueltas.

| Compras en el regreso | Regreso al 20 | Tiempo acumulado | Margen hasta cuatro horas |
|---|---:|---:|---:|
| Repetir daño con apoyo | 27 min 30 s | 1 h 28 min 37 s | 2 h 31 min 23 s |
| Completar el Atlas | 11 min 12 s | **1 h 12 min 19 s** | **2 h 47 min 41 s** |

Para completar el Atlas, el piloto mantiene la apertura con apoyo y compra Buena racha al habilitar la precisión. Después de conseguir la lluvia, compra siempre el nivel habilitado más barato, incluidos los dos de Atados abundantes. Se desempata por identificador. Visita la tienda al inicio de cada árbol y paga con lo que ya ganó. Durante el 20 vuelve una vez si ya alcanza para todos los niveles pendientes. Con el doble de ingreso puede completar los **143 niveles** antes de romperlo. El ensayo falla si queda alguna compra pendiente. Tras la rotura conserva 650.400.199 de savia.

Con la misma semilla y el mismo orden de prioridades para completar el Atlas, una vuelta al 20 **sin mejoras permanentes** tarda **21 min 07 s** y compra 136 niveles. Con las tres activas tarda **11 min 12 s** y compra los 143. Ir sin ellas lleva **1,89 veces** el tiempo. Esta comparación aísla una vuelta. Para validar la campaña hace falta contar también cuánto cuesta conseguir las ventajas y comparar el mismo contenido hasta el final.

Para los treinta árboles previstos quedarían en promedio **335 segundos por árbol**, incluidos menús, si el jugador sigue esa segunda ruta y puede continuar directamente tras el 20. Es un presupuesto de diseño. Todavía faltan esos árboles y medir lectura, decisiones y puntería reales. El reloj incluye los menús de compra y cartas descritos abajo y omite el tiempo que lleve decidir los dos reinicios. La [guía de economía](../../docs/curvas-de-costes-incrementales.md) recoge qué revisar antes de ampliar la campaña.

### Regenerar las partidas de práctica

Para regenerar las dos instantáneas y la tabla tras un cambio de reglas, añadí `-- --write`. En la sala de práctica podés cargar **Taller** y **Daño** para jugar el mismo árbol 8 con la vida completa y las compras, flechas, posición y atados que cada ruta consiguió hasta ese momento. El tercer recorrido solo se compara en la tabla. En la ruta de daño fijate cuánto dura el primer carcaj y cuántas sueltas de tres conseguís encadenar. En la de taller observá cuánto tardás en encontrar flechas cuando las necesitás.

## Qué mide la tabla

[La comparación](comparacion.csv) tiene una fila por árbol y ruta. `active_s` incluye caminar y recoger. `total_s` suma los tiempos de menú del piloto. `empty_s` cuenta los segundos con el árbol vivo y el carcaj vacío. `saving_s` cuenta el tiempo activo durante el que seguía faltando savia para la compra prevista. `walking_s` incluye los recorridos para comprar y recoger. Estos tiempos pueden solaparse. Los saldos de entrada y salida cuadran con el ingreso y el gasto bruto de cada fila. Los campos de daño contabilizan la vida efectivamente quitada por el arco y por Chispa, la descarga que golpea cada ocho aciertos manuales.

Los precios, requisitos, daño, capacidad, azar, fases, producción, stocks y regalos se resuelven con las [reglas del juego](../../scripts/run.gd). Desde 0.17 cada transición entre árboles espera 1,65 s a que caiga el tronco. El piloto camina en línea recta a la velocidad del arquero y recoge dentro del radio real de los sectores. Se detiene para apuntar. Cuando vacía el carcaj, busca el atado disponible más cercano y dispara desde allí. Apunta al objetivo temporal cuando está activo, a la mitad viva del árbol partido o al hueco encendido del árbol 10. Se supone que las flechas laterales alcanzan la madera y se aproxima el tiempo de vuelo por distancia. Abrir la tienda toma 0,8 s, cada compra 0,4 s y elegir una carta 2 s en el reloj simulado. Se omiten el tiempo de lectura del jugador, las colisiones al caminar, la recarga de la ballesta y los desvíos para disparar a semillas o a los brotes móviles del árbol 15.

La lectura jugable se decide repitiendo los dos tramos jugables y anotando qué cambió al apuntar, recoger y volver a disparar. La última fila de cada ruta cuantifica el coste de llevar esa misma estrategia hasta el árbol 20.
