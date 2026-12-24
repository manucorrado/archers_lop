# Archers Lop 0.22.0 | Ajustes y resultados de la demo

**Archivo del ensayo 0.22.0.** Para la versión vigente consultá [las mediciones y los accesos de 0.23.0](../ritmo-demo.md). El CSV compartido incorpora tres variantes posteriores. Las primeras cuatro corresponden a este ensayo.

**Recomendación para la próxima partida.** Probar el disparo triple, que lanza tres proyectiles con una flecha, a los precios de 0.21. En el recorrido simulado que prioriza daño y luego abastecimiento, los vaciados entre los árboles 7 y 11 bajaron de **177 a 27**. El tiempo con el carcaj vacío bajó de **196,95 a 25,10 s**. La curva C retrasa demasiado el acceso al daño si el jugador insiste en ampliar la producción antes de mejorar el arco.

[Plan original](../plan-ajustes-demo-021.md) · [Mediciones y recomendación de precios](../../practice/results/ajustes-021.md) · [840 filas por árbol y variante](../../practice/results/ajustes-021.csv) · [Tres estrategias con compras fijas](../../practice/results/lectura.md)

## Qué está activo

La campaña de Windows y el proyecto de Godot incluyen el consumo de B, el cambio de acceso a Brizno, las correcciones de paneles y sonido, las indicaciones compactas y las **Semillas aladas**, tres blancos que caen desde la copa y dejan munición. El cierre sigue en el árbol 20. Se conservan la vida, los ingresos, la producción y los ocho niveles de **Disparo adicional**, que suma una suelta por segundo por nivel antes de los multiplicadores.

Los ensayos de precios, las nuevas ofertas de cartas que modifican la vuelta y las alternativas de daño por acertar brotes del árbol 15 se pueden jugar en perfiles separados. La campaña conserva sus valores de 0.21 mientras se evalúan. Los paquetes previos y la partida grabada permanecen en sus ubicaciones originales.

## Consumo y compras

**Condiciones.** Windows, Godot 4.7.2, 60 pasos de física por segundo, semilla 1129. El control A reproduce el consumo y los precios de 0.21.0. B cambia únicamente el consumo de munición. C añade a B los 56 precios propuestos del Atlas, donde se gasta la savia de la vuelta en mejoras. La interfaz y el audio de los ensayos jugables son los de 0.22.0. El piloto modela movimientos, puntería y menús. El regreso empieza después del primer prestigio, que permite reiniciar con una ventaja permanente. Para esta comparación se duplica la savia.

| Primera vuelta con daño y apoyo | A | B | C |
|---|---:|---:|---:|
| Segundos hasta el 20, incluidos menús | 2.454,7 | 1.215,9 | 1.338,9 |
| Compras al entrar al 12 | 40 | 40 | 12 |
| Compras en 13–15 | 7 | 7 | 20 |
| Compras en 16–20 | 16 | 16 | 31 |

La estrategia de esta tabla agota primero las compras baratas tras obtener **Lluvia de flechas**, que añade tres proyectiles desde arriba por cada directo. La estrategia de compras fijas, que omite muchas de esas mejoras, tardó 45 min 18 s con B. La duración real de la demo debe comprobarse con jugadores. La diferencia de ritmo entre A y B justifica repetir una partida completa antes de retocar precios o producción.

- En el árbol 9 con colisiones reales, el arquero sostuvo cuatro triples por segundo con una reserva ganada durante la ruta. Fueron 40 sueltas en 9,95 s y 31 en 7,70 s con **Buena racha**, que aumenta el daño al encadenar aciertos. La pausa máxima fue de 15 fotogramas a 60 Hz. En el corte simulado del 18 con reserva, B logró 493 triples seguidos sin espera adicional. En el 20 aún hubo tres vaciados con esa estrategia.
- C mantiene las 173 compras de apertura del registro local. En la ruta que prioriza el taller, que produce flechas y las reparte en cuatro puestos, cuatro engranajes que aumentan la producción pasan de 12.800 a 5.825.000 de savia en conjunto. La estrategia fija termina haciendo **79 compras** en el 14. Restituir esos cuatro precios en un ensayo aparte todavía concentra hasta 50 en una visita. Se mantiene la tarifa original.
- El registro separa sueltas, proyectiles directos, secundarios, flechas pagadas, recogidas por origen y uso de la ballesta, que dispara automáticamente al tronco cuando tiene munición. Al continuar partidas antiguas, las métricas nuevas indican desde cuándo cuentan. Se probaron cero a tres flechas antes de disparar, venta del nivel 10, fallos, impactos especiales y dos cargas consecutivas de vuelos antiguos y nuevos. Se conservan los pagos históricos al devolver compras.

## Lectura y capturas

Antes de romper el 10 y elegir carta, interactuar con Brizno abre el relato disponible. A partir de ahí permite abrir la Vidriera del alba, donde se invierten medallas en ventajas permanentes. Se probó en español e inglés con teclado, botón lateral reasignado, sin relato, con relato y tras guardar y volver. El desbloqueo se conserva aunque se hayan invertido todas las medallas.

| Comprobación | Evidencia a 1280 × 720 |
|---|---|
| Ficha de Daño por flecha, que suma un 20 % del daño base por nivel | [Exceso anterior](ficha-anterior.png) · [Antes de comprar](nivel-2.png) · [Tras comprar](nivel-3.png) |
| Saldo e indicación de recogida | [999](saldo-999.png) · [1.000 y aumento temporal](saldo-1000.png) |
| Atlas completo | [Nogal con 143 de 143 niveles](nogal.png) |

La captura del fallo ya usa el nuevo texto. La ficha tomaba la altura de una etiqueta oculta antes de asignarle ancho. A 400 % medía 576 px para 216 px de contenido. Tras fijar el ancho de las etiquetas, al pasar de 2/10 a 3/10 crece de 191 a 216 px, lo necesario para mostrar cuánto falta. Se repitió al 100 % y al 400 %, con compra, devolución, máximo y cambio de foco.

El saldo conserva el rótulo, la gota fraccionaria y su posición hasta 9.999.999.999, incluso con incrementos seguidos y al desvanecerse. Se eliminaron los separadores centrados en ambos idiomas. Los impactos de lluvia conservan el color y la cifra sin repetir el nombre. El dibujo del Atlas usa el fondo del mapa. Se probaron ambos temas, cambio de tamaño, zoom, reapertura y «Ver mejoras».

## Sonido

[Escuchar la comparación antes y después](mezcla.wav). Cada par reproduce primero la mezcla anterior y luego la nueva. En orden se oyen la ballesta a 1,25, 2 y 9 m, el impacto de la rama y el golpe completo. Godot, captura de la mezcla a 44,1 kHz, mismo nivel de efectos.

| Fuente | Resultado |
|---|---|
| Golpe de rama, ataque cercano que permite recuperar flechas | Las dos capas de impacto juntas bajaron 12,04 dB. Con el movimiento del aire intacto, el conjunto bajó 6,66 dB. |
| Recogida de atados, que repone el carcaj al acercarse | 61 flechas recogidas y 12 avisos en 60 s de disparo. Máximo de dos en diez segundos móviles y separación mínima de dos segundos. Las preescuchas de ajustes siguen independientes. |
| Disparo de ballesta | −6,22, −6,27 y −6,04 dB según distancia. Se ajustó también el límite de volumen 3D del disparo para evitar que la proximidad redujera el efecto. Se registran tiempo con carga, munición y disparos. Se mantiene la potencia. |

La prueba de un minuto registró avisos a los 5, 2.905, 10.905, 13.905, 20.905, 24.904, 31.904, 34.904, 42.903, 45.903, 52.903 y 55.903 ms. La escucha corta permite comparar niveles. Queda por evaluar la fatiga durante una sesión larga.

## Pruebas independientes después de B

### Semillas aladas

[Árbol 2](semillas-2.png) · [Árbol 20 mirando hacia la copa](semillas-20.png)

Los blancos crecen un 50 %, con colisión ajustada a la forma visible. Desde la cámara inicial, muestreada a 10 Hz, en el árbol 2 se ven durante 9, 10 y 8 segundos tanto desde la copa como un 15 % más arriba. En el 20 se ven 3,9, 2,8 y 3,5 s desde la copa, frente a 3,4, 2,5 y 3,0 s desde mayor altura. Se eligió la copa.

Cada acierto reparte dos atados. Los dos primeros dejan 40 flechas cada uno y el último 160. Los restos siguen disponibles con un carcaj de 56, después de cargar dos veces y durante otra oleada. Las oleadas antiguas en curso terminan con su recompensa anterior. En 240 sueltas usando primero las semillas, un pleno reduce el gasto de flechas del taller de 216 a cero. Es el máximo sustituible en este ensayo sin viajes ni producción simultánea.

### La Horquilla

El árbol 15 lanza pares de brotes desde tres bifurcaciones. Acertar uno transmite daño al tronco. La campaña conserva el daño doble, con borde claro, pulso de salida y destello hacia el tronco. Los dos ensayos añaden al impacto directo el daño estimado de 1 o 1,5 s de tiro sostenido, limitado al 4 % o 5 % de la vida máxima. Se fija al aparecer cada brote y solo se puede cobrar una vez.

Se usó la misma partida ganada hasta el 15, con 56 flechas en el carcaj y 654 en el puesto después de **168 s de preparación adicional**. Se midió el combate con colisiones reales desde ese puesto, reservando 0,4 s para cambiar de objetivo antes de cada intento. Ningún intento vació el carcaj.

| Estrategia | Combate | Sueltas | Brotes acertados / intentos |
|---|---:|---:|---:|
| Solo tronco | 68,83 s | 689 | 0 / 0 |
| Brotes con daño doble | 79,25 s | 695 | 14 / 28 |
| Premio de 1 s, tope 4 % | 61,17 s | 535 | 11 / 22 |
| Premio de 1,5 s, tope 5 % | 54,27 s | 473 | 10 / 20 |

Ambos premios compensaron el desvío en esta posición. La barra de vida se actualizó con el primer premio y bajó 3,67 píxeles en el ensayo de 1 s y 5,50 píxeles en el de 1,5 s. Conviene empezar la prueba humana por el de 1 s. El tronco solo sigue siendo viable. Falta comparar la puntería y la lectura de la barra de vida desde otros puestos.

### Cartas

El ensayo mueve al árbol 15 las cartas ofensivas. En el 5 ofrece Paso ligero, que acelera un 15 % la marcha, Manantial, que aumenta un 30 % la producción, y Cosecha abundante, que deja 64 u 80 flechas por rotura. Si falta el taller, Carcaj profundo aporta 24 plazas en lugar de Manantial. En el 10 se completan tres opciones sin repetir la elegida ni ofrecer un efecto sin su requisito. Se conservaron ofertas antiguas, ilustraciones y efectos. Las pruebas de ambas lenguas incluyen el nuevo importe.

Comparación de la ruta fija de daño con apoyo. Todas las vueltas eligieron Hojas imantadas, que amplía dos metros la recogida, en el 10. El primer tiempo incluye menús hasta poder retirarse. Vaciados y tiempo sin flechas corresponden al tramo 5–11. La última columna incluye toda la vuelta hasta el 11 y la recogida durante la caída del tronco.

| Elección en el 5 | Hasta el primer retiro | Vaciados | Sin flechas | Flechas del tronco recogidas / soltadas |
|---|---:|---:|---:|---:|
| Corteza viva, +20 % de daño directo, control | 609,83 s | 38 | 23,99 s | 80 / 88 |
| Paso ligero | 649,73 s | 34 | 22,28 s | 80 / 88 |
| Manantial | 649,47 s | 32 | 19,73 s | 80 / 88 |
| Cosecha de 64 | 648,82 s | 26 | 17,75 s | 360 / 424 |
| Cosecha de 80 | 649,80 s | 23 | 16,50 s | 477 / 520 |

Con prioridad de taller el control tardó 2.025,67 s hasta el primer retiro y las dos cosechas 2.288,67 s. Solo se recogieron 8 de las 424 o 520 flechas del tronco y quedaron 416 o 512. En ambas hubo 10 vaciados frente a 11 del control. Conviene probar si el jugador cambia su ruta para recoger los atados antes de consolidar el nuevo orden.

## Reproducción en Windows

Con Godot 4.7.2 en el PATH, ejecutá desde la raíz. El [lanzador de ensayos](../../tests/windows/ensayo-demo.ps1) abre un perfil limpio por defecto y permite continuar el último de esa variante. Guarda un registro JSONL local por perfil en `build/ensayo-demo`. Las alternativas son `A`, `B`, `C`, `semillas`, `brotes1`, `brotes2`, `cartas64` y `cartas80`. Las últimas cinco parten de B y modifican, por separado, las semillas, el premio de los brotes o las ofertas de cartas y la cantidad de flechas de la cosecha. Para jugar con los mismos ajustes que la campaña 0.22.0, elegí `semillas`. El lanzador se usa desde el proyecto. El ZIP de Windows incluye los accesos internos habituales.

```powershell
.\tests\windows\ensayo-demo.ps1 -Variante B
.\tests\windows\ensayo-demo.ps1 -Variante B -Continuar
.\tests\run-tests.ps1
godot --headless --path . --script res://practice/compare_routes.gd -- --prestige
godot --headless --path . --script res://practice/compare_adjustments.gd
```

Si Godot está en Documentos, podés iniciar la prueba equivalente a la campaña con `.\tests\windows\ensayo-demo.ps1 -Godot "$HOME\Documents\Godot_v4.7.2-stable_win64_console.exe" -Variante semillas`. Agregá `-Continuar` para retomar ese perfil.

Para reproducir las comprobaciones opcionales, usá una sesión de PowerShell con un perfil temporal. Cerrá la sesión al terminar.

```powershell
$env:ARCHER_QA_DIR = (New-Item -ItemType Directory -Path "build/qa/ensayo-$([guid]::NewGuid())").FullName
$env:APPDATA = $env:ARCHER_QA_DIR
$env:LOCALAPPDATA = $env:ARCHER_QA_DIR
godot --headless --path . --fixed-fps 60 --script res://tests/demo_pacing.gd
godot --headless --path . --fixed-fps 60 --script res://tests/compare_rewards.gd
godot --headless --path . --max-fps 60 --script res://tests/audio_options.gd -- --minute
godot --headless --path . --max-fps 90 --script res://tests/audio_mix.gd -- --wav
foreach ($variant in 'A','B','C') {
    godot --headless --path . --script res://tests/windows/prepare_supply_trials.gd -- $variant
}
```

Pasaron las 25 pruebas y las seis comprobaciones de continuación entre procesos. Las ocho variantes iniciaron y reanudaron partidas en perfiles separados. El control de precios admite `-- --recording` con el registro privado original. Los paquetes para Windows se comprobaron en una copia de trabajo aislada. El ejecutable de campaña, la sala de pruebas y el estudio de brotes arrancaron y compartieron el mismo código de juego compilado. Los datos de la partida privada no se distribuyen.
