# Árbol de mejoras de la demo

**Prueba interna 0.15.0.** Esta guía recoge los precios de la partida actual y las mejoras que podés conservar al reiniciar mediante el prestigio. Para medir el balance, empezá una vuelta nueva o usá las [rutas de práctica regeneradas](../practice/results/lectura.md).

La partida recorre veinte blancos. En el 15, **La Horquilla** alterna tres bifurcaciones que sueltan pares de brotes. Acertar a uno transmite daño doble al tronco. Si tenés Lluvia de flechas, que añade tres impactos por flecha, el acierto también dirige esos impactos al tronco con daño normal. Elegís cartas en el 5, el 10 y el 15. El resumen final aparece cuando rompés el 20. La madera se oscurece desde el blanco 10. Para la prueba privada queda por medir cuánto agrega esta segunda mitad al tiempo de compras, diálogos y combate.

## Qué podés comprar

Pipo se sienta bajo el pino a la izquierda del taller. Acercate y apretá **E**. En el centro del mapa está el daño inicial gratis y a su alrededor están velocidad, precisión, taller y reembolso. Las compras descubren los vértices vecinos y van dibujando el arco, la flecha y el carcaj. Pasá el mouse por un nodo para ver qué hace, mové la rueda para acercarte a un tramo y arrastrá el fondo para recorrerlo. Las compras previas y la savia determinan qué podés comprar en cualquier blanco de la demo.

| Mejora | Necesitás tener | Precio por nivel en savia | Qué cambia |
|---|---|---|---|
| Daño por flecha | Desde el inicio | 0, 9, 14, 21, 31, 46, 69, 104, 156, 1.600 | Cada nivel suma el 20 % del daño base del arco. El arco de rama gana 2 por nivel. En el décimo salen hasta tres flechas en abanico con el daño completo de cada una. |
| Velocidad de ataque | Daño | 14, 21, 32, 48, 71, 107, 160, 240, 359, 539 | Cada nivel suma el 12 % de la cadencia base del arco equipado. |
| Arco rápido | Velocidad | 100 | Base de 11 de daño y 2,5 disparos por segundo. Con los diez niveles iniciales de velocidad llega a 5,5. |
| Arco largo | Arco rápido y los dos nodos de Suelta ágil que le siguen en la cuerda | 3.200 | Tercer arco. Base de 22 de daño y 2 disparos por segundo. Favorece el daño por flecha y comparte el mismo carcaj. |
| Ojo de veta | Daño | 14 | Acertar al punto débil pasa de ×1,5 a ×2 de daño. |
| Chispa de copa | Ojo de veta | 18 | Cada ocho aciertos, una descarga de 20 de daño base. |
| Golpe crítico | La primera Punta reforzada después de Chispa de copa | 400 | Cada disparo tiene un 10 % de probabilidad de duplicar el daño de las flechas de esa suelta. |
| Buena racha | Ojo de veta | 100 | Desbloquea el combo y su prima de savia. Un acierto común suma 0,05 y uno preciso suma 0,5. |
| Lluvia de flechas | Arco largo | 6.400 | Cada flecha que sale del carcaj llama otras tres al mismo lugar. Funciona con cualquiera de los arcos. |
| Tiro sostenido | Buena racha | 200 | A partir de la cuarta suelta seguida, cada flecha hace un 20 % más de daño mientras mantengas el ritmo. |
| Taller de flechas | Daño | 17 | El taller de la izquierda produce 1,25 flechas por segundo y lanza atados de tres a cuatro lugares del claro. |
| Rueda de savia | Taller | 21 | La producción base pasa de 1,25 a 2,5 flechas por segundo. El taller alterna los mismos cuatro sectores y envía tres flechas cada 1,2 segundos en lugar de cada 2,4. Los engranajes acortan algo más ese intervalo. |
| Carcaj de viaje | Taller | 7, 24 | Capacidad de 24 → 40 → 56 flechas antes de aplicar la recompensa de carcaj. |
| Recogida de hojas | Carcaj | 67 | El radio de recolección pasa de 1,5 a 2,25 metros. |
| Paso del porteador | Carcaj | 67 | Caminás un 6 % más rápido mientras llevás cuatro flechas o más. |
| Salto al atado | Recogida de hojas | 400 | Mirá hacia un atado en el suelo y saltá para llegar hasta él. Al saltar en otra dirección conservás el salto libre. |
| Recuperar savia | Daño | 6 | El clic derecho devuelve un nivel de un nodo y te reintegra lo que pagaste. |
| Una caricia | Las cuatro Puntas reforzadas de la rama de reembolso y daño 10 | 3.276.800 | Acercate a Pipo y apretá **R**. Inclina la cabeza y mueve la cola. |

### Las mejoras de los tramos y sus extremos

En los tramos intermedios, cada vértice es una compra de un nivel. Cuanto más lejos queda de la raíz por su cadena de requisitos, mayor es su precio. El tooltip muestra el costo exacto. Dos mejoras del borde del dibujo ofrecen varios niveles en el mismo nodo.

| Mejora | Dónde aparece | Precio en savia | Qué cambia |
|---|---|---|---|
| Punta reforzada | 31 vértices | 34–273.067 por vértice | Suma 1 al daño de la flecha antes de aplicar los multiplicadores. |
| Suelta ágil | 36 vértices | 67–136.534 por vértice | Suma un 2 % de la cadencia base del arco. |
| Engranaje del taller | 24 vértices | 67–34.134 por vértice | El taller produce 0,025 flechas más por segundo. |
| Semillas aladas | Primer engranaje de la rama que baja de la Rueda de savia hacia el fondo del carcaj | 200 | Habilita tandas de tres semillas con caídas de 8, 9 y 10 segundos. Cada acierto deja cuatro flechas para recoger. Si acertás las tres, la última deja 16, lo que lleva la cosecha total a 24. El taller mantiene los 0,025 flechas/s de este engranaje. |
| Ballesta del claro | Después de los cuatro engranajes que bajan desde la Rueda hacia el extremo derecho de la flecha | 3.200 | Instala una ballesta a la derecha del sendero y suma otras 0,025 flechas/s al taller. |
| Potencia multiplicada | Extremo de la rama que pasa por Golpe crítico | 6.400, 102.400, 1.638.400 | Cada nivel multiplica el daño que ya tiene la flecha por 1,2. Los tres juntos aplican ×1,728. |
| Disparo adicional | Después del arco largo | 409.600, 819.200, 1.638.400, 3.276.800, 6.553.600, 13.107.200, 26.214.400, 52.428.800 | Suma un disparo por segundo por nivel, para cualquiera de los tres arcos. |

Al devolver un nivel conservás las otras compras. Para comprar otro nivel vuelven a contar los requisitos que tengas en ese momento. Los arcos comparten munición. Devolver capacidad con el carcaj lleno te deja gastar las flechas que ya cargaste. Los atados en el aire y en el suelo se conservan si devolvés el taller.

**Cargar la ballesta.** Acercate al depósito y apretá **E**. Cada toque pasa hasta la mitad de las flechas que llevás, redondeando hacia abajo y respetando las doce plazas del depósito. La banderita baja indica que está vacío. La ballesta dispara una flecha cada dos segundos y hace ocho de daño base, multiplicados por la potencia del blanco. Sus tiros pagan savia por el daño efectivo. En el quinto blanco apunta a una mitad viva y en el décimo espera cuando hace falta acertar a la cavidad encendida. Si devolvés la mejora, recuperás las flechas que entran en el carcaj y el resto queda al pie del tronco.

## Ritmo y prueba de juego

Cada árbol tiene un presupuesto fijo de savia. El daño efectivo reparte el 90 % redondeado hacia abajo. Al romper el árbol cobrás el resto una sola vez, incluso si tiene dos mitades. En el primero son 18 por daño y 2 por rotura. Con Buena racha, los impactos manuales ganan además una prima que llega hasta un 50 % de su parte por daño cuando el combo alcanza ×6.

Hay **113 nodos y 141 niveles por 110.677.227 de savia**. El ingreso base acumulado llega a **11.207** al entrar al décimo blanco y a **57.890.883** al romper el último, incluidos 1.966.080 del cierre. La vida y el daño siguen como en 0.14.0. En partidas antiguas conservás el saldo entero y las compras a su precio histórico de devolución. A partir de la carga, el cobro corresponde a la vida restante y la próxima rotura. El resto fraccionario del antiguo cambio de ocho puntos por savia deja de aplicarse.

Acertar a la diana temporal del tronco aplica el daño de punto débil a ese impacto y consume la marca. El carcaj conserva las flechas restantes. Al entrar al sexto blanco hay una oportunidad de siete segundos.

El combo aparece debajo de la savia, arriba a la derecha, e indica cuándo empieza a bajar. Abajo a la izquierda se ve cuánta munición queda sobre la capacidad del carcaj. Con disparo triple, lluvia y tres flechas en el carcaj, una suelta produce tres flechas en abanico y nueve adicionales desde arriba. Los huecos del jefe se abren con un acierto directo o un golpe de rama en la raíz correspondiente.

Al romper el blanco 15, elegís entre **Ojo de búho** (+0,5 al multiplicador del punto débil), **Paso ligero** (+15 % de velocidad al caminar) y **Cosecha doble** (16 flechas al pie de cada árbol roto).

Para la prueba privada, observá el primer cambio de táctica después de la carta del quinto blanco y qué hace el jugador cuando se queda sin flechas. En el registro de una partida nueva podés cotejar la duración de la vuelta con el tiempo activo, los niveles comprados y el saldo al entrar al décimo, y el daño efectivo de arco y ballesta.

## Cambios de balance previstos

Queda por revisar cuánto gasto se concentra en los últimos niveles de Disparo adicional y cómo agrupar los vértices repetidos de daño, cadencia y taller. También se estudia que la racha mejore el daño una vez por suelta y que al reembolsar un nodo se devuelvan los hijos que dependan de él. [Modelo de precios y de ingreso de savia](curvas-de-costes-incrementales.md)

**Disparo triple en Daño 10** permite soltar hasta tres flechas juntas al llegar al décimo nivel de la compra, aunque estés en otro blanco. En el primer impacto que quita vida aparece una cifra que suma el daño efectivo de esa suelta, incluso si acierta en dos mitades distintas. Tres aciertos de 20 muestran 60 si queda vida suficiente. Si uno falla, muestran 40. Cada abanico tiene su propia cifra aunque actives la agrupación de impactos cercanos. La lluvia de flechas que cae desde arriba y las demás fuentes se muestran aparte. Sigue en estudio gastar menos munición por abanico mediante prestigio. [Decisiones de combate y pendientes](decisiones-pendientes.md)

**Otras diferencias de diseño con la build de esta guía.** Cosecha doble, que hoy da 16 flechas como carta de rotura, pasa a una compra con un botín mayor por árbol completo. El [índice para revisar todas las mejoras](lista-de-mejoras.md) indica qué se puede probar hoy y qué sigue en diseño.

## Mejoras de prestigio y Atlas extendido

En el resumen del árbol 20, **Hablar con Brizno** abre el árbol de prestigio. La primera vez recibís tres medallas y las siguientes, una. Cada nodo cuesta dos. Podés combinar un 50 % más de daño del arco, un 50 % más de sueltas por segundo y el doble de savia, incluida la rotura. Al confirmar volvés al árbol 1 con las mejoras elegidas y el saldo. Entre vueltas podés reasignar las medallas invertidas. Los récords, los ajustes y los relatos escuchados se conservan. Las siguientes líneas siguen en estudio.

| Línea | Qué cambiaría para quien abre el Atlas en la vuelta siguiente |
|---|---|
| Acceso a nuevas ramas | Una inversión permanente puede habilitar compras de savia en un Atlas extendido. La quemadura acumulable es candidata principal. También se estudia un segundo árbol al completar el dibujo de arco y carcaj y disponer del prestigio necesario. |
| Suministro y munición | Se probarían producción mayor o segundo taller, recarga de emergencia y una herencia de inicio intercambiable. Candidatas adicionales: abastecimiento automático de ballesta y triple con menor gasto, hasta una flecha por las tres. |
| Daño y progresión | Propuestas de daño por metro, daño porcentual de vida, rayo solar y bonos permanentes de daño, cadencia o ingreso. El láser queda para el extremo tardío, por ubicar con pruebas. |
| Gestión de la siguiente vuelta | Reservar una carta conocida, posible nuevo sorteo, acelerar el juego, comprar por precio ascendente y medallas adicionales por cada X de savia mantenida al reiniciar. Ese bono hipotético se evalúa aparte de la base por profundidad. |
| Pipo y Brizno | La caricia a Pipo pertenece a la primera progresión. Hay interés en reacciones afectivas posteriores. Brizno funciona como tienda y vehículo para relatos escritos por el autor en el juego tardío. |

El [catálogo editable](catalogo-de-mejoras-potenciales.md) conserva las 65 fichas y su estado. [Prestigio](prestigio.md) distingue qué se acumula, qué se reinicia y qué falta definir por familia. [Sistemas y cartas](mejoras-y-economia.md) detalla la baraja y [próximas tareas](proximas-tareas.md) identifica qué debe probarse para la demo.
