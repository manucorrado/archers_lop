# Semillero fugitivo

La variante elegida para probar el árbol 15 es **La horquilla**. Dos brotes huyen en sentidos opuestos y devuelven daño al tronco cuando los acertás. El [prototipo de Windows](../../build/semillero/SemilleroFugitivo.exe) abre directamente el encuentro. En Godot 4.7.2, abrí [la escena](estudio.tscn) y pulsá **F6**.

Con **Esc** podés repetir o probar **La vaina**, cuyo único brote se detiene y se abre. Para empezar por esa variante de comparación, abrí el ejecutable con el argumento `-- --vaina`.

## Para probar con otra persona

La consigna es **«Rompé el árbol»**. El clic izquierdo dispara, el derecho acerca la mira y WASD mueve al arquero. Dejá que la persona elija a qué apuntar. Al terminar preguntale qué le pasó al árbol cuando acertó o dejó escapar un brote. Si juega otra persona, podés invertir el orden de las variantes.

El botón **Ver registro** muestra el último intento terminado de cada variante en esa sesión. Anota el tiempo hasta el primer acierto en un brote, los aciertos al tronco y a los brotes, cuántos escaparon y el tiempo total. La explicación del jugador permite interpretar esos números. Se puede completar cada encuentro disparando siempre al cuerpo.

## Qué se compara

| Variante | Decisión durante una oleada |
|---|---|
| [La vaina](vaina/direccion.md) | Un brote corre, planta las raíces y abre dos valvas durante 1,15 s. Un acierto en carrera devuelve 20 de daño y con la savia expuesta devuelve 40. |
| [La horquilla](horquilla/direccion.md) | Dos brotes salen con 0,35 s de diferencia. Uno planea y el otro rebota en sentido contrario. Cada uno devuelve 20 de daño. Podés perseguir el segundo o volver a disparar al cuerpo. |

El escenario conserva la cámara, el arco, los materiales y el tronco del claro. Para el ensayo se fijaron 180 de vida, 10 de daño directo, una suelta cada 0,55 s y flechas ilimitadas. Las oleadas vuelven cada 5,7 s. Si un brote escapa, esa oportunidad termina. Este estudio sigue aislado del guardado. En la campaña, el blanco 15 también usa las tres horquillas alternadas. En la campaña 0.23, cada acierto suma al impacto un segundo de daño sostenido del equipo, hasta un 4 % de la vida máxima. El estudio mantiene sus valores de referencia.

Las dos piezas son geometría voxel articulada creada para este estudio con los bloques y la paleta locales. Las formas, colores y movimientos se pueden editar en el [brote de La vaina](vaina/brote.gd) y el [brote de La horquilla](../../scripts/fork_sprout.gd). El [encuentro del estudio](encuentro.gd) comparte el [ritmo de las oleadas](../../scripts/fork_wave.gd) con la campaña.
