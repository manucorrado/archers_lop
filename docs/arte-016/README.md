# Anillos de Brizno y rotura del árbol 5

[Abrir la comparación local](index.html). Cada estudio de prestigio permite repartir medallas entre mejoras que se conservan al reiniciar. El reproductor compara las dos roturas al mismo tiempo, con velocidad regulable y selección de cuadro. Todo funciona localmente. Desde 0.17 la campaña usa Vidriera del alba (P2) con los anillos de Brizno y ramas lineales sin hojas. Se alternan las dos roturas. Aquí se conservan los estudios originales de 0.16.

## Cuatro acabados

Encargo común de arte. Conservar a Brizno, los anillos y las tres ramas de B. Llevar la imagen hacia blancos luminosos, con una sensación celestial y formas de árbol. Reducir el texto a efecto, coste, saldo y acción. Mostrar las consecuencias del reinicio al revisarlo. Comparar a 1280 × 720 con tres medallas al cerrar el árbol 20. Simular también el primer retorno en el 5. Cada carpeta conserva el dibujo SVG, los estilos y el comportamiento en su HTML.

| Fuente editable | Qué aporta | Qué probar al trasladarla al juego |
|---|---|---|
| [P1 · Marfil tallado](p1/index.html) | Mantiene la lectura izquierda a derecha de B. Las hojas parecen grabadas en la madera. | Las vetas finas se pierden al reducir. |
| [P2 · Vidriera del alba](p2/index.html) | El vidrio de color suave separa las tres ramas alrededor del personaje. | El fondo facetado compite con los sellos. |
| [P3 · Copa de nubes](p3/index.html) | La copa suspendida y las raíces sobre las nubes hacen que el reinicio parezca un lugar distinto. | Revisar el contraste de la rama más alta contra el halo. |
| [P4 · Herbario de luz](p4/index.html) | Las capas blancas rodean a Brizno con luz cálida. Los sellos quedan despejados y conservan la disposición de B. | Verificar sombras y nitidez del personaje a tamaño de juego. |

La versión elegida conserva el vidrio de P2. El [árbol jugable](../../scripts/prestige_tree.gd) ilumina las ramas elegidas.

## Dos maneras de abrir el tronco

Encargo común de animación. Partir la madera visible del propio quinto árbol, mantener dos blancos legibles y dejar que el peso se note al caer. Usar la cámara, la luz y los bloques del claro en ambos estudios. La pausa entre apertura y caída se acorta a propósito. En juego dependería de la vida restante.

- [R1 · Grieta de raíz a copa](rotura/r1/README.md) abre una V. Es mi recomendación para el 5 porque se entiende dónde apuntar en cuanto se separan las mitades. La caída lateral necesita espacio en pantalla. [Video](rotura/r1/rotura.webm).
- [R2 · Desgarro en diagonal](rotura/r2/README.md) desplaza una cuña y derrumba el tronco por partes. Tiene más peso y deja dos blancos de tamaños distintos. Conviene revisar dónde cae el límite de impacto al acercarse. [Video](rotura/r2/rotura.webm).

Los originales son geometría y animación por código en Godot. Usan recursos del proyecto, sin materiales externos nuevos. Se comprobó la reproducción de las dos secuencias en Godot y de sus exportaciones en Chrome. La [adaptación jugable](../../scripts/timber_fracture.gd) mueve las colisiones con la madera y conserva la postura al guardar.

### Regenerar los videos

Desde la raíz, con Godot 4.7.2, Node, Playwright y Chrome disponibles, ejecutar lo siguiente. Omitir `frames` abre el estudio interactivo. Espacio pausa y las flechas recorren cuadros.

```sh
godot --path . --resolution 960x540 --audio-driver Dummy --script res://docs/arte-016/rotura/estudio.gd -- r1 frames
godot --path . --resolution 960x540 --audio-driver Dummy --script res://docs/arte-016/rotura/estudio.gd -- r2 frames
node docs/arte-016/rotura/video.cjs r1 r2
```

Cada secuencia tiene 120 cuadros de 960 × 540 a 24 fps. El estudio escribe los PNG en `build/qa/rotura016`. El codificador genera un WebM VP8 de cinco segundos por variante junto a su fuente.
