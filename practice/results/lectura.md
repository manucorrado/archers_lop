# Dos partidas desde cero

El piloto recorre los veinte árboles con la semilla 1129 y el estado inicial de una partida nueva. Las dos rutas empiezan con 24 flechas, compran el primer nivel gratuito de daño por flecha y pagan 17 savias por el taller, que produce atados para recoger. Al llegar al árbol 3 tienen las mismas 105 savias y las mismas seis compras disponibles.

* La ruta de **taller** compra la rueda, que fabrica más flechas y lanza lotes mayores, y amplía el carcaj y el radio de recogida. Completa nueve engranajes, que aumentan la producción, antes de invertir en daño.
* La ruta de **daño** ahorra para el décimo nivel. Esa compra desbloquea el disparo triple, que consume hasta tres flechas por suelta. Compra después más cadencia y el arco rápido, que permite varias sueltas por segundo.

Las dos rutas visitan a Pipo, el perro que abre la tienda, al empezar cada árbol si les alcanza para la siguiente compra prevista. Una vez elegido el camino compran en el orden de [la política del piloto](../route_pilot.gd). Más adelante ambas buscan el arco largo, que aumenta el daño base por flecha, y la lluvia de flechas, que añade tres proyectiles gratuitos por flecha gastada. Para aislar la decisión de compra aplican el mismo orden de preferencia a las cartas ofrecidas, cuyos efectos modifican la vuelta.

## Repetir y jugar

Desde la raíz del proyecto, con Godot 4.7.2, ejecutá la comparación. Tarda unos segundos aunque las partidas simuladas duren horas. El proceso devuelve un error si cambian los resultados guardados o alguno de los estados deja de cargar.

```powershell
godot --headless --path . --script res://practice/compare_routes.gd
```

Para regenerar las dos instantáneas y la tabla tras un cambio de reglas, añadí `-- --write`. En la sala de práctica podés cargar **Taller** y **Daño** para jugar el mismo árbol 6 con la vida completa y las compras, flechas, posición y atados que cada ruta consiguió hasta ese momento. En la ruta de daño fijate cuánto dura el primer carcaj y cuántas sueltas de tres conseguís encadenar. En la de taller observá cuánto tardás en encontrar flechas cuando las necesitás.

## Qué mide la tabla

[La comparación](comparacion.csv) tiene una fila por árbol y ruta. `active_s` incluye caminar y recoger. `total_s` suma los tiempos de menú del piloto. `empty_s` cuenta los segundos con el árbol vivo y el carcaj vacío. `saving_s` cuenta el tiempo activo durante el que seguía faltando savia para la compra prevista. `walking_s` incluye los recorridos para comprar y recoger. Estos tiempos pueden solaparse. Los saldos de entrada y salida cuadran con el ingreso y el gasto bruto de cada fila. Los campos de daño contabilizan la vida efectivamente quitada por el arco y por Chispa, la descarga que golpea cada ocho aciertos manuales.

Los precios, requisitos, daño, capacidad, azar, fases, producción, stocks y regalos se resuelven con las [reglas del juego](../../scripts/run.gd). El piloto camina en línea recta a la velocidad del arquero y recoge dentro del radio real de los sectores. Se detiene para apuntar. Cuando vacía el carcaj, busca el atado disponible más cercano y dispara desde allí. Apunta al objetivo temporal cuando está activo, a la mitad viva del árbol partido o al hueco encendido del árbol 10. Se supone que las flechas laterales alcanzan la madera y se aproxima el tiempo de vuelo por distancia. Abrir la tienda toma 0,8 s, cada compra 0,4 s y elegir una carta 2 s en el reloj simulado. Se omiten el tiempo de lectura del jugador, las colisiones al caminar, la recarga de la ballesta y los desvíos para disparar a semillas.

La lectura jugable se decide repitiendo los dos tramos y anotando qué cambió al apuntar, recoger y volver a disparar. La última fila de cada ruta cuantifica el coste de llevar esa misma estrategia hasta el árbol 20.
