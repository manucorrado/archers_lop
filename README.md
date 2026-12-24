# Archers Lop

Juego de arquería en primera persona para Windows, con veinte blancos. Los impactos te dan savia para mejorar tu arquero. Los troncos alternan entre una grieta en V y un corte diagonal. El quinto árbol se parte en dos blancos independientes y el décimo tiene tres puntos débiles que se activan por turno. Desde el décimo, los troncos tienen corteza más oscura. Al romper los blancos 5, 10 y 15 elegís una carta que cambia tus habilidades durante la vuelta. Las primeras opciones ayudan a moverte o abastecerte. Las ofensivas aparecen al terminar el 15. La vuelta termina cuando rompés el 20. Podés cambiar entre español e inglés desde el inicio o Ajustes.

[Textos de Brizno para revisar](docs/textos-de-brizno.md) · [Pendientes para publicar la demo](docs/salida-demo.md) · [Mediciones de las rutas](practice/results/lectura.md) · [Cuatro árboles de prestigio y dos roturas animadas](docs/arte-016/index.html)

[Ajustes de la demo 0.22.0, capturas y ensayos](docs/ajustes-demo-021/lectura.md) · [Plan original](docs/plan-ajustes-demo-021.md)

## Jugar en Windows

Para medir la 0.23 con el proyecto local, usá [Daño con registro](tests/windows/Jugar-dano.cmd) o [Producción con registro](tests/windows/Jugar-produccion.cmd). Los dos accesos conservan su propio progreso. Al reabrir, elegí **Continuar**. El registro queda en `build/ensayo-demo` y no se envía por Internet. [Condiciones y resultados](docs/ritmo-demo.md).

Abrí [Archers Lop 0.23.0](build/versiones/0.23.0/windows/ArchersLop.exe). Para una comparación limpia, usá los perfiles separados de [Producción](build/itch/0.23.0/Probar-produccion.cmd) y [Daño](build/itch/0.23.0/Probar-dano.cmd). El [paquete interno de Windows de 64 bits](build/itch/ArchersLop-0.23.0-prueba-interna-win64.zip) reúne los accesos. También podés abrir [project.godot](project.godot) con Godot 4.7.2 y pulsar **F5**.

Cada acceso `Probar-*.cmd` **reinicia su prueba** al abrirlo. Para retomar, usá el acceso correspondiente de la [carpeta Continuar](build/itch/0.23.0/Continuar/) o agregá `continuar` al comando, por ejemplo `.\Probar-prestigio.cmd continuar`. Cerrá el juego antes de repetir. Se conservan los ajustes y los récords de cada perfil de prueba.

La demo termina en el árbol 20. Al romper el 10, Brizno te invita a reiniciar con una mejora permanente antes de la barrera del 11. La campaña conserva tu partida de versiones anteriores en la carpeta histórica de Godot. Cerrá la versión anterior antes de continuar con el mismo perfil. Los accesos de prueba usan perfiles separados por versión.

| Control | Acción |
|---|---|
| WASD y ratón | Caminar y mirar |
| Espacio | Saltar. Con la mejora de salto, mirar hacia un atado cercano al saltar te lleva hasta él |
| Clic izquierdo / mantener | Soltar una flecha / repetir el disparo |
| Botón derecho mantenido | Acercar la mira |
| 1, 2, 3 o la rueda del mouse | Equipar el arco de rama, el rápido o el largo, entre los comprados |
| E cerca de Pipo | Abrir las mejoras. E o Esc para volver al claro |
| E cerca de Brizno | Escuchar el relato o pasar de página. Tras la carta del árbol 10, abrir las mejoras permanentes. Esc cierra la charla |
| E junto a la ballesta | Pasar hasta la mitad de las flechas del carcaj a las plazas libres del depósito |
| Clic izquierdo / derecho en un nodo | Comprar un nivel / devolver un nivel después de desbloquear los reembolsos |
| Rueda sobre el árbol / arrastrar el fondo | Acercar o alejar el dibujo / recorrerlo. Inicio recupera la vista completa |
| R cerca de Pipo | Acariciarlo después de desbloquear la mejora |
| F cerca del nudo | Golpear con la rama. Con el carcaj vacío, el golpe puede desprender cuatro flechas |
| Esc | Pausar y acceder al guardado, los ajustes y la opción de empezar de nuevo |

**Primera vuelta.** Empezás con 24 flechas. Buscá a Pipo, el ovejero sentado a la izquierda del taller, entre el pino y el sendero. Acercate y apretá **E** para abrir el árbol de mejoras a pantalla completa. Comprá el primer nivel de daño gratis en el centro del mapa. El arco inicial pasa de 10 a 12 de daño. Cada árbol tiene un presupuesto de savia. Cobrás aproximadamente el 90 % al quitarle vida y el resto al romperlo. El primero paga 18 y 2. Los precios aumentan con la profundidad de cada rama.

El taller cuesta 17 de savia. Produce 1,25 flechas por segundo y lanza tandas de tres. Seguí el vuelo y acercate al atado para recogerlo. Si el carcaj se llena, el resto queda en el suelo. **Rueda de savia** cuesta 21 y duplica la producción base a 2,5 flechas por segundo. Manda tres cada 1,2 segundos.

Desde el árbol 11, **Atados abundantes** suma tres flechas por envío sin cambiar la frecuencia. Requiere **Recogida de hojas**, que amplía el radio de recogida. Los dos niveles cuestan 400.000 y 32.000.000 de savia. Probá el árbol 20 con [3](build/itch/0.23.0/Probar-atados-base.cmd), [6](build/itch/0.23.0/Probar-atados-intermedio.cmd) o [9 flechas](build/itch/0.23.0/Probar-atados-comprados.cmd) por envío. [Comparación de viajes y ráfagas](docs/ritmo-demo.md).

La huella te guía a Pipo hasta la primera compra o hasta los 90 segundos de juego activo. Después, al acercarte y mirarlo, sigue apareciendo la tecla de interacción. Durante los primeros diez minutos la mira también puede señalar un atado cuando te hacen falta flechas. Después, un atado que lleva al menos 90 segundos sin recoger puede recibir un aviso de ocho segundos. Las primeras cinco recogidas muestran la cantidad obtenida. Cada recogida actualiza el carcaj. Oís hasta dos recogidas por cada diez segundos, con al menos dos segundos entre sonidos. Al acertar con la rama se oye un golpe de madera además del movimiento.

A la derecha del sendero flota **Brizno**, el mensajero alado. Al principio, **E** abre el relato disponible. Una vez elegida la carta del árbol 10, **E** abre la Vidriera del alba, donde elegís qué mejoras conservar al reiniciar. Otra **E** abre el relato. **Esc** vuelve al claro. Las charlas se retoman al reabrir el juego. Podés editar [sus relatos bilingües](assets/charlas_de_brizno.tres) en el Inspector.

**Prestigio.** Al romper el 10 y elegir la carta, Brizno salta en el claro. Desde **Mejoras permanentes** en el resumen podés gastar las tres primeras medallas y confirmar el reinicio en el árbol 1. También podés seguir al 11 y visitar a Brizno para cobrarlas después.

Con el mismo equipo y el mismo tipo de acierto, cambiar de árbol conserva el daño. La gota junto al saldo muestra la fracción de savia acumulada. En el árbol 2, tres golpes de 18 pagan 0, 1 y 1. Al continuar una partida anterior se ajustan la vida restante y las flechas en vuelo a la escala nueva. Se respetan los cobros previos y el reembolso de lo pagado. [Vida y savia por árbol](docs/curvas-de-costes-incrementales.md).

Como ajuste provisional de la demo, los hitos 5, 10 y 15 dan una cada uno por única vez y cada nuevo cierre del 20 suma una. Podés seguir y cobrar juntas las pendientes al reiniciar. Por dos medallas cada una, podés combinar +50 % de daño del arco, +50 % de cadencia y el doble de savia del árbol. Tocá un nodo elegido para recuperar sus medallas. Revisá el saldo antes de confirmar el regreso al árbol 1. [Probar el cierre](build/itch/0.23.0/Probar-prestigio.cmd) · [Diseño y candidatas](docs/prestigio.md) · [Estudios originales de arte](docs/arte-016/index.html)

El Atlas de Pipo ocupa toda la pantalla y abre con **Nogal y latón (C)**. Podés cambiar a **Lino y tinta (A)** desde **Ajustes → Vista y lectura → Aspecto del Atlas**. La elección se guarda en este equipo. Pasá el mouse o enfocá un nodo con el teclado para ver su ficha. Cada compra revela los vecinos y otro tramo del dibujo. Al completar todos los niveles se destaca el dibujo del arco y el carcaj. **Buena racha** cuesta 100 de savia y habilita el combo, que aumenta hasta un 50 % el daño de las próximas flechas directas al encadenar aciertos. El décimo nivel de daño cuesta 1.600 y activa el **disparo triple**, que lanza tres proyectiles en abanico por una sola flecha. Después del arco largo podés comprar **Lluvia de flechas** por 6.400 para que caigan otras tres por cada proyectil directo, nueve con el triple.

La **Ballesta del claro** se compra siguiendo la Rueda de savia y cuatro engranajes del taller. Con munición en su depósito dispara sola mientras buscás flechas o apuntás con el arco. En cada resumen, **Registro de la vuelta** muestra cuánto duró cada blanco y compara tus tiempos por acto y de la demo completa con tus récords locales. El tiempo se mide hasta el golpe que rompe el blanco. Empezar de nuevo conserva los récords.

La diana temporal da daño de precisión al acertar. En el árbol 15, **La Horquilla** lanza brotes móviles desde tres bifurcaciones, con la central junto a la copa. Acertar un brote suma al impacto el equivalente a un segundo de tiro sostenido con tu equipo, con un máximo adicional del 4 % de la vida total del árbol. La mejora **Semillas aladas** habilita tandas de tres semillas. Cada acierto deja dos atados con 40 flechas en total. El tercer acierto deja 160, para un total de 240. Lo que no entra en el carcaj queda en el suelo. Los números de daño siguen el lugar del impacto al girar la cámara.

Al terminar una vuelta, el registro muestra el tiempo hasta romper el blanco 20, las compras al entrar al 10, el daño por fuente, las sueltas, los proyectiles y el consumo de munición. Al cambiar de ventana el claro sigue en marcha por defecto. Podés activar **Ajustes → Vista y lectura → Pausar al cambiar de ventana**. Durante el juego en segundo plano avanzan el taller y los dos relojes. Una pausa manual detiene la simulación y solo suma al total mientras la ventana está en primer plano.

**Sonidos.** En **Ajustes → Sonido**, elegí por separado la suelta de cuerda, el impacto y la recogida de flechas. Para recoger atados podés elegir **Roce de varillas** o **Roce de tela**. Los perfiles nuevos empiezan con **Roce de varillas**, **Cuerda y fibra** para la suelta y **Dardo 1 (golpe sordo)** para el impacto. Usá **Escuchar** para comparar cada opción al volumen que tendrá en el claro. **Escuchar ráfaga** reproduce el arco y su impacto a alta cadencia. [Grabaciones y créditos](assets/audio/freesound/CREDITOS.md)

**Guardar y continuar.** Podés guardar desde pausa. También se guardan las compras, los cambios de blanco y de fase y las recompensas. En el menú de inicio, **Continuar** recupera la partida. Si cerraste mientras elegías la recompensa, vuelven las mismas tres cartas. Al continuar una vuelta anterior a 0.23, se conservan sus cartas y el daño doble de los brotes hasta reiniciar. En una vuelta nueva, Cosecha abundante deja 64 flechas junto a cada árbol que derribás después de elegirla. Si terminaste la versión de diez blancos, desde su resumen podés continuar al 11. Durante la pausa y con el juego cerrado se detienen el reloj de juego activo y el taller.

[Árbol, precios y opciones para la demo](docs/arbol-de-la-demo.md) · [Catálogo de mejoras potenciales](docs/catalogo-de-mejoras-potenciales.md) · [Comparar los tres diseños de los estados de compra](docs/atlas-estados/index.html) · [Comparar 16 tipografías para el Atlas](docs/atlas-tipografias/index.html)

## Cambiar un asset desde el editor

Abrí [el pino](assets/pino.tscn) o [el atado de flechas](assets/haz.tscn) en Godot. Seleccioná la raíz y cambiá la silueta en el Inspector. El pino permite variar semilla, altura y ancho. El atado permite cambiar la cantidad de flechas dibujadas, el largo y la apertura. La cantidad que recoge el jugador depende de las flechas que haya en el suelo.

En [la receta de la flecha](assets/flecha.tres) podés ajustar las plumas y la punta. Para cambiar un color en varias piezas a la vez, editá [la paleta del claro](assets/paleta_claro.tres). Usá **Guardar escena como** para conservar variantes independientes. Asigná la escena nueva a uno de los espacios del [kit del claro](assets/kit_claro.tres) y pulsá **F5** para verla en la partida.

Para pedir una corrección puntual, sacá una captura desde donde lo viste al jugar. Marcá la pieza y escribí el cambio que querés, por ejemplo «acortar esta punta» o «que se distinga esta mitad del tronco».

## Comparar las rutas de taller y daño

Abrí la [Sala de pruebas para Windows](build/versiones/0.23.0/practice/SalaDePruebas.exe), o abrí [la escena de práctica](practice/practice_room.tscn) en Godot y pulsá **F6**. Elegí **Ruta de taller** y pulsá **Jugar**. Con **F2** volvés al panel en cualquier momento. Elegí **Ruta de daño** para repetir el árbol 8 con la otra partida. Al cargar una ruta recuperás su punto de partida original.

En el taller invertiste en producir más flechas para recoger. En la ruta de daño ya tenés el disparo triple, que gasta una flecha del carcaj para lanzar tres proyectiles. Probá disparar hasta vaciarlo y volver a abastecerte. Compará cuántas sueltas necesitás para romper el árbol y cuánto tardás en volver a disparar.

Para comparar las roturas, elegí el **árbol 5**, seleccioná **R1    Apertura en V** o **R2    Corte diagonal** y pulsá **Ir al árbol**. En la campaña el orden se invierte al reiniciar después de haber visto la división del quinto. Continuar conserva la animación y su avance.

Desde el panel podés elegir un árbol, fijar savia y flechas, cambiar niveles de mejora o jugar a ×1 y ×10. **Capturar** guarda tu propio punto en el perfil de práctica. **Restaurar captura** lo recupera incluso después de cerrar la sala. Los dos escenarios incluidos y los récords de la campaña se guardan por separado.

La [comparación por árbol](practice/results/comparacion.csv) recoge tres recorridos simulados desde el inicio hasta el árbol 20. Para comprobar que los datos siguen coincidiendo con las reglas del juego, ejecutá `godot --headless --path . --script res://practice/compare_routes.gd`. Añadí `-- --write` para regenerar la tabla y las dos partidas después de un cambio de balance.

Las exportaciones también dejan una copia de cada ejecutable en `build/versiones`, agrupada por versión. Si Windows tiene un ejecutable anterior abierto, usá la copia de la versión nueva después de cerrar la anterior. Los accesos internos separan perfiles por versión. Para retomar una campaña normal, usá **Continuar** desde el ejecutable normal.

## Verificar y exportar

Con Godot 4.7.2 en el PATH, ejecutá las pruebas en PowerShell. Usan perfiles temporales para conservar la partida personal.

```powershell
.\tests\run-tests.ps1
```

Para regenerar juntas las cuatro variantes de Windows, ejecutá `./tests/export-windows.ps1 -Godot godot`. Para regenerar solo el ejecutable de campaña, instalá las plantillas de exportación correspondientes a tu versión de Godot. El preset **Windows Desktop** empaqueta los recursos dentro del ejecutable.

```powershell
New-Item -ItemType Directory -Force build/windows
godot --headless --path . --import
godot --headless --path . --export-release "Windows Desktop" build/windows/ArchersLop.exe
```

Para generar el ejecutable privado de la sala, creá la carpeta `build/practice` y usá el preset **Sala de pruebas Windows**. La exportación de tienda excluye la sala y sus partidas.

El [diseño de campaña](docs/PRD.md) se evalúa por separado del ritmo de la demo. Las ventajas del prestigio deberán ser necesarias para completar el 100 % de unos 50 árboles en alrededor de cuatro horas contando los reinicios. Las [reglas de la build](docs/arbol-de-la-demo.md), el [modelo de costes e ingreso de savia](docs/curvas-de-costes-incrementales.md), el [árbol de prestigio](docs/prestigio.md) y el [registro de decisiones pendientes](docs/decisiones-pendientes.md) documentan qué se juega hoy y qué está en diseño. Las [próximas tareas](docs/proximas-tareas.md) reúnen el corte de la demo, la build de práctica y la preparación de itch.io y Steam.

Para revisar los nombres, el [índice de mejoras, cartas, prestigios y fenómenos](docs/lista-de-mejoras.md) explica en una línea qué hace cada uno y en qué estado está.

El [flujo de integración del repositorio](AGENTS.md) se aplica a todas las contribuciones.
