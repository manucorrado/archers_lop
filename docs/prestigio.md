# Prestigio y Medallas de prestigio

**Estado de la prueba 0.16.0 · 9 de diciembre de 2026.** Prestigiar sirve para atravesar barreras que, en esa vuelta, serían casi imposibles o llevarían demasiado tiempo. El jugador ve qué ganó y qué podría ganar si sigue. Cuando decide retirarse, entrega su progreso de vuelta, cobra medallas y combina mejoras permanentes. Brizno es el personaje que explica el reinicio y atiende la tienda de prestigio. El Atlas es el árbol de mejoras que se compran durante la vuelta. La [lista breve de mejoras y prestigios](lista-de-mejoras.md) describe qué hace cada una y el [árbol jugable de la demo](arbol-de-la-demo.md) registra la implementación.

## Lugar en la campaña

**Anillos de memoria**, la [opción B elegida](prestigio-ui/b.html), muestra una raíz y tres ramas independientes. La versión jugable resume el efecto en cada nodo y deja los detalles del reinicio para la confirmación. Las [cuatro variantes más claras](arte-016/index.html) siguen en estudio.

| Cuándo | Qué podés hacer |
|---|---|
| Primera rotura del árbol 20 | Elegí **Hablar con Brizno** en el resumen. Hay tres medallas pendientes. Cada rama cuesta dos y admite una compra. Elegí una y guardá la medalla libre. |
| Después del primer retiro | Romper el 5, el 10 y el 15 aporta una medalla por hito, una sola vez. Tras elegir una carta que modifica el resto de la vuelta, podés usar **Reiniciar con Brizno** si hay premio pendiente o seguir acumulando. Cada nuevo cierre del 20 añade una medalla. |
| Al cobrar | Reasigná gratis las medallas invertidas y confirmá al menos una rama. Volvés al árbol 1. Se guardan juntas las mejoras permanentes y las medallas libres. La pausa muestra qué llevás. |
| Si seguís | Conservás el premio pendiente hasta otro resumen con retiro. Empezar de nuevo sin cobrar descarta ese premio. |

Por ejemplo, tras el primer retiro te queda una medalla libre. Si cobrás al romper el 5 ya podés llevar dos ramas. Si seguís hasta el 15 y cobrás ahí, sumás tres a la que guardaste y podés llevar las tres ramas al mismo tiempo.

En una partida anterior conservás tus compras y el saldo. Las medallas ya obtenidas por encima de las tres iniciales cuentan para los hitos intermedios en orden, incluidas las invertidas. Si ya tenías cuatro en total, el 5 está cubierto y el próximo hito disponible es el 10.

## Mejoras permanentes y candidatas

| Estado | Qué hace al jugar |
|---|---|
| Jugables y aceptadas en principio (X14) | **Daño** aumenta un 50 % el daño del arco, de 10 a 15 en el primer impacto al cuerpo. **Cadencia** permite un 50 % más de sueltas por segundo, de 1 a 1,5 al empezar. **Ingreso** duplica la savia del árbol por daño y rotura, de 20 a 40 en el primero. Los valores son de prueba. |
| Con dirección acordada, todavía sin nodo | **Tiro lejano** añade daño por metro (H07). **Recarga de emergencia** repone flechas a pedido y está aceptada para probar (X04). **Pipo y Brizno** pueden reaccionar con gestos o relatos a la inversión (X15). Faltan reglas y contenido. |
| En revisión | **Herencia** permite empezar con una compra elegida. **Fuego** habilita daño periódico acumulable. Se estudian más producción y un segundo taller, saltos encadenados, carga automática del puesto, reservar o volver a sortear cartas, gastar menos flechas por suelta múltiple, acelerar el juego, daño proporcional a la vida, compra automática, premios por savia sobrante y ramas adicionales del Atlas. Más abajo figuran variantes y descartes. |

El posible Atlas ampliado, que ofrecería compras nuevas por savia durante la vuelta, sigue en estudio. [Pendientes de la demo](salida-demo.md)

## Límite de tiempo de la campaña

El objetivo es completar el 100 % de unos **50 árboles en 2 a 4 horas en total**, con los primeros veinte en unas dos horas al priorizar daño y después abastecimiento básico. La versión actual llega al 20. Esta [ruta simulada](../practice/results/lectura.md#cuánto-cuestan-las-repeticiones) incluye los menús y usa una sola semilla. El piloto sigue su lista de compras y deja savia sin gastar. Por ejemplo, omite Buena racha, que aumenta el daño de las siguientes flechas al encadenar aciertos.

| Hito | Tiempo acumulado |
|---|---:|
| Romper el 20 y elegir daño permanente | 1 h 59 min 54 s |
| Romper el 15 de la segunda vuelta y reunir las tres mejoras | 2 h 36 min 13 s |
| Volver a romper el 20 con las tres activas | 3 h 53 min 38 s |

Al reinvertir la savia en todas las ramas durante ese regreso, el piloto completa los **141 niveles del Atlas** y rompe el 20 a las **3 h 24 min 04 s acumuladas**. Quedan **35 min 56 s** para el resto, unos **72 segundos por árbol** si faltan treinta. Ese margen incluye cualquier pausa o repetición adicional. Conviene ensayar un acceso al tramo nuevo que conserve progreso y medir el tiempo total con jugadores.

En la ruta de referencia con savia sin gastar, exigir la tercera subida completa dejaría **6 min 22 s** para todo el contenido pendiente. Si se pudiera acceder al tramo nuevo tras el segundo retiro sin repetir lo ya superado, quedarían **1 h 23 min 47 s**. Antes de ampliar la campaña hay que probar cómo acortar esa vuelta y qué exige realmente el 100 %. La duración completa sigue sin validar.

## Criterios de diseño

Las referencias siguientes mantienen las decisiones del 27 y 28 de noviembre y las preguntas para la campaña completa. Las reglas de prueba vigentes figuran arriba.

| Ref. | Criterio |
| --- | --- |
| A01–A02 | Se presupone que el jugador sabe apuntar. El taller y golpear con la rama cuando se agotan las flechas enseñan el abastecimiento. Si ese último recurso pasa inadvertido, probar una señal corta. Cualquier ruta razonable, incluida la de carcaj, debe llegar a sentir el poder tardío. |
| A03–A04 | Reemplazar los numerosos incrementos provisionales de taller, ataque y cadencia al balancear la economía. Con los veinte blancos actuales, la primera vuelta debe dejar parte del Atlas ampliado por comprar. Se busca mayor entrada y gasto de savia y un crecimiento más pronunciado hacia ramas externas, con compras tardías de varios millones. La moneda permanente y el umbral de retiro se calibran por separado. |
| A05–A06 | Las compras regulares abren mecánicas mediante savia y requisitos del árbol. Las cartas especializan una vuelta. El prestigio es necesario para el 100 % y para acceder a todas las mejoras. Puede habilitar compras excepcionales en un Atlas ampliado. Evitar puertas por número de árbol para las mejoras normales. Las cartas y los posibles hitos de prestigio ya comunican ese progreso. |
| A07–A09 | Contar las repeticiones en el objetivo de duración. Queda abierta la agrupación en actos. Preguntar qué hizo distinto el jugador en el blanco posterior a una compra importante. Un rango pequeño también puede aportar valor acumulado. |

## Descubrimiento, puntos y decisión de volver

| Ref. | Decisión y cuestión pendiente |
| --- | --- |
| P01 | El premio principal es ganar una manera de superar una barrera concreta. El cambio de mecánica o la aceleración se juzgan por lo que permiten hacer ante ese árbol. |
| P02 | **Usar el blanco 20 solo para la prueba interna.** Revisar el primer acceso como parte central del juego. Probar hitos cada 5, 10 u otra cantidad de árboles y el dilema entre perseguir el siguiente punto o cobrar ante una pared de vida. Registrar en el backlog la build de desarrollo con selector de árbol, daño y monedas ajustables para ensayarlo. |
| P03 | Brizno da un salto con giro («jump and twist») la primera vez y explica el sistema. Quedan para después la carta, el brillo o el signo de exclamación que acompañen el aviso. |
| P04–P05 | La prueba paga por rotura. Dos jugadores con los mismos hitos e historial reciben la misma base aunque uno haya gastado toda su savia. Revisar los umbrales de la campaña larga y posibles extras limitados por hazañas. |
| P06 | Evaluar si cuenta la savia ganada, gastada o conservada. Otra propuesta expresa es **una mejora de prestigio que dé puntos por cada X de savia que todavía se tenga al reiniciar**. Conservar esta posibilidad como bono separado de la base. Comparar su efecto sobre el incentivo para comprar. El umbral, el tope y la existencia del bono siguen abiertos. |
| P07–P08 | El hito anota el premio inmediatamente como **pendiente**. Al prestigiar, se acredita una sola vez. Tras el primer prestigio se acepta retirarse después de un jefe, viendo el premio proporcional. La primera oportunidad depende todavía de P02. |
| P09–P10 | A igual tiempo jugado, la ruta profunda debe dar más medallas por hora. Dar una prima alta la primera vez y una base acotada al repetir. Cronometrar ambas rutas con la misma economía y distinto historial de primeras roturas. |
| P11 | Ensayo aceptado de primer cobro de **3 puntos** y tres compras iniciales de **2** cada una. Se puede comprar una y queda 1. Las tres compras de ensayo figuran arriba. X01 y X05 establecen que pueden combinarse al reunir más puntos. |
| P12–P13 | Diseñar un árbol de número N tan resistente que una vuelta sin prestigio tarde muchísimo y que una inversión permanente permita superarlo. Ubicación, dureza, número de reinicios y tiempo hasta volver a esa barrera dependen de las exclusivas. Dos o tres vueltas y una segunda más rápida sirven para experimentar. |
| P14 | Una hazaña registra un logro concreto. **Se descarta acumular 500 flechas en el suelo como hito o fuente de medallas.** Romper un árbol con la rama y alcanzar el máximo del combo fueron otros ejemplos. El antiguo marcador ×6 hoy equivale a +50 % de daño directo. Quedan por decidir las hazañas válidas, su recompensa y el tope común. |
| P15 | Guardar marcas individuales y admitir rutas distintas para obtener la recompensa. Un jugador dedicado al daño podrá volver con muchas medallas y completar más rápido las hazañas de otras rutas. Completar el Atlas, elegir cinco cartas, alcanzar tiempos o construir infraestructura eran ejemplos. Seis talleres y doce puestos provenían del plan antiguo. Redefinir cualquier marca según la infraestructura que finalmente exista (B10 propone hasta cuatro puestos). |
| P16 | Dejar en descarte por ahora **puntos** por precisión, giros de 360°, jefe sin fallos o ruta de abastecimiento. El giro puede existir como detalle vistoso o hazaña sin puntos. La idea de puntos acotados por otras hazañas sigue abierta en P14–P15. |
| P17–P18 | La rotura abona el mismo hito aunque el golpe final venga del arco, rama, fuego, lluvia o ballesta. Registrar el origen para hazañas que realmente lo pidan. Solo cuentan daño efectivo, hitos únicos y compras netas según corresponda. Un golpe de 1.000 a una parte con 3 de vida acredita 3 de daño. Un escudo, la carga de una partida o una secuencia de compra y devolución no duplican premio. |
| P19–P20 | Antes de aceptar, mostrar qué se reinicia (árbol actual, saldo de savia, compras regulares, arcos, cartas, flechas y depósitos) y qué se conserva (puntos, compras permanentes, registros, opciones y recuerdos narrativos descubiertos). Si se cierra el juego durante la entrega, se recupera la vuelta anterior completa o la nueva con las medallas ya acreditadas. |
| P21 | Redistribución gratuita de puntos permanentes **entre vueltas**, con vista previa de las consecuencias al empezar. Revisar cómo se comporta el Atlas extendido si se retira su requisito permanente. |
| P22 | Reconocer las medallas de guardados anteriores al calcular los hitos disponibles. Arriba figura la equivalencia de 0.16. |
| P23 | Como posibilidad de speedrun o clasificación, guardar tiempos como «llegar al árbol 10» y «terminar». Acordar las categorías de vuelta limpia y con ventajas y qué ventajas se registran. El carácter público de una clasificación sigue abierto. |
| P24–P25 | Nombre provisional **Medallas de prestigio**. El resumen anticipa lo que se cobra, origen de cada medalla, qué compra permite, qué se reinicia y cuánto falta para el próximo hito si se sigue. Distinguir medallas pendientes, saldo disponible y medallas gastadas. |
| P26 | Tras la última exclusiva habrá vueltas libres. Sigue en estudio si habrá un último desafío y qué combinación pondría a prueba. |

En la prueba de retiro conviene observar si se distingue el premio pendiente del saldo libre y del valor de las ramas ya elegidas. Si se ensaya el bono de P06, mostrarlo aparte.

## Tienda de Brizno y Atlas ampliado

Las compras permanentes pueden estar activas a la vez. «Familia» agrupa mejoras que comparten una mecánica, como el fuego. El jugador puede combinar familias libremente. La **herencia inicial** es una excepción acotada a qué beneficio se lleva al arrancar, por ejemplo un arco o un taller. Puede haber dos decisiones distintas, gastar medallas para habilitar una rama y después gastar savia en sus nodos durante la nueva vuelta.

| Ref. | Familia o propuesta | Destino |
| --- | --- | --- |
| X01, X05, X16 | Combinación de permanentes | Acumulación simultánea. Queda descartado equipar «estilos» incompatibles o exigir una carta previa para acceder a uno. Replantear la última exclusiva. La propuesta de llevar dos estilos perdió su función. |
| X02–X03 | Astilla al disparar con zoom y ráfaga de tres tiros sucesivos | Impacto demasiado bajo para cobrar prestigio. Se archivan como candidatas a exclusiva descartadas. Permanece independiente el triple simultáneo de la campaña. |
| X04 | Recarga de emergencia | Candidata aceptada para prestigio. Se prefiere un botón. Probar un disparador automático si se acumulan demasiadas acciones manuales. La recarga al recoger atados era el mecanismo propuesto para volver a prepararla. Validar cantidad, disparador y rearme al diseñar la familia. |
| X06 | Herencia inicial | Probar una sola herencia intercambiable. Taller, arco o mejora previa son ejemplos. Falta el inventario elegible y cuándo se cambia. |
| X07 | Fuego | Se prefiere que el prestigio **habilite la posibilidad de comprar** la familia o mejoras del árbol extendido. F00 la sitúa probablemente en prestigio. F12 admite las tres especializaciones compatibles. Precisar dónde se paga la entrada, qué se recompra con savia y si se conserva como opción la detonación de cargas con un disparo de remate. |
| X08 | Eco guardado para soltarlo después | Demasiado poco impacto como exclusiva. El eco fantasmal de trayectoria y la prueba del salto lateral tienen sus propias decisiones H08–H09. |
| X09 | Producción y logística | Familia amplia. Primeras candidatas, mayor producción o segundo taller. También quedaron propuestas de lotes más grandes, elegir zonas de caída o mandar un lote al puesto. Ninguna tiene aún precio ni posición definitivos. |
| X10 | Movilidad | Profundizar la familia en una próxima pasada. M02 pide alcance y encadenamiento. Siguen como ideas el segundo salto, conservar la puntería o preparar un disparo después de encadenarlos. Determinar qué parte merece ser permanente. |
| X11 | Ballesta | Investigar **abastecimiento automático** para el puesto fijo que dispara mientras tenga flechas. La prueba manual de B01 intenta llenar el depósito con hasta la mitad de las flechas que lleva el jugador. Antes de diseñar la exclusiva, medir esa interacción y el aumento de capacidad de Reserva del vigía. Después definir fuente de las flechas, coste y destino del abastecimiento automático. |
| X12 | Cartas | Probar reservar una carta ya conocida para una oferta posterior. D26 agrega otra candidata, pagar o desbloquear la posibilidad de volver a sortear una oferta. Definirlas por separado y guardar la oferta resultante al continuar partida. |
| X13 | Láser | Probablemente entre las últimas recompensas. Su lugar antes/después de créditos o prestigio sigue abierto. T26 pide usarlo en más de un tronco. |
| X14 | Daño, cadencia e ingreso permanentes | Se aceptan en principio. Cantidades, techos y precios dependen de cuánto aceleren la progresión frente a comprar una mecánica. |
| X15 | Pipo y Brizno | Aceptadas exclusivas afectivas. Pipo puede reaccionar a una inversión. Brizno ofrece la tienda y sirve para contar historias en el juego tardío. Se quieren muy pocas reacciones mecánicas, por ejemplo al fuego y algún hito. El autor escribirá y curará los diálogos. Los actuales son provisionales. |

## Candidatas que también deben estar en la mesa

| Idea | Qué hace falta resolver |
| --- | --- |
| Velocidad del juego (*gamespeed*) | Precisar si acelera disparos, producción, pérdida de cargas, caída de semillas y ventanas de puntería. Comparar el tiempo real de un hito y la legibilidad. |
| Daño como porcentaje de la vida (T24, F06) | Distinguir tiro único de apertura de un daño periódico pequeño que se acumula. Fijar si usa vida actual o máxima, porción o tronco y si admite un tope frente a la barrera. |
| Comprar automáticamente los nodos del Atlas de menor a mayor precio | Decidir si respeta requisitos, permite reservar savia para una compra cara y cómo convive con el bono opcional por saldo al retirarse. |
| Reducir el consumo del triple y otros multidisparos (T14) | Explorar hasta **tres proyectiles por una flecha**. Revisar gasto real, oportunidades de fuego, devolución de la quinta suelta y Lluvia de flechas. |
| Daño por metro de distancia (H07) | Exclusiva de prestigio. Fijar cómo se mide la distancia y si todo impacto o solo el preciso recibe el bono. |
| Combo, estados y arcos | Considerar el techo de combo muy alto para el tramo tardío, el posible crítico propio del fuego y el traslado de cargas al siguiente blanco. El eco podría añadir cargas necróticas que aumenten el daño recibido. Revisar si el gran disparo gastando todo el carcaj o la ventana de daño tras una rotura son compras corrientes o permanentes. Son hipótesis con distinta madurez. |
| Rayo solar (O12, E07) | Se pidió transformar el antiguo evento de tormenta en una mejora de gran rayo, posiblemente de prestigio. Se prefiere un **rayo solar** en ese lugar. Distinguir del arco láser y de la Chispa que empodera flechas del suelo. |
| Segundo Atlas (I01) | Muestrear un árbol extendido cuyas ramas dependan de las permanentes compradas o un segundo árbol al completar arco y carcaj y tener prestigio. Revisar condición, moneda y persistencia. |
| Mundo y desenlace | Relacionar los aproximadamente 50 árboles previstos con la historia. Explorar un *true ending* en un espacio blanco liminal con una conversación larga con Brizno. Cantidad de árboles, condiciones del desenlace, relación con créditos y último desafío siguen abiertos. |

Para revisar las tres compras actuales conviene hacer dos pruebas. En la primera, comparar una retirada temprana con una profunda y anotar medallas por hora. En la segunda, gastar el mismo primer cobro en familias distintas y observar qué barrera supera cada una y qué cambió en la forma de jugar. La [lista de revisión y descarte](decisiones-pendientes.md) conserva los cruces con cartas, economía y encuentros.

**Fuentes del diseño.** El catálogo conserva las primeras fichas y el grill recoge las aclaraciones del autor. El 28/11 quedó descartado el hito por 500 flechas y se pidió una economía con mayor ingreso, gasto y compras tardías de varios millones de savia. [Catálogo histórico](catalogo-de-mejoras-potenciales.md) · [Grill y aclaraciones del autor](codex://threads/01a2133c-76d5-7643-abd9-bd2216bb32f3)
