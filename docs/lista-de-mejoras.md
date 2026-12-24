# Lista de mejoras para revisar

**Versión 0.23.0.** Buscá el efecto por lo que hace o por cualquiera de sus nombres. Las versiones con distinto origen comparten fila cuando producen el mismo cambio. El estado aclara qué ya se juega, qué se quiere probar y qué se descartó.

- [Arcos y disparo](#arcos-y-disparo) · [Puntería, partes y trayectorias](#puntería-partes-y-trayectorias) · [Fuego, congelación y otros estados](#fuego-congelación-y-otros-estados) · [Taller y carcaj](#taller-y-carcaj)
- [Movimiento y golpe de rama](#movimiento-y-golpe-de-rama) · [Combo, savia y reembolso](#combo-savia-y-reembolso) · [Ballestas y carga](#ballestas-y-carga) · [Chispa y grandes ataques](#chispa-y-grandes-ataques)
- [Blancos opcionales y sucesos](#blancos-opcionales-y-sucesos) · [Prestigio, cartas futuras y otros apoyos](#prestigio-cartas-futuras-y-otros-apoyos) · [Encuentros que dan sentido a las mejoras](#encuentros-que-dan-sentido-a-las-mejoras)

**Cómo leer la procedencia.** *Atlas* indica una compra de la demo. *Carta D01–D24* identifica el catálogo de cartas, incluidas las que cambian de función. *Ficha* remite a las 65 fichas en el orden del documento original y *Of.* a las 40 propuestas ofensivas numeradas. Las claves de campaña como A3 o F2 remiten a sus 22 nodos históricos. Los vértices que repiten el mismo efecto aparecen juntos. Hay 24 engranajes comunes del taller. Los otros dos vértices de esa cadena también producen flechas y habilitan semillas o ballesta.

Para ver los precios y requisitos actuales, los ensayos de cada propuesta, las reglas de las cartas y el coste de las permanentes, consultá los documentos de detalle. [Atlas jugable](arbol-de-la-demo.md) · [Catálogo y archivos históricos](catalogo-de-mejoras-potenciales.md) · [Sistemas y cartas](mejoras-y-economia.md) · [Prestigio](prestigio.md) · [Economía](curvas-de-costes-incrementales.md) · [Decisiones en revisión](decisiones-pendientes.md) · [Variantes visuales](arte-016/index.html) · [Salida de la demo](salida-demo.md)

## Arcos y disparo

En 0.21 se eliminó el aumento automático de daño de ×1,52 al pasar de árbol. El mismo disparo al cuerpo con el mismo equipo y bonificaciones hace el mismo daño. La vida de cada árbol se ajustó para conservar aproximadamente la cantidad de impactos necesaria.

| Mejora o nombre alternativo | Qué hace | Estado y procedencia |
| --- | --- | --- |
| **Daño por flecha · Pulso de madera** | Da diez niveles de +20 % del daño base. El primero es gratis. | Jugable. Atlas y campaña A1 · Ficha 1 · Of. 01 |
| **Punta reforzada** | Suma +1 antes de los multiplicadores de daño, también en los 31 vértices actuales. | Jugable. Reagrupar vértices. Atlas · T02 |
| **Potencia multiplicada** | Multiplica el daño que ya tenías por 1,2 con cada uno de tres niveles. | Jugable. Probar escalones tardíos. Atlas · T03 |
| **Corteza viva** | Cada flecha manual hace un 20 % más de daño durante la vuelta. | Jugable. Carta D04 |
| **Velocidad de ataque · Ritmo de suelta** | Aumenta un 12 % de la cadencia base del arco por nivel. | Jugable. Atlas y campaña A2 · Ficha 2 · Of. 07 |
| **Suelta ágil** | Aumenta un 2 % de la cadencia base por vértice. Hoy hay 36. | Jugable. Reagrupar vértices. Atlas · T05 |
| **Disparo adicional** | Suma una suelta por segundo con cualquier arco por cada nivel exterior. | Jugable. Ocho niveles de 409.600 a 29.081.600 de savia, con un aumento fijo de 4.096.000 entre niveles. Atlas · T06 |
| **Pulso de liebre** | Multiplica por 1,5 la velocidad de disparo de todos los arcos de la vuelta. | Jugable. Carta D01 |
| **Arco de rama** | El arco inicial dispara una flecha por vez y ayuda a cuidar el carcaj. | Jugable. Ventaja tardía en revisión. Equipo inicial · T07 |
| **Arco rápido · Arco recurvo** | Dispara 2,5 veces por segundo y mantiene la presión a cambio de consumir más flechas. | Jugable. Atlas y campaña A5 · Ficha 3 |
| **Arco largo** | Sus 22 de daño base aprovechan mejor cada flecha cuando falta munición. | Jugable. Atlas · T09 |
| **Disparo triple** | Daño nivel 10 lanza tres proyectiles en abanico por una flecha. Cada proyectil conserva su daño. | Consumo provisional de la demo. Hito del Atlas · T14 · Of. 10 |
| **Lluvia de flechas** | Cada proyectil directo atrae tres flechas gratuitas desde arriba. El triple atrae nueve. | Jugable. Atlas · T15 |
| **Arco en abanico** | Un arco específico abre el disparo hacia los lados. Combinado con el triple podría lanzar una matriz tipo escopeta. | Probar para el tramo tardío. Campaña A6 · Ficha 8 · T10 |
| **Arco de tejo repetidor · Arco repetidor** | Permite sostener una ráfaga continua. Empezar a probar con cuatro sueltas por segundo. | A probar. Campaña A7 · Ficha 9 · T11–T12 |
| **Tiro sostenido** | La cuarta suelta seguida gana daño mientras mantenés el ritmo. Revisar si debe depender de acertar. | Jugable. En revisión. Atlas · T16 · Of. 09 |
| **Tres aciertos seguidos · Tercera hoja** | Premia la tercera suelta acertada. Fallar reinicia la cuenta. Ajustar el premio para que compita con Corteza viva. | A probar en balance. Ficha 5 · Carta D06 |
| **Primer tiro después de recargar** | Al salir del estado vacío se potencia un solo impacto, aunque recojas el atado en varias partes. | A probar. Ficha 4 · T17 |
| **Última flecha** | La última flecha del carcaj gana daño si acierta al cuerpo del tronco. | A probar. Ficha 7 · T19 |
| **Golpe crítico y probabilidad de crítico** | La build sortea por suelta un 10 % de duplicar su daño. Una compra aumentaría la probabilidad. | Base jugable. Rangos acordados. Atlas · T20 · Of. 06 |
| **Potencia del crítico** | Aumenta el multiplicador de un crítico conseguido, independientemente de la probabilidad de obtenerlo. | Acordado. T20 · Of. 05 |
| **Crítico preparado** | Acertar una diana difícil garantiza un crítico en la próxima suelta, incluso si cambiás de arco. | Acordado. T21 · Of. 27 |
| **Gran disparo que consume munición** | Quema un coste fijo o todo el carcaj en un golpe muy fuerte. Su gasto cambiaría cuánto conviene cargar antes de tirar. | En revisión. T23 · Of. 29 |
| **Daño según vida restante** | Una flecha quita una fracción de la vida del árbol. Falta fijar cuándo se permite, el porcentaje y si tiene tope. | A probar. Prestigio candidato · T24 · Of. 20 |
| **Bono tras una rotura** | Al romper un árbol, el siguiente recibe más daño durante una ventana que empieza cuando ya se le puede pegar. | Acordado como mejora. Procedencia por definir. T25 · Of. 26 |
| **Arco láser** | Concentra daño extremo durante varios árboles finales. Probar haz continuo, pulsos, consumo de flechas o una reserva cargada. | A probar. Campaña o prestigio X13 · T26–T27 |
| **Tiro alternado** | Acertar con el arco de rama preparaba un disparo más fuerte con el rápido. | Descartado. Ficha 6 · T18 |
| **Tensado perfecto** | Soltar la cuerda en un instante preciso daría más daño o precisión. | Descartado. Prototipo · T22 |
| **Ráfaga de tres** | Mantener el clic soltaría tres tiros sucesivos, con una pausa audible entre ráfagas. | Descartada como prestigio. Antigua exclusiva X03 |
| **Golpe extra gratis al atacar** | Un ataque generaría un golpe automático genérico adicional. | Descartado. H17 · Of. 08 |

## Puntería, partes y trayectorias

| Mejora o nombre alternativo | Qué hace | Estado y procedencia |
| --- | --- | --- |
| **Ojo de veta · Daño en el punto débil** | Acertar a la veta multiplica el daño. La compra lleva ×1,5 a ×2. Hacer más visible la grieta al abrirse, especialmente con la mejora, y conservar motivos para apuntar a otros sitios. | Jugable. Revisión visual y de balance. Atlas y campaña A3 · Ficha 10 · H01 |
| **Ojo de búho** | La carta aumenta en 0,5 el multiplicador de la veta. Se estudia darle otra identidad, como subir el máximo de daño por aciertos seguidos. | Jugable. Cambio en revisión. Carta D05 |
| **Daño específico a partes u objetivos** | Potencia golpes a partes vulnerables o a objetivos laterales reconocibles. | Acordado. H02 |
| **Punto débil más ancho · Hoja ancha** | Agranda la zona en la que se puede acertar. El borde visible debe coincidir con la zona válida. | Acordado. Revisar carta. Ficha 12 · Carta D16 · H03 |
| **Ventana de puntería** | Mantiene el punto débil visible durante más tiempo, por ejemplo para permitir terminar una recogida. | Acordado. Ficha 13 · H03 |
| **Cambio de lado** | El primer impacto en una parte viva distinta recibe un bono breve por cambiar de objetivo. | A probar. Ficha 14 · H04 |
| **Remate de una parte** | Inflige más daño cuando a una parte del árbol le queda poca vida. El exceso se detiene al romperla. | A probar. Ficha 15 · H05 |
| **Tiro lejano** | Añade daño por metro de distancia. Falta comprobar si se aplica a todos los impactos o a los precisos. | Acordado. Falta balance. Prestigio · Ficha 18 · H07 |
| **Flecha de eco lateral** | Acertar la veta envía daño a una segunda parte vulnerable o a un blanco lateral cercano. | A probar con dos destinos. Campaña A4 · Ficha 11 · H09 |
| **Eco fantasmal** | Una copia azul verdosa recorre la misma trayectoria con retraso y daño parcial, sin gastar otra flecha. | Acordado. Propuesta original · H08 |
| **Carga necrótica** | El eco podría marcar el blanco para que después reciba más daño. | En revisión. H08 |
| **Potencia de los proyectiles generados** | Mejora por separado el daño de una familia de proyectiles, como ecos o flechas de lluvia. | Acordado por familia. H16 · Of. 34 |
| **Penetración** | Una flecha atraviesa un blanco y golpea otros alineados detrás. | A probar. H14 · Of. 14 |
| **Rebote en superficies** | Permitiría alcanzar un lateral al rebotar en madera o piedra con un ángulo elegido. | En revisión hasta contar con una superficie útil. H12 · Of. 12 |
| **Marca de preparación** | Golpear una raíz con la rama potenciaba las flechas siguientes contra esa parte. | Descartada. Ficha 17 · H06 |
| **Astilla de rebote** | Un casi acierto junto a la veta desprendería una astilla hacia un objetivo lateral. | Descartada. Ficha 16 · H11 |
| **Astilla al apuntar con zoom** | Un tiro apuntado arrancaría una segunda astilla de la misma parte. | Descartada como prestigio. Antigua exclusiva X02 |
| **Eco guardado** | Permitiría reservar una copia para soltarla apuntando en otra dirección. | Descartado como prestigio. Antigua exclusiva X08 |
| **Daño de área al impactar** | Un golpe salpicaría a otros blancos cercanos. | Descartado. H15 · Of. 11 |

## Fuego, congelación y otros estados

| Mejora o nombre alternativo | Qué hace | Estado y procedencia |
| --- | --- | --- |
| **Quemadura** | Cada flecha primaria tiene 10 % independiente de ser incendiaria. Si acierta, su parte acumula daño entre tiros. La lluvia queda fuera. | A probar. Probable acceso por prestigio X07. Propuesta original · F00–F08 · Of. 17 |
| **Acumulación indefinida** | Quita el límite de cargas de fuego. El ensayo de la quemadura básica empieza con un máximo de cinco. | A probar. Propuesta original · F09 |
| **Potencia de quemadura** | Aumenta el daño de cada carga. Comparar una fracción del daño de la flecha con una fracción mucho menor de la vida del blanco. | A probar. Propuesta original · F06, F10 |
| **Duración de quemadura** | Espacia la pérdida de cargas. La base pierde una por una y cada vez más deprisa al dejar de aplicar fuego. | A probar. Propuesta original · F07, F11 |
| **Crítico de fuego** | El daño periódico tendría su propia probabilidad de crítico. | En revisión. F13 · Posible especialización |
| **Traspaso de fuego** | Una mejora podría conservar parte de las cargas en el árbol siguiente. Normalmente se pierden al morir su blanco. | En revisión. F15 |
| **Detonar las cargas** | Un tiro de remate gastaría la quemadura acumulada para hacer daño inmediato. | En revisión. Prestigio X07 |
| **Congelación** | Durante unos segundos acumula el daño recibido y lo aplica junto, multiplicado, al terminar el efecto. | A probar. Y08 · Of. 19 |
| **Aturdimiento con vulnerabilidad** | Detendría una parte móvil y abriría un breve tiempo de daño extra. | En revisión. Y06 · Of. 18 |
| **Aturdimiento frontal** | Acertar cierta cara del blanco podría paralizarlo al azar. | Descartado. Y07 · Of. 38 |
| **Veneno** | Una flecha aplicaría daño continuo venenoso. Se propuso además transmitirlo al romper una parte. | Descartado. F17 · Of. 16 |
| **Veneno acumulativo** | Varios impactos venenosos añadirían cargas para hacer más daño. | Descartado. F17 · Of. 40 |
| **Daño general de estados de armas** | Aumentaría en bloque el daño de estados de armas especiales. | Descartado. F18 · Of. 35 |
| **Drenaje de ataque** | Debilitaría al adversario y convertiría esa fuerza en potencia para el arquero. | Descartado. Y09 · Of. 30 |

## Taller y carcaj

| Mejora o nombre alternativo | Qué hace | Estado y procedencia |
| --- | --- | --- |
| **Taller de flechas · Primer taller** | Construye el taller que arroja munición a varios lugares del claro para que puedas ir a recogerla. | Jugable. Atlas y campaña L1 · Ficha 19 |
| **Producción del taller · Rueda de savia · Engranaje del taller** | La rueda duplica la frecuencia de envío. Con tres flechas por atado, pasa de 1,25 a 2,5 flechas/s. Cada engranaje añade 0,025 flechas/s a la producción base. | Jugable. Atlas y campaña L3 · Ficha 20 · Prestigio X09 |
| **Manantial** | La carta multiplica por 1,30 la producción de cada taller. | Jugable. Rebalancear con nuevos talleres. Carta D03 |
| **Selector de caída** | Permite elegir dónde cae la próxima tanda y, más adelante, fijar dos o tres sectores. | A probar. Ficha 24 · L05 · Posible prestigio X09 |
| **Taller adicional** | Añade otro lugar de producción. Probar primero el segundo taller y medir los viajes entre ambos. | A probar. Ficha 28 · L06 · Posible prestigio X09 |
| **Carcaj de viaje · Capacidad del carcaj** | Deja llevar más flechas por viaje. Hoy la capacidad pasa de 24 a 40 y 56. Se propone alcanzar 104 y más. | Jugable. Ampliar. Atlas y campaña L2 · Ficha 21 |
| **Carcaj profundo** | La carta añade 24 plazas en la build. Probar un porcentaje de capacidad para que sirva también con carcajes grandes. | Jugable. Rediseñar. Carta D08 |
| **Recogida de hojas · Alcance de recogida · Hojas imantadas** | Recoge flechas al pasar más lejos. El Atlas sube el radio de 1,5 a 2,25 m y la carta actual añade 2 m. | Jugables. Descartados el crecimiento de la familia y la carta en el rediseño. Atlas y campaña L4 · Ficha 22 · Carta D09 |
| **Atados abundantes · Tandas más grandes** | Suma tres flechas por envío y mantiene la frecuencia. Con la rueda, pasar de 3 a 6 y luego a 9 flechas eleva la producción de 2,5 a 5 y 7,5 flechas/s. Requiere Recogida de hojas y llegar al árbol 11. | [Ensayo 0.21](ritmo-demo.md). Precios provisionales de 400.000 y 32.000.000 de savia. En 0.20 había un nivel por 2.000.000. El reembolso conserva el importe pagado. Atlas · Ficha 23 · L04 · Posible prestigio X09 |
| **Compartimento de reserva** | Una reserva cargada físicamente en el taller soltaría munición al vaciarse el carcaj. | En revisión. Ficha 25 · L09 |
| **Flecha recuperada · Brote de recambio** | Devuelve una flecha cada cinco sueltas que consumen munición. Una suelta triple también cuenta una vez. | Acordado. Elegir una procedencia principal. Ficha 26 · Carta D11 · L10 |
| **Cosecha abundante · Rotura abundante · Cosecha doble** | Desde que elegís esta carta, cada árbol que derribás deja 64 flechas, incluso si se divide. La vuelta de un guardado anterior conserva las 16 de Cosecha doble. | Jugable desde el 5. Ficha 27 · Carta D12 · L11 |
| **Lanzar el haz de rotura hacia el jugador** | Envía la recompensa hacia el sector de aparición del arquero para cambiar el recorrido de recogida. | A probar como compra. L11 |
| **Compra por adelantado** | Gastar savia encarga un lote de repuesto que sale con la próxima tanda del taller. | En revisión. Ficha 46 · L12 |
| **Recarga de emergencia** | Permite solicitar una recarga con un botón. Probar un disparador automático si se acumulan demasiados controles. | Candidata aceptada. Prestigio X04 |
| **Multitiro de menor consumo** | Permite sacar varias flechas por menos munición, quizá hasta tres proyectiles por una flecha. | En revisión. Prestigio · T14 |

## Movimiento y golpe de rama

| Mejora o nombre alternativo | Qué hace | Estado y procedencia |
| --- | --- | --- |
| **Paso del porteador · Paso con el carcaj cargado** | La build da +6 % de velocidad con al menos cuatro flechas. Probar +15 % mientras quede una. | Jugable. Rediseñar. Atlas y campaña L5 · Ficha 29 · M01 |
| **Paso ligero** | Acelera la marcha siempre, con el carcaj vacío o lleno. Pasar del 15 % actual a probar +25 %, combinable con otros bonos. | Jugable. Rebalancear. Carta D10 |
| **Salto al atado** | Mirar un lote y saltar te lleva hasta él. Fuera de esa intención seguís saltando libremente. | Jugable. Atlas · M02–M03 |
| **Mayor alcance de salto dirigido** | Amplía la distancia desde la que podés saltar hacia las flechas. Entre destinos válidos gana el más alineado con la mira. | A probar. M02–M03 · Familia de movilidad X10 |
| **Salto encadenado** | Permite dirigir otro salto hacia un segundo lote. | A probar. Definir qué parte corresponde al prestigio. M02 · Familia de movilidad X10 |
| **Conservar la puntería al encadenar saltos** | Una mejora tardía permitiría seguir apuntando mientras se enlazan los saltos entre atados. | En revisión. Prestigio X10 |
| **Preparar un tiro al encadenar saltos** | Completar la cadena de saltos podría preparar una flecha especial. | En revisión. Prestigio X10 |
| **Impulso al recoger** | Una tanda nueva da unos segundos de velocidad para volver al tronco. El sobrante no renueva el impulso. | Acordado. Ficha 30 · M04 |
| **Golpe de rama · Eficacia de la rama · Golpe de savia** | El golpe cercano sirve para recuperar munición estando vacío. Probar que la mejora arranque más flechas. El daño triple de la carta histórica tiene poca relevancia. | Acción jugable. Mejorar extracción. Acción base · Ficha 31 · Carta D07 · M12 |
| **Mayor alcance de rama** | Permite extraer flechas desde un paso más lejos. | A probar. Ficha 32 · M12 |
| **Golpear y retroceder** | Tras acertar con la rama, empuja o acelera al arquero hacia atrás para volver a distancia de tiro. | A probar. Ficha 33 · M13 |
| **Recogida en el aire** | Interceptar una tanda antes de que aterrice podría dar su munición y una prima pequeña una vez por lote. | En revisión. Ficha 35 · M06 |
| **Tiro en el aire** | Premia soltar la flecha durante el salto, aunque el impacto ocurra después de tocar el suelo. | Acordado. Propuesta original · M09 |
| **Giro de 360°** | Completar un giro y acertar en una ventana breve sería una acrobacia opcional o una hazaña sin puntos. | A probar fuera de la rutina de combate. Propuesta original · M10–M11, P16 |
| **Agarre en movimiento** | El primer tiro después de recoger conservaría velocidad al apuntar. | Descartado. Ficha 34 · M05 |
| **Tiro tras aterrizar** | La siguiente flecha ganaría daño al aterrizar cerca de un atado que saliste a buscar. | Descartado. Ficha 36 · M07 |

## Combo, savia y reembolso

La **savia** paga las mejoras de la vuelta. La gota junto al saldo muestra el avance hacia el próximo cobro cuando el daño suma sólo una fracción. Cada árbol conserva su presupuesto y la rotura paga el resto. [Ejemplo y mediciones](ritmo-demo.md#daño-y-cobro-de-savia).

| Mejora o nombre alternativo | Qué hace | Estado y procedencia |
| --- | --- | --- |
| **Buena racha** | Por 100 de savia, los aciertos aumentan el daño directo de las próximas flechas del arco hasta +50 %. Cada suelta suma 2,5 puntos porcentuales o 5 por precisión, semilla o brote. Tras 3,5 s sin acertar, pierde 5 puntos por segundo. | Jugable. Sigue en estudio subir el techo al final de la campaña. Atlas · C01–C03 |
| **Guarda de savia · Premio por buena racha** | Mantener el combo alto podría sumar una prima de savia. Faltan umbral y cuantía. | Propuesta aparte de Buena racha, todavía sin implementar. Ficha 39 · Carta D13 |
| **Más tiempo para la racha · Aliento largo** | Demora el comienzo de la caída del combo. La carta actual añade dos segundos. | Jugable. Apartada por bajo impacto. Ficha 38 · Carta D14 |
| **Relevo tras recoger · Paso entre recogidas** | Recoger flechas da **1 s de gracia** antes de que caiga el combo, una vez por sector cada X segundos. Reemplaza la variante histórica de recorrer dos sectores consecutivos. | Acordado. Medir X. Fichas 41 y 37 · C05, M08 |
| **Gracia de combo por abastecer** | Entregar flechas de verdad a una ballesta concede una breve gracia sobre la caída de la racha. | A probar. Campaña · C06 |
| **Premio por precisión · Diana de veta** | Acertar la marca temporal da daño de precisión en ese impacto y consume la marca. | Jugable. Oportunidad · Ficha 42 · C07, O03 |
| **Prima por rotura · Veta madre y cartas económicas** | La versión histórica daba +25 % solo al pago final del tronco. Con reparto 90/10 pierde peso. Probar una carta o familia que dé +25 % u otro valor sobre **todo** el ingreso. | Familia en revisión. Ficha 40 · Carta D02 · C10 |
| **Primer acierto en cada parte** | Pagaba savia una vez al golpear por primera vez cada mitad. | Descartado. Ficha 43 · C08 |
| **Encargo de abastecimiento** | Pagaba savia por entregar una cantidad de flechas al puesto durante un árbol. | Descartado por ahora. Ficha 44 · C09 |
| **Ahorro para una rama** | Aplicaría un descuento fijo a la primera compra cara de una familia elegida. | Aplazado. Ficha 45 · C11 |
| **Recuperar savia** | Permite devolver un nivel y cobrar lo pagado. En la build se conservan los descendientes. Se prefiere probar un reembolso de los que pierdan requisitos. | Jugable. Evaluar devolución en cascada. Atlas · C15–C17 |

## Ballestas y carga

| Mejora o nombre alternativo | Qué hace | Estado y procedencia |
| --- | --- | --- |
| **Ballesta del claro · Centinela de arco · Primer puesto automático** | Instala un puesto fijo que gasta las flechas que le dejes. Cada carga llena el espacio libre con hasta la mitad de las flechas que llevás. | Jugable en prueba. Atlas y campaña C1 · Ficha 47 · B01 |
| **Potencia del puesto · Marca del vigía** | Sube el daño por flecha del puesto. Probar menos disparos y más contundentes y acompañar la gran mejora con un cambio visual. | A probar. Campaña C2 · Ficha 48 · B02, B05 |
| **Depósito más grande · Tolva de corteza · Reserva del vigía** | Permite cargar más flechas y dejar disparando el puesto durante más tiempo. Probar un primer +8 por compra y la carta de +12 plazas. | Aceptado para balance. Campaña C3 · Ficha 49 · Carta D18 |
| **Carga de puestos vecinos · Ronda compartida** | Al abastecer uno, repartiría las flechas sobrantes entre uno o dos puestos cercanos. | Aplazada. Primero probar pocos puestos. Campaña C4 · Ficha 50 · B06 |
| **Segundo puesto** | Instala otra ballesta con su propio depósito y ángulo de tiro. Se prefieren dos y un máximo de cuatro mejorables. | A probar en ubicaciones fijas. Ficha 51 · B05, B10 |
| **Potencia según la fracción del depósito** | El daño de la ballesta cambia según cuánto de su depósito está lleno. Comparar el bono por estar cerca de vacío y el bono por estar cerca de lleno. | A probar. B07 · Reemplazo de D19 |
| **Ráfaga después de cargar · Ronda veloz** | La idea anterior aceleraba los disparos unos segundos al entregar flechas. Se reemplaza por potencia según el porcentaje de carga. | Reemplazada. Ficha 52 · Carta D19 |
| **Puesto que sigue tu puntería · Ojo compañero** | Un acierto manual en la veta aumentaría brevemente el daño del puesto. | Descartado. Ficha 53 · Carta D20 |
| **Apuntar al mismo lado** | Permitía designar qué mitad del jefe priorizaba la ballesta. Se prefiere que apunte sola al centro de la parte viva más cercana. | Retirado del control manual. Ficha 54 · B08–B09 |
| **Reserva personal regulable** | Permitiría ajustar cuánto conservás en el carcaj al cargar el puesto. Ensayar primero la regla de la mitad de B01. | En revisión. Ficha 55 · B04 |
| **Abastecimiento automático** | Algún suministro podría llegar directamente a la ballesta, por desvío de un lote o recarga automática. Falta definir qué flechas se consumen. | En revisión. Prestigio X09 y X11 |
| **Torretas desplegables** | Permitirían elegir libremente el lugar de un puesto. Las ballestas del diseño usan ubicaciones fijas. | Descartadas como colocación libre. B11 · Of. 22 |

## Chispa y grandes ataques

| Mejora o nombre alternativo | Qué hace | Estado y procedencia |
| --- | --- | --- |
| **Chispa por aciertos · Chispa de copa** | En la build una pequeña descarga golpea el árbol cada ocho aciertos manuales. | Jugable. Se rediseña. Atlas y campaña F1 · Ficha 56 · E01 |
| **Chispa que empodera flechas** | Un rayo pequeño encanta un atado en el suelo. Las flechas de ese atado pueden producir un rayo al acertar. | A probar. Rediseño E01 · Of. 24 y 28 |
| **Chispa doble · Rayo mellizo** | La carta antigua duplicaba cada segunda descarga. Revisar qué hace cuando las flechas encantadas pasan a originar el rayo. | En revisión. Ficha 57 · Carta D21 |
| **Rayo encadenado** | Un rayo de una flecha encantada salta entre blancos próximos. Probar menos daño en cada salto y un caso útil con pocos blancos. | A probar. H13, E02 · Of. 13 |
| **Descarga ramificada · Tormenta de copas** | Cada tercera Chispa antigua habría generado tres rayos adicionales. | Descartada con el rediseño de Chispa. Campaña F2 · Ficha 58 · E03 |
| **Lluvia de bellotas** | Cuatro bellotas golpean casi juntas, repartidas en una ventana aleatoria de 0,5 a 1,5 s. Probar si conviene activarla con un botón y un tiempo de recarga. | Acordada para probar. Campaña F3 · Ficha 59 · E04 |
| **Larga estación** | Acorta la espera hasta la siguiente lluvia de bellotas. Ajustar la reducción al ritmo del nuevo ataque. | Acordada para balance. Carta D22 |
| **Hojas en arco · Hojas en hoz** | Una ola barría todas las partes visibles. Hay pocos encuentros con varias partes que golpear. | Descartadas. Campaña F4 · Ficha 60 · E05 |
| **Raíces que agrupan · Remolino de raíces** | Atraería objetivos secundarios hacia un mismo punto después de varios aciertos precisos. | Descartado. Campaña F5 · Ficha 61 · E06 |
| **Rayo solar · Sol sobre el claro · Sol del claro** | Un gran rayo cae desde arriba sobre el árbol. Absorbe las propuestas de gran descarga del cielo y de Frente de tormenta. | A probar. Posible prestigio. Campaña F6 · Ficha 62 · O12, E07, E09 · Of. 39 |
| **Meteorito o explosión masiva** | Impactaría en un área amplia intentando golpear a varios enemigos. | Meteoritos descartados. Otras explosiones de área sin prioridad. E08 · Of. 15 |
| **Ciclón de área** | Barrería varios objetivos en una dirección. La baja cantidad de enemigos simultáneos le quita utilidad. | Descartado. E08 · Of. 36 |
| **Pleno sol · Potencia general de fenómenos** | Aumenta el daño de los fenómenos comprados. Definir cuáles entran y qué porcentaje se siente. | Acordado para balance. Carta D23 · E11 · Of. 04 |
| **Potencia de una habilidad** | Aumenta lo que quita un efecto específico, por ejemplo una ráfaga. | Acordado por efecto. E11 · Of. 04, 37 |
| **Menor espera de una habilidad** | Reduce el tiempo entre dos usos del efecto elegido. Se puede comprar por separado de su potencia. | Acordado por efecto. E11 · Of. 37 |
| **Repetir un ataque especial** | Permitiría lanzar otra vez el mismo especial. Hace falta definir primero cuál merecería una repetición. | En revisión. E10 · Of. 25 |

## Blancos opcionales y sucesos

| Mejora o nombre alternativo | Qué hace | Estado y procedencia |
| --- | --- | --- |
| **Frecuencia de blancos opcionales** | Reduce el tiempo entre oportunidades laterales del claro para que puedas cambiar de objetivo más seguido. | Acordado. Propuesta original · O01 |
| **Semillas aladas · Lluvia de semillas** | Tres blancos caen desde la copa. Cada acierto deja dos atados con 40 flechas en total. El tercer acierto deja 160, para un total de 240. | Jugable desde la copa en 0.22. Atlas · O04–O05 |
| **Semillas con más flechas** | Aumenta el número de flechas que paga cada semilla acertada. | A probar. Ficha 63 · O06 |
| **Bono por acertar todas las semillas** | Sube el premio adicional por completar la tanda. Se puede balancear por separado del premio por una semilla. | A probar. O06 |
| **Nudo áureo · blanco dorado** | Un objetivo lateral dorado paga savia al acertarle. Determinar la recompensa individual y su frecuencia. | Revisión del objetivo individual. Oportunidad O07 |
| **Floración dorada** | Reúne objetivos dorados que pagan savia. Probar dos apariciones y observar si conviene interrumpir el recorrido para acertar a ambas. | Confirmada para probar. Suceso O13 |
| **Más premio por blanco dorado · Rastro dorado** | Daría más savia por acertar al objetivo dorado. Probar si el aumento justifica gastar una elección. | Apartada por bajo impacto. Ficha 64 · Carta D15 |
| **Alijo del guardabosque** | Abrir una caja lateral de un tiro dejaría un lote de flechas en el suelo. | En revisión. Oportunidad O08 |
| **Cajón colgado** | Cortar la cuerda de una caja de suministros la haría caer para recogerla. | En revisión. Variante O08 |
| **Alijos más generosos · Provisiones del claro** | Hace mayor el lote de flechas que deja un alijo abierto. La propuesta de carta daba 24. | Carta aceptada para balance si se concreta el alijo. Ficha 65 · Carta D17 |
| **Marcas en secuencia · Ráfaga de polen** | Una secuencia de dianas podría pagar flechas por acierto aunque no completes la serie. | En revisión. Suceso O09 |
| **Atado al viento** | El momento de cortar la soga de un lote determinaría dónde cae y cuánto habrá que recorrer para recogerlo. | En revisión. Actividad lateral O10 |
| **Hilera o Migración de brotes** | Una hilera cruza el claro. Disparar a uno o atravesar varios en línea transferiría daño al árbol principal. | En revisión. Suceso O11 |
| **Caravana de alijos** | Varios suministros llegarían en fila por el borde del claro para servir a los puestos. | Descartada. Suceso O14 |
| **Sucesos simultáneos** | Una mejora muy tardía permitiría superponer varios eventos en el mismo claro. | A probar en juego tardío. O15 |
| **Trama de ramas** | Un tiro en abanico devolvería una flecha si acertara a dos blancos distintos. Los tres impactos sobre un tronco no cumplen la regla. | Aplazada por poca relevancia actual. Carta D24 |

## Prestigio, cartas futuras y otros apoyos

El prestigio permite reiniciar con mejoras permanentes. Las tres ramas de la demo son el comienzo de un árbol mucho mayor. La campaña debe requerir esas ventajas para alcanzar el 100 % en unas cuatro horas. El [inventario de ampliación](prestigio.md#ampliación-después-de-la-demo) reúne las propuestas posteriores a la demo. Las exclusivas de combate, logística y movimiento aparecen también en sus propias familias.

| Mejora o nombre alternativo | Qué hace | Estado y procedencia |
| --- | --- | --- |
| **Medallas de prestigio** | E junto a Brizno abre sus relatos. Romper el árbol 10 y elegir carta habilita las ramas permanentes y el primer retiro. Desde entonces una segunda pulsación abre los relatos. Al confirmar con Brizno cobrás tres medallas, gastás dos en una mejora permanente y volvés al inicio con una libre. | Jugable. Prestigio P02–P10 |
| **Prima por primer hito** | Después del primer retiro, romper el 5, el 10 y el 15 suma una medalla por hito, una sola vez. Podés retirarte tras elegir carta o seguir acumulando. Cada nuevo cierre del 20 añade otra medalla. | **Provisional. Sustituir el reparto del 5, 10 y 15** al ampliar la campaña. Prestigio P09–P10 |
| **Hazañas con recompensa limitada** | Podrían premiar la primera rotura con rama, un combo alto, completar el Atlas, elegir cartas, lograr un tiempo o construir infraestructura. Se descarta reunir 500 flechas en el piso como hito. | En revisión. Prestigio P14–P15 |
| **Medallas por savia conservada** | Una compra podría conceder medallas extra por cada X de savia que todavía tenés al reiniciar. | En revisión. Prestigio P06 |
| **Herencia inicial** | Empezar la vuelta con un beneficio intercambiable, por ejemplo arco o taller. | A probar una sola herencia. Prestigio X06 |
| **Daño permanente** | Aumenta un 50 % el daño del arco. La primera flecha al cuerpo pasa de 10 a 15. | Jugable en 0.18.0. Prestigio X14 |
| **Cadencia permanente** | Permite un 50 % más de sueltas por segundo. El arco inicial pasa de una a 1,5. | Jugable en 0.18.0. Prestigio X14 |
| **Ingreso permanente** | Duplica la savia por daño y rotura. El primer árbol entrega 40 de savia en lugar de 20. | Jugable en 0.18.0. Prestigio X14 |
| **Atlas extendido o segundo árbol** | Comprar una permanente puede habilitar ramas nuevas que después se pagan con savia. Se estudia otra lámina al completar el arco y el carcaj. | En revisión. Prestigio X07 · I01 |
| **Reservar una carta** | Guarda una carta conocida para que se ofrezca en una elección posterior. | A probar. Prestigio X12 |
| **Volver a sortear cartas** | Permite cambiar las opciones de una oferta mediante una facultad de prestigio. | En revisión. Prestigio D26 |
| **Acelerar el juego** | Podría hacer avanzar más rápido la simulación. Definir qué ocurre con ventanas de puntería, producción, caída de lotes y relojes. | En revisión. Prestigio · Propuesta del autor |
| **Comprar automáticamente en el Atlas** | Compra nodos desde el más barato hacia los más caros. Evaluar requisitos, ahorro intencional y reserva de savia. | En revisión. Prestigio · Propuesta del autor |
| **Redistribuir medallas** | Al retirarte con Brizno podés cambiar gratis qué mejoras permanentes llevás y combinar varias. Cada una cuesta dos medallas. | Jugable en Vidriera del alba, la versión simplificada de P2. Prestigio P21 |
| **Una caricia a Pipo** | Habilita acariciar al perro con R. Se mantiene como compra tardía y se revisará su precio con la nueva economía. | Jugable. Rebalancear. Atlas · I11 |
| **Reacciones de Pipo** | Un hito de prestigio podría habilitar un gesto afectivo adicional del perro. | Acordadas como posibilidad. Prestigio X15 |
| **Brizno y sus relatos** | El mensajero cuenta historias y muestra las mejoras permanentes desde el claro. Salta y gira en el mundo al habilitarse el primer cobro. Tras el primer retiro, romper el árbol 1 habilita la despedida. | Jugable con texto provisional. Falta el [guion del autor](textos-de-brizno.md). Prestigio P03, X15 · I12 |
| **Estilos excluyentes de prestigio** | La propuesta de equipar un estilo y luego desbloquear otra ranura se retiró. Las inversiones permanentes se combinan libremente. | Descartados. Prestigio X01, X05, X16 |
| **Puntos por destrezas concretas** | La precisión, los giros, un jefe sin fallar o una ruta de abastecimiento podían pagar medallas. El giro puede seguir como hazaña sin puntos. | Descartados por ahora. Prestigio P16 |
| **Grupo de aliados y daño de equipo** | Aumentaría en bloque el daño de los héroes de un grupo. | Descartado. Y01 · Of. 02 y 31 |
| **Mascotas o invocaciones ofensivas** | Invocaría compañeros que luchan al lado del arquero. | Descartadas. Y02 · Of. 21 |
| **Potencia de las mascotas** | Aumentaría el daño de ataques de las invocaciones. | Descartada. Y02 · Of. 03 |
| **Sombra del arquero** | Un duplicado del personaje atacaría con independencia del arquero. | Descartada. Y03 · Of. 23 |
| **Inspiración de grupo** | Parte de los aliados harían daño máximo durante un beneficio temporal. | Descartada. Y04 · Of. 32 |
| **Visitante que potencia al equipo** | Invocaría durante un rato un aliado que aumenta el daño de todo el grupo. | Descartado. Y05 · Of. 33 |

## Encuentros que dan sentido a las mejoras

Estos jefes y barreras dan contexto a efectos como el eco lateral, la penetración y la quemadura por parte.

| Mejora o nombre alternativo | Qué hace | Estado y procedencia |
| --- | --- | --- |
| **Horqueta gemela · árbol partido** | A media vida se divide. Cada mitad tiene vida propia. Las [dos roturas](arte-016/index.html) se alternan. Una abre el tronco en V y la otra desprende una cuña en diagonal. | Jugable. Jefe N5 · J01 |
| **Tres cavidades** | El segundo jefe se abre por fases. Representarlas como huecos reales que se agotan. El tamaño debe intimidar, hasta sobrepasar el campo visual. Su efecto jugable sigue abierto. | Jugable. Rediseñar su lectura. Jefe N10 · J02–J03 |
| **Semillero fugitivo** | Un jefe suelta brotes que huyen por carriles. Acertarles transfiere daño al tronco. En La Horquilla, tres bifurcaciones se alternan y cada brote acertado suma un segundo de daño del equipo al impacto, limitado al 4 % de la vida del árbol. La central está casi en la copa. | Jugable en el árbol 15 · J05 |
| **Corona acorazada** | Las ballestas desgastarían placas del tronco. El arquero podría abrirlas antes apuntando a los broches. | En revisión. Jefe propuesto · J06 |
| **Tronco de los dos cauces** | Dos raíces mandarían pulsos que crean una cubierta temporal. Interrumpirlos abriría la veta. | En revisión. Jefe propuesto · J07 |
| **Árbol del sol hueco** | Se dividiría, ofrecería una carta a media vida y alternaría una veta móvil con brotes en la segunda mitad. | En revisión. Jefe propuesto · J08 |
| **Barrera de campaña** | Un árbol especialmente resistente da valor a volver con compras permanentes. Su posición, vida y posible corteza que reduzca daño están por ajustar. | A probar. Campaña J04 · Prestigio P12 |
| **Desafío final y vueltas libres** | Al terminar las exclusivas quedan vueltas libres. Se evalúa un último desafío y un final verdadero conversando con Brizno en un espacio blanco. | Vueltas libres previstas. Desafío y desenlace en revisión. Prestigio P26 · Narrativa |
