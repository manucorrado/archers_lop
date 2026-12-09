# R2 · Desgarro en diagonal

En el árbol 5, el primer golpe abre el tronco desde la copa hasta el costado derecho. Una cuña pierde el apoyo y baja un escalón. La veta clara indica dónde se separó la madera y cada mitad conserva parte de la corteza y una rama.

| Tiempo | Qué se ve |
| --- | --- |
| 0–0,60 s | Tronco entero con raíces y brotes. |
| 0,60–1,65 s | La grieta baja por la veta, saltan astillas y la cuña gira al deslizarse. |
| 1,65–3,10 s | Quedan dos siluetas estables para apuntar. El hueco permite distinguirlas incluso sin indicadores. |
| 3,10–4,60 s | El golpe final desprende la copa derecha. La cuña rueda, cae la copa y por último vuelca el lado izquierdo. Queda el tocón con los anillos expuestos. |
| 4,60–5 s | Reposo antes de repetir. |

La asimetría deja una zona más angosta a la derecha. Si se elige esta versión, conviene probar la puntería sobre esa pieza a la distancia real de juego. El estudio muestra el movimiento y las superficies visibles. Las colisiones y el daño quedan fuera de la maqueta.

## Reproducir y ajustar

Desde la raíz del proyecto, con Godot 4.7.2, ejecutar

```sh
godot --path . --resolution 960x540 --script res://docs/arte-016/rotura/estudio.gd -- r2
```

Espacio pausa y las flechas recorren la animación cuadro a cuadro. Agregar `frames` al final exporta 120 PNG a 24 fps en `build/qa/rotura016/r2`.

El modelo se genera en [tronco.gd](tronco.gd) con los bloques del proyecto y se ilumina en el claro compartido. No usa recursos externos. `CUT` define las alturas complementarias de ambas piezas. Las fibras salen a la vista al separarse. `pose(t)` calcula la posición de cada fragmento y astilla desde el tiempo absoluto para poder retroceder.
