# Archers Lop · Textos de Brizno

**14 de diciembre de 2026.** Brizno tiene **7 relatos jugables, todos provisorios**, con 14 páginas en español y las mismas 14 en inglés. La despedida todavía necesita la frase del autor. La invitación al primer reinicio aparece al romper el 10 y usa textos de interfaz.

Podés escribir acá mismo. Debajo de cada relato anotá «queda», «sacar» o el reemplazo en español. Si querés un corte de página, dejá una línea en blanco. Nos ocupamos de adaptar el inglés y pasar los cambios al juego. Los títulos cortos de esta hoja son para ubicarnos durante la revisión.

[Despedida](#despedida-pendiente) · [Relatos jugables](#relatos-jugables) · [Textos de prueba](#textos-de-prueba) · [Interfaz](#interfaz)

## Despedida pendiente

**Al romper el árbol 10**, antes de la barrera del 11, Brizno todavía es afable. En el resumen da un salto con giro junto a la invitación al prestigio para señalar que ya podés cobrar las primeras tres medallas. El gesto se ve una vez. Con «Balanceo y vibración» en 0 %, Brizno aparece quieto.

El botón «Hablar con Brizno» abre la **Vidriera del alba**, donde gastás las medallas en mejoras de **prestigio**. Al reiniciar, esas mejoras acompañan al jugador desde el primer árbol. Hoy la pantalla explica el intercambio sin un parlamento de Brizno.

**Después de romper el árbol 1 con una mejora permanente**, la próxima charla nueva debe ser la primera irreverencia de Brizno. Se busca que una observación suya haga que el jugador reconsidere la amabilidad de los encuentros anteriores. Puede ser una sola página. [Acuerdo sobre el cierre](decisiones-pendientes.md#corte-de-demo)

**Texto del autor en español** (`prestige_farewell`)

> [Escribí acá la despedida.]

**Nota para integrar.** El juego reserva esa oportunidad aunque la traducción esté incompleta. Cuando haya páginas válidas en ambos idiomas, la despedida tendrá prioridad entre los relatos nuevos y se podrá terminar una sola vez. Si el jugador dejó otra charla a medias, primero la retoma. Hoy, al volver a hablar, encuentra los relatos habituales.

## Relatos jugables

Acercate a Brizno en el claro. Con los controles por defecto, **E** abre la Vidriera y otra **E** abre el relato. El juego pausa la acción mientras leés. **E** avanza y, en la última página, registra que terminaste. **Esc** permite salir y retomar la página pendiente.

El orden de abajo es el que usa el juego para elegir **el primer relato disponible que todavía no terminaste**. Por eso podés escuchar la historia del sombrero ya en el árbol 1. Al agotar las novedades, Brizno elige entre los dos relatos repetibles el que menos veces terminaste. En caso de empate, gana el sombrero. Al reiniciar con prestigio se conserva el historial de relatos terminados y se descarta la página a medias.

### 1. La carta para Pipo

`arrival` · Desde el árbol 1. Es la presentación y tiene prioridad entre los relatos comunes, incluso si recién hablás con Brizno mucho más adelante.

| Página | Español | Inglés |
|---|---|---|
| 1 | Soy Brizno. Traigo cartas de la otra punta del monte. ¿Me sostenés esta un segundo? Tengo una hoja en el ala. | I'm Brizno. I bring letters from the far side of the woods. Hold this one a second, would you? I've got a leaf stuck in my wing. |
| 2 | Ahí está. Gracias. Esa es para Pipo. Desde que le llegó una con olor a queso, espera al cartero todos los días. | There. Thanks. That one's for Pipo. Ever since he got a letter that smelled of cheese, he waits for the post every day. |

**Decisión o versión nueva en español** —

### 2. La respuesta del árbol

`last_tree` · Solo en el árbol 10, donde se abren huecos en el tronco.

| Página | Español | Inglés |
|---|---|---|
| 1 | De chico le escribí una carta al árbol más alto del monte. La metí en un hueco como esos. | When I was a kit, I wrote to the tallest tree in the woods. I tucked the letter into a hollow like one of those. |
| 2 | Cada primavera me cae una bellota en el techo. Para mí que me está contestando. | Every spring an acorn lands on my roof. I think that's my answer. |

**Decisión o versión nueva en español** —

### 3. El arroyo y la rana

`far_side` · Desde el árbol 6. Puede esperar hasta cualquier árbol posterior.

| Página | Español | Inglés |
|---|---|---|
| 1 | ¿Oíste? Desde que cayó aquel tronco se escucha el arroyo de allá atrás. | Hear that? Since the big trunk fell, you can hear the creek behind it. |
| 2 | Anoche dormí con la ventana abierta. Hacía años que no me despertaba una rana. | I slept with my window open last night. First time in years a frog woke me up. |

**Decisión o versión nueva en español** —

### 4. Los mellizos

`twins` · Solo en el árbol 5, después de que el tronco se divide en dos mitades que se rompen por separado. Conviene hablarle antes de terminar el árbol.

| Página | Español | Inglés |
|---|---|---|
| 1 | Mi abuela llamaba a ese tronco «los mellizos». Apoyaba una oreja en cada mitad. | My gran called that trunk “the twins.” She'd put an ear to each half. |
| 2 | Decía que discutían por quién daba mejor sombra. Yo siempre escuché crujidos, nomás. | She said they argued over which one cast the better shade. All I ever heard was creaking. |

**Decisión o versión nueva en español** —

### 5. El pájaro carpintero

`workshop` · En cualquier árbol, mientras tengas comprado el **Taller de flechas**, que produce munición y la reparte por el claro para que la recojas.

| Página | Español | Inglés |
|---|---|---|
| 1 | La primera vez que escuché ese taller creí que había llegado un pájaro carpintero enorme. | First time I heard that workshop, I thought a giant woodpecker had moved in. |
| 2 | Le dejé una lombriz en el banco. Hoy a la mañana ya no estaba. No saquemos conclusiones. | I left a worm on the workbench. It was gone this morning. Let's keep an open mind. |

**Decisión o versión nueva en español** —

### 6. El del sombrero

`pockets` · Disponible desde el principio. Puede repetirse cuando se agotan las historias nuevas disponibles.

| Página | Español | Inglés |
|---|---|---|
| 1 | ¿Ves este bolsillo? Acá guardo las cartas que llegan sin dirección. | See this pocket? It's for letters that come without an address. |
| 2 | La de arriba dice «al del sombrero». Hace tres inviernos que ando mirando sombreros. | The top one says “to the fellow with the hat.” I've been checking hats for three winters. |

**Decisión o versión nueva en español** —

### 7. La semillita

`seed` · Disponible desde el principio. Puede repetirse en las mismas condiciones que la del sombrero.

| Página | Español | Inglés |
|---|---|---|
| 1 | Si alguna vez ves una semillita como la mía entre el pasto, dejala ahí. | If you spot a little seed like mine in the grass, leave it be. |
| 2 | La primavera pasada me quedé dormido al sol. Me desperté con dos gorriones haciendo fila. | I dozed off in the sun last spring. Woke up with two sparrows waiting in line. |

**Decisión o versión nueva en español** —

## Textos de prueba

La prueba de guardado agrega estas dos páginas en memoria cuando falta la despedida. Sirven para reconocer la página al cerrar y continuar. Solo aparecen en esa prueba. [Recorrido de guardado](../tests/prestige_checkpoint_journey.gd)

| Página | Español | Inglés |
|---|---|---|
| 1 | Ensayo de despedida, página uno. | Farewell test, page one. |
| 2 | Ensayo de despedida, página dos. | Farewell test, page two. |

La prueba del catálogo también usa palabras sueltas para detectar traducciones incompletas, identificadores duplicados y prioridades. Se incluyen acá por si buscás todos los marcadores de posición. [Prueba de relatos](../tests/narrative.gd)

| Caso | Español | Inglés |
|---|---|---|
| Falta un idioma o hay una página en blanco | Hola | Ausente o un espacio |
| Distinta cantidad de páginas | Hola / Chau | Hello |
| Entrada válida | Listo | Ready |
| Mismo identificador otra vez | Otro | Another |
| Relato común de control | A | B |
| Despedida de control | C | Primero vacío, después D |

## Interfaz

Estas líneas acompañan la visita y el reinicio. El juego las presenta como opciones, ayudas o avisos, fuera de la voz de Brizno. Se muestran las teclas predeterminadas. Las teclas reasignadas y las cifras cambian según la partida.

### Encuentro y lectura

| Español | Inglés |
|---|---|
| E · Brizno · Prestigio y relatos | E · Brizno · Prestige and stories |
| E · Escuchar a Brizno | E · Listen to Brizno |
| E · Retomar el relato | E · Resume story |
| E · Brizno tiene algo que decirte | E · Brizno has news for you |
| Sin relatos por ahora | No stories right now |
| Brizno | Brizno |
| 1 / 2 | 1 / 2 |
| E · Seguir | E · Next |
| Esc · Volver al claro | Esc · Back to the clearing |
| E · Volver al claro | E · Back to the clearing |
| Volver al claro | Back to the clearing |

El aviso «Brizno tiene algo que decirte» está reservado para la despedida disponible. «Sin relatos por ahora» es la alternativa prevista si el catálogo se queda sin opciones.

### Vidriera y medallas

Las **medallas** pagan las mejoras permanentes. Los valores muestran ejemplos del primer recorrido y del siguiente. La **savia** paga las mejoras del **Atlas de Pipo**, que se pierden al reiniciar. La **cadencia** indica cuántas veces por segundo podés disparar.

| Español | Inglés |
|---|---|
| Brizno te espera | Brizno is waiting |
| Fin de la demo | Demo complete |
| Medallas por cobrar · 3 | Medals to claim · 3 |
| Hablar con Brizno | Talk to Brizno |
| Podés probar el próximo árbol y volver a Brizno cuando quieras. | Try the next tree and return to Brizno whenever you choose. |
| Blanco 11 · Brizno ya puede ayudarte a reiniciar con una mejora permanente. | Target 11 · Brizno can now help you reset with a permanent upgrade. |
| Reiniciar con Brizno · +1 | Reset with Brizno · +1 |
| Si seguís, conservás lo pendiente hasta el próximo jefe. | Continue to carry pending medals to the next boss. |
| PRESTIGIO   ·   ÁRBOL 10 | PRESTIGE   ·   TREE 10 |
| Vidriera del alba | Dawn in stained glass |
| Al reiniciar con Brizno, conservás las mejoras que elijas. | Reset with Brizno to keep the upgrades you choose. |
| Podés volver al árbol 1 con una mejora permanente. | Return to tree 1 with a permanent upgrade. |
| Podés reiniciar ahora o seguir hasta el árbol 10 para sumar otra medalla. | Reset now or break tree 10 to earn another medal. |
| Medallas libres · 3 | Free medals · 3 |
| En mano 0 · Invertidas 0 · Hasta el árbol 10 +3 · Selección −0 | Held 0 · Invested 0 · Tree 10 +3 · Selection −0 |
| +3 en esta vuelta | +3 this run |
| Ganás tus primeras 3 medallas al romper el árbol 10. | Earn your first 3 medals by breaking tree 10. |
| Próxima medalla al romper el árbol 5. | Next medal at tree 5. |
| Daño del arco +50 % | Bow damage +50% |
| Cadencia del arco +50 % | Bow firing rate +50% |
| Savia del árbol ×2 | Tree sap ×2 |
| Elegida | Selected |
| Elegida. Pulsá para devolver | Selected. Press to refund |
| Faltan medallas | Need medals |
| Disponible | Available |
| Activa | Active |
| Elegí al reiniciar | Choose on reset |
| 2 medallas | 2 medals |
| Volver al resumen | Back to results |
| Revisar reinicio | Review reset |

### Confirmación y aviso si se empieza de nuevo

Las **cartas** modifican la vuelta en curso. Los **depósitos** guardan munición. El reparto de medallas en los jefes 5, 10 y 15 es provisional para la demo.

| Español | Inglés |
|---|---|
| ¿Volvés al árbol 1? | Return to tree 1? |
| Volvés al árbol 1 con el arco de rama y 24 flechas. Se reinician la savia, el Atlas, los demás arcos, las cartas y los depósitos. | Return to tree 1 with the branch bow and 24 arrows. Sap, Atlas upgrades, other bows, cards and stores reset. |
| Conservás estas ramas, las medallas libres, los récords, los ajustes y los relatos. | You keep these branches, free medals, records, settings and stories. |
| En la próxima vuelta, los jefes 5, 10 y 15 dan una medalla nueva cada uno. Podés seguir y cobrarlas juntas. | Next run, bosses 5, 10 and 15 each award one new medal. Keep going to claim them together. |
| Confirmar y volver al árbol 1 | Confirm and return to tree 1 |
| Volver a las mejoras | Back to upgrades |
| Al empezar de nuevo perdés las medallas pendientes. Podés cobrarlas al reiniciar con Brizno en el claro o desde el resumen. | Starting over forfeits pending medals. Claim them by resetting with Brizno in the clearing or from the results. |

## Fuentes para actualizar esta hoja

- [Catálogo que lee la campaña](../assets/charlas_de_brizno.tres) · [Orden y condiciones](../scripts/forest_stories.gd) · [Lectura e historial](../scripts/brizno_dialogue.gd)
- [Habilitación de la despedida](../scripts/run.gd) · [Encuentro y guardado entre vueltas](../scripts/game.gd)
- [Botones y avisos](../scripts/interface.gd) · [Gesto de Brizno en el resumen](../scripts/brizno_invitation.gd) · [Estados de las ramas](../scripts/prestige_tree.gd)

Las posibles reacciones a hitos y la conversación larga del final de la campaña siguen como ideas de diseño sin parlamentos escritos en el catálogo. [Narrativa de campaña](prestigio.md)
