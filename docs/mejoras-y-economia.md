# Sistemas de mejoras, economía y cartas

**Prueba interna 0.21.0.** Desde el primer árbol, **E junto a Brizno** abre la Vidriera del alba. Ahí ves las mejoras que se conservan al reiniciar y tu saldo de medallas. Otra pulsación de **E** abre el relato disponible. **Esc** vuelve al claro. Las primeras tres medallas se ganan al romper el árbol 10. Podés cobrarlas en el resumen o seguir al 11 y volver a Brizno. En vueltas posteriores también podés cobrar las medallas pendientes con Brizno. El reinicio requiere confirmación.

**Daño y savia.** Cambiar de árbol ya no potencia los ataques. Ajustamos la vida para conservar el ritmo y mantuvimos el presupuesto de savia de cada árbol. El daño efectivo paga cerca del 90 % y la rotura completa el resto. La gota junto al saldo muestra el avance hasta el próximo punto de savia. Del 10 al 20, el mismo daño rinde cada vez más. Buena racha potencia las próximas flechas al acertar seguido. [Vida, pagos y partidas anteriores](curvas-de-costes-incrementales.md)

**Compras de la vuelta.** El Atlas reúne [114 nodos y 143 niveles por 772.454.805 de savia](arbol-de-la-demo.md). Rueda de savia duplica la frecuencia base de envío. Atados abundantes aumenta las flechas de cada envío de 3 a 6 y luego a 9, por 400.000 y 32.000.000 de savia. Requiere llegar al árbol 11 y comprar Recogida de hojas, que amplía el radio para levantar flechas. Precios en prueba. [Rutas de referencia](../practice/results/lectura.md) · [Mediciones con retiro temprano](ritmo-demo.md)

**Campaña posterior a la demo.** El prestigio conserva mejoras al reiniciar con Brizno. Esas ventajas deben ser necesarias para alcanzar el 100 % en unas cuatro horas. Sin ellas, superar las mismas barreras debe llevar muchísimo más. Ampliar las tres ramas del ensayo y sustituir las medallas provisionales del 5, 10 y 15 posteriores al primer retiro. [Inventario y prueba de ritmo](prestigio.md) · [Economía](curvas-de-costes-incrementales.md) · [Salida de la demo](salida-demo.md)

## Diseño del 28 de noviembre y referencia histórica

**Build jugable** describe el código de `654bd1f`. **Acordado** describe qué se quiere construir. **Prueba** señala una alternativa o cifra que necesita juego real. **En revisión** conserva una idea sobre la que todavía falta una decisión. **Retirado** la saca de la planificación activa y conserva su motivo. Los IDs remiten a las respuestas del grill. Las 24 cartas de la tabla son diseños individuales con estados distintos.

| Para encontrar | Documento |
|---|---|
| Lista corta para revisar con el autor: nombre, qué hace y estado | [Lista de todas las mejoras y prestigios](lista-de-mejoras.md) |
| Precios, efectos, requisitos y cartas que podés probar hoy | [Árbol de la demo](arbol-de-la-demo.md) |
| Las 65 fichas, sus antecedentes y las decisiones de arco, fuego, precisión, taller y movimiento | [Catálogo editable](catalogo-de-mejoras-potenciales.md) |
| Modelo numérico de precios, vida, ingreso, logística y pruebas por ruta | [Rebalanceo económico](curvas-de-costes-incrementales.md) |
| Cómo se ganan y gastan las medallas y qué habilitan | [Prestigio](prestigio.md) |
| Qué significa una idea dudosa, qué alternativas compiten y qué se retiró | [Decisiones pendientes](decisiones-pendientes.md) |

## De dónde viene el poder

Las compras regulares abren mecánicas por inversión y requisitos del Atlas. Las cartas especializan la vuelta. Las compras permanentes de prestigio se acumulan y pueden habilitar nuevas compras de savia, incluida una extensión del Atlas. El total del nuevo árbol debe superar lo asequible en los veinte árboles actuales. Se acepta una ruta muy fuerte al final de la demo y varias rutas razonables deben poder disfrutar ese pico. Los actos sirven para comparar tiempos cuando sea útil. El número de árbol identifica el progreso y los hitos. [A01–A09 y progresión](PRD.md) · [Árbol extendido y barreras](prestigio.md)

Las flechas se producen, caen al suelo, se llevan en el carcaj y se pueden transferir a un depósito. La **savia** paga la progresión de esta vuelta. Las **Medallas de prestigio**, nombre provisional, acreditan progreso permanente. Una mejora de más daño puede adelantar el cobro de la savia; una logística que te devuelve antes al blanco también. Para elegir precios se mide el ciclo completo. Una mejora cuyo único efecto es producir más puede tener poco valor cuando la munición ya se queda sin transportar. [Curvas, pagos e interacciones](curvas-de-costes-incrementales.md)

## Combo, diana, savia y reembolso

| Grill | Decisión de diseño | Ejemplo o comprobación |
|---|---|---|
| C01–C03, C0X | Buena racha se compra. Contar una vez por suelta y usar el mejor acierto. En 0.16 la racha aumenta el daño de las próximas flechas directas. Un techo tardío mucho mayor sigue en estudio. | Tres flechas acertadas del mismo clic cuentan una suelta. Con un pago proporcional a vida efectiva, más daño acelera el ingreso hasta llegar a la siguiente fase. Se ensaya +2,5 puntos porcentuales por acierto o +5 por precisión u oportunidad, hasta +50 %. La prima de savia se retiró. |
| C04–C06, M08 | **Relevo tras recoger** da 1 s de gracia antes de la caída del combo de aciertos al levantar flechas. Puede activarse una vez por sector cada X segundos. Cada sector lleva su propia espera. La gracia al entregar flechas a una ballesta es una mecánica separada. | Si levantás dos porciones en el mismo sector antes de X, solo la primera otorga la gracia. Otro sector habilitado puede activarla. Medir X y qué pasa si recogés de nuevo mientras el segundo anterior todavía corre. |
| C07–C09, O03 | **Diana de veta** es la oportunidad temporal sobre el tronco. Su único premio en el diseño acordado es daño. Desde 0.15 se aplica el daño de punto débil al impacto y se eliminó la devolución de munición. Tampoco se añade savia por el primer golpe a una mitad ni por llevar munición a los puestos. | Una oportunidad paga una vez. Queda elegir cuánto daño aporta y si se aplica al acierto o en una breve ventana posterior. Distinguir esta diana temporal de la grieta visible en la madera. |
| C10–C14 | Probar el reparto 90 % por daño y 10 % por rotura. El precio fijo de las mejoras crece con la profundidad de la rama y alcanza varios millones de savia por compra en los extremos tardíos. Los ingresos del tramo acompañan para conservar tiempos de ahorro jugables. | Comparar dos rutas a igual tabla y cuánto se tarda en pagar el triple o un arco. En la familia de cartas económicas probar también +X % al ingreso total. [Precios, flujo de savia y rutas](curvas-de-costes-incrementales.md). |
| C15–C17 | Conservar licencia barata, clic derecho por un nivel y reintegro de lo realmente pagado. **Preferencia a validar:** devolver automáticamente las compras que pierden sus requisitos al reembolsar al padre. | Previsualizar nodos, niveles y suma a devolver. Decidir el caso con dos caminos válidos. Preservar exceso de carcaj, atados en vuelo/suelo y flechas de un puesto desmontado. En la build actual se conservan los hijos. |
| C18 | Medir por separado ahorro, saldo suficiente y viaje a Pipo. Primera calibración con el autor, luego con jugadores de itch. | Distinguir una espera impuesta por el precio de un jugador que posterga una compra porque eligió seguir disparando. |

## Ballestas

| Grill | Qué se diseña y qué sigue abierto |
|---|---|
| B01 | **Cargar la ballesta** intenta llenar el depósito en una interacción usando como máximo la mitad de las flechas que llevás al empezar. Con 100 flechas y 20 plazas libres dejás 20. Con 100 y 60 plazas dejás 50. En la prueba se redondea la mitad hacia abajo cuando la cantidad es impar. Observar si esta regla invita a pulsar E varias veces por obligación. El ensayo de media carga está activo en 0.15. |
| B02, B05 | Probar dos puestos fijos, tiro lento y fuerte y una compra que aumente mucho el daño y cambie el aspecto de la ballesta. Aclarar si «prefiero 2» en B05 se refería a dos puestos o a la alternativa de duplicar el daño. |
| B03, B04 | Probar el primer aumento de depósito de +8 plazas y la carta aceptada de +12 por puesto. La capacidad ampliada aumenta la autonomía entre visitas. Usar primero el tope del 50 % al cargar y revisar con la prueba si hace falta ajustar manualmente la reserva. |
| B06–B07 | Sin necesidad actual de repartir entre vecinos. Se retira la ráfaga tras cargar. Comparar en su lugar daño que crece con la proporción de depósito **vacío** o **lleno**. Un caso invita a apurar el depósito, el otro premia mantenerlo abastecido. |
| B08–B11 | Apuntado automático al centro del árbol o de la parte viva más cercana. Simplificar selección de lado y órdenes. Priorizar dos ballestas, máximo cuatro mejorables y con ubicación fija. Conservar como candidata de prestigio el abastecimiento automático y definir su fuente de flechas. |
| B12 | Depósito vacío legible a distancia con banderita roja y/o brillo. Comprobarlo con destellos reducidos y durante fuego rápido. |

## Oportunidades del claro

| Grill | Tratamiento acordado o propuesto |
|---|---|
| O01–O03 | La mejora de frecuencia acorta la espera de blancos opcionales. Primera aparición garantizada por tipo; ensayar 15–25 s entre oportunidades y 45–75 s entre sucesos elegibles. En la diana temporal del tronco aplicar únicamente el premio de daño de C07. |
| O04–O06 | Semillas aladas requiere compra. Rediseñar modelo, animación, recompensas y cantidad. Empezar por trayectoria y altura de caída. Probar por separado mejorar el premio de cada acierto y el multiplicador por completar todas. Base actual para comparar: tres semillas de 8, 9 y 10 s, premios totales 4, 8 o 24 según cuántas acertás. |
| O07–O08 | **Nudo áureo** es el blanco lateral dorado: debe existir y cada acierto válido da savia una vez por aparición. En revisión queda el **alijo o cajón colgado**, un suministro que se abre con un tiro o cae al cortar su soga. |
| O09–O11 | Una secuencia de marcas podría devolver flechas por acierto. En revisión quedan el atado al viento, que podés soltar sobre tu recorrido, y la hilera de brotes, objetivos laterales que se podrían alinear de un tiro. La hilera es independiente del jefe con brotes aprobado en J05. |
| O12–O14 | **Floración dorada** es la prueba de dos apariciones del blanco que paga savia, originalmente a lados opuestos. Calibrar el pago total del par y cuánto compensa dejar de disparar al tronco. La tormenta se rediseña como un rayo solar que cae del cielo, posible prestigio. La caravana de alijos se retira. |
| O15–O16 | Base con una aparición manejable a la vez y avance posible ignorando las opcionales. Para la prueba inicial, evitar repetición inmediata cuando haya alternativas y suspender nuevas apariciones en fases delicadas del jefe. Mejora muy tardía para superponer muchos eventos y llevar el claro al caos deliberadamente. Probar si se sigue viendo el tronco y dónde vale la pena apuntar. |

## Chispa, estados y reloj de efectos

| Grill | Diseño y prueba |
|---|---|
| E01 | Rediseñar Chispa. Un rayo pequeño viaja a un **atado en el suelo** y encanta esas flechas con probabilidad de disparar un rayo al usarlas. Poder dejar un lote para que se cargue introduce una decisión de ruta. Falta definir disparador, selección, duración, probabilidad y conservación al recoger solo parte. |
| E02–E03 | Probar cadena de rayos a partir de las flechas encantadas. Retirar la antigua Tormenta de copas que añadía tres rayos por contador. Para un único tronco entero hay que definir a qué puede saltar una cadena. |
| E04–E06, E08 | **Lluvia de bellotas** queda aprobada para prototipo: cuatro impactos descendentes de daño, agrupados en una ventana breve aleatoria de 0,5 a 1,5 s. Candidata a habilidad activable con tiempo de recarga. **Semillas aladas** son objetivos para derribar y recoger munición. Se archivan Hojas en hoz (barrido de partes), meteorito (impacto de área) y ciclón (barrido de área) por la escasez de blancos simultáneos. Remolino de raíces continúa en descarte. |
| E07, E09–E10 | Unificar el gran rayo del cielo y Sol del claro en el rayo solar. Reevaluar azar frente a carga según la Chispa nueva. Repetir un ataque especial depende de que primero se diseñe uno que se pueda repetir. |
| E11–E13 | Admitir compras de potencia e intervalo individuales por efecto y algunas globales, por ejemplo daño de todos los efectos. Los relojes avanzan en combate y al recoger aunque no haya habido acierto reciente. Se detienen en menús, cartas y tramos sin blanco. Dejar al menos un encuentro para reconocer cada fenómeno nuevo. |
| F, H, Y | Fuego acumulable por parte, probablemente habilitado con prestigio; eco fantasmal y eventual marca necrótica; congelación experimental que acumula daño y lo libera multiplicado al terminar. El dato de daño efectivo se registra al quitar vida. Contabilizar por origen para comparar rutas y evitar acreditar el mismo daño dos veces. [Detalles y descartes](catalogo-de-mejoras-potenciales.md) |

## Decisiones sobre las 24 cartas

Todas las cifras propuestas pasan por balance. La primera oferta de la build tiene tres cartas fijas; la elección posterior, la elegibilidad, el orden de ampliación y el catálogo definitivo siguen en revisión. La oferta se guarda tal cual al cerrar y se excluyen las cartas ya elegidas en esa vuelta. Se evalúa una compra de prestigio para volver a sortear entre cartas elegibles. En un último jefe la producción puede seguir siendo útil si todavía hay tiempo de recoger y disparar. [D25–D27 y dudas](decisiones-pendientes.md)

| ID y carta | Efecto de referencia | Decisión y criterio para revisarlo |
|---|---|---|
| D01 Pulso de liebre | ×1,5 a la cadencia de los arcos | Aceptada. Comparar la presión adicional sobre el carcaj con el tiempo realmente ganado. |
| D02 Veta madre | Diseño anterior: +25 % solo a la porción de savia que paga la rotura | **Cartas de economía en revisión.** Sobre un árbol de 100 con reparto 90/10, +25 % sobre rotura añade 2,5 antes del redondeo. Como alternativa, +25 % general sobre ambas porciones añade 25. Definir X, fuentes elegibles y cuántas cartas económicas hacen falta. |
| D03 Manantial | +30 % a producción por taller | Aceptada. Probar su aporte sobre uno y dos talleres, incluida la capacidad de transportarlo. |
| D04 Corteza viva | +20 % a cada flecha manual | Aceptada como referencia constante. Con tres impactos base de 1 hace 3,6 antes de redondeos. |
| D05 Ojo de búho | Hoy añade 0,5 al multiplicador del punto débil | Aceptada con revisión de identidad y texto. «Sube el máximo de combo en X» sería otro efecto real, que compite con especialización en precisión. Decidir cuál se implementa. |
| D06 Tercera hoja | La tercera suelta acertada seguida recibe +40 % | Aceptación condicionada. Tres aciertos iguales hacen 3,4 frente a 3,6 con Corteza. Para igualar esa media hace falta +60 % al tercero si nunca fallás. Medir el premio mayor o una utilidad particular que justifique el riesgo. |
| D07 Golpe de savia | Propuesta antigua de rama ×3 y ocho flechas al golpear en vacío | Revisar para centrarse en extracción y alcance. La rama recupera munición. Su daño tiene importancia secundaria. |
| D08 Carcaj profundo | La build da 24 plazas | Rediseñar como +X % sobre la capacidad base. Definir qué niveles constituyen la base y cómo redondea antes de fijar X; tiene que seguir sirviendo con carcajes grandes. |
| D09 Hojas imantadas | +2 m de radio de recogida | Descartada en el diseño objetivo por escaso cambio de dinámica. Distinguirla de la carta que todavía existe en la build. |
| D10 Paso ligero | +15 % en la build | Nuevo objetivo +25 % siempre, con y sin flechas; se combina con los demás bonos de movimiento. |
| D11 Brote de recambio | Recupera una flecha cada cinco **sueltas** que gastan munición, incluso fallidas | Una procedencia principal. Un clic triple avanza una de las cinco sueltas. Definir si esta carta es su única procedencia. |
| D12 Cosecha doble | En la build, esta carta lleva de 8 a 16 el haz de flechas al romper un árbol | **Pasa a compra del Atlas.** Las 16 flechas resultan escasas. Probar un botín que escale con el progreso y comparar cuánto reabastece con el carcaj equipado. Cada árbol completo entrega una sola rotura aunque tenga varias partes. |
| D13 Guarda de savia | Aumenta la savia elegible cuando se sostiene un combo alto; la propuesta inicial era +10 % al pago de daño manual desde ×3 | **Conservar la carta.** Además del daño que da el combo, una prima explícita recompensa sostenerlo. Medir por separado la aceleración del cobro por daño y la savia adicional de la carta. |
| D14 Aliento largo | Dos segundos adicionales antes de decaer el combo | Poco impacto. Apartada para posible sustitución, contrastar con sostenerlo al recoger. |
| D15 Rastro dorado | +50 % a la savia del blanco dorado opcional | La carta sigue apartada por bajo impacto. El blanco que paga savia está confirmado: primero medir dos apariciones y luego si merece una carta propia. |
| D16 Hoja ancha | Diana temporal de diámetro 25 % mayor | Revisar identidad, aspecto y borde interactivo junto al punto débil y la propuesta de ampliar su ventana. |
| D17 Provisiones del claro | El alijo abierto entrega 24 flechas | Se conserva para balance. Depende de definir el alijo individual; la caravana está descartada. |
| D18 Reserva del vigía | Aumenta 12 plazas el depósito de cada ballesta | **Aceptada.** Un puesto base de 12 pasa a 24. Probar cuánto tiempo más funciona antes de otra visita con la nueva regla de transferencia. |
| D19 Ronda veloz | La forma anterior aceleraba el puesto tras cargarlo | **Reemplazar por potencia según el porcentaje de carga del depósito.** Probar las dos direcciones: más daño al estar lleno o al quedar pocas flechas. |
| D20 Ojo compañero | Un acierto manual en la veta potenciaba la ballesta durante unos segundos | **A la pila de descarte.** El puesto mantiene su apuntado automático al centro o a la parte viva más cercana. |
| D21 Rayo mellizo | Cada segunda Chispa añadía un rayo de igual potencia | Rediseñar para las flechas de suelo encantadas y la posible cadena de rayos. |
| D22 Larga estación | Acortaba de 15 a 11 s la espera entre lluvias de bellotas | Aceptada con valores a ajustar. Probar reducción del intervalo o del tiempo de recarga según se elija activación automática o manual de los cuatro impactos. |
| D23 Pleno sol | +40 % al daño de los fenómenos comprados | Aceptada. Fijar la lista efectiva de fenómenos y probar bono y combinaciones antes de fijar el porcentaje. |
| D24 Trama de ramas | Devuelve una flecha si un abanico alcanza dos blancos diferentes | **Apartada por ahora.** Frente al único tronco habitual la condición rara vez se cumple. |

## Antecedente de campaña

La comparación con *Ammo Dump* dio origen a una propuesta de **22 nodos, 77 rangos y 24 dones**. Los antiguos bloqueos por número de árbol, los seis actos, las doce torretas, el reparto 60/40 y la prima monetaria de combo son antecedentes útiles para leer las fichas. La build de veinte blancos y las decisiones de arriba tienen sus propios valores. [Diseño histórico completo, incluidas sus fórmulas y 77 rangos](https://github.com/manucorrado/archers_lop/blob/654bd1fc91f4c4d5e189df0ead6ed8831f91c9e7/docs/mejoras-y-economia.md) · [Catálogo en Markdown](catalogo-de-mejoras-potenciales.md)
