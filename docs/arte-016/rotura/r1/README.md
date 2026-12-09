# R1 · Grieta de raíz a copa

La rotura del árbol 5 divide el propio tronco en dos blancos. La corteza sigue por fuera y la madera recién expuesta indica dónde se abrió. Las raíces quedan en su lugar durante todo el movimiento.

| Tiempo | Qué se ve |
| --- | --- |
| 0–0,6 s | Tronco entero con raíces, ramas cortadas y brotes. |
| 0,6–1,65 s | Una línea dentada sube por la corteza. Saltan astillas y cada mitad gira sobre su raíz hasta abrir una V. |
| 1,65–3,1 s | Las dos mitades quedan quietas. El hueco deja ver el bosque y separa los blancos. |
| 3,1–4,6 s | Cede primero la izquierda. Las dos aceleran hacia afuera, rebotan al tocar tierra y dejan un tocón con fibras arrancadas. |

El corte cambia de altura a través del espesor. Cada saliente encaja en el hueco opuesto al rebobinar. El giro hacia cámara permite leer la veta incluso en la mitad en sombra. La caída ocupa casi todo el ancho del cuadro. Para llevarla al juego conviene revisar el encuadre estrecho y ajustar las colisiones a las dos siluetas.

## Reproducir

Desde la raíz del proyecto, con Godot 4.7.2, ejecutar

```sh
godot --path . --resolution 960x540 --audio-driver Dummy --script res://docs/arte-016/rotura/estudio.gd -- r1
```

Espacio pausa y las flechas recorren los cuadros. Agregar `frames` después de `r1` exporta los 120 cuadros a 24 fps. Se verificó la secuencia renderizada a 960 × 540.

Estudio visual editable en [tronco.gd](tronco.gd). Usa el claro del proyecto y bloques de [voxel_blocks.gd](../../../../scripts/voxel_blocks.gd). La postura depende del tiempo y la dispersión usa una semilla fija. El estudio queda separado de la partida y carece de colisiones propias.
