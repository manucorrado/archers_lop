# Guardado del primer prestigio y la despedida de Brizno

El 30 de noviembre probamos el primer prestigio, el reinicio que permite gastar medallas en una mejora permanente, en una campaña aislada de Windows con Godot 4.7.2. Se preparó el árbol 20 con un punto de vida y se dio el último golpe jugando. Cada uno de los seis procesos entró por **Continuar** y salió mediante el cierre de ventana del juego.

| Momento del cierre | Resultado al volver a entrar |
| --- | --- |
| Antes de confirmar la compra con Brizno | El árbol 20 seguía roto. Había 3 medallas pendientes, saldo 0 y ninguna compra. Se pudo volver a elegir. |
| Justo después de comprar **Daño del arco +50 %**, que aumenta el daño de cada flecha | La nueva vuelta empezó en el árbol 1 con saldo 1, cero pendientes y la mejora equipada. El primer impacto al cuerpo bajó la vida de 160 a 145. |
| Después de romper el primer árbol de la nueva vuelta, antes de hablar | **Continuar** recuperó el árbol 2. Hablar con Brizno con el catálogo todavía incompleto conservó la oportunidad. Cuando hubo una despedida legible, la ofreció como siguiente charla. |
| Con la despedida abierta en la segunda página | Volvió a abrirse esa misma página. Seguía sin contar como escuchada hasta terminarla. |
| Después de terminar la despedida | El historial conservó una lectura. Al interactuar de nuevo, Brizno ofreció otra charla y el saldo siguió en 1. |

También repetimos el recorrido con el ejecutable y el guardado del árbol 20 incluidos en el ZIP interno 0.14.0. Ese paquete conservó el cobro y la mejora. Al llegar a Brizno en el árbol 2 ofreció su presentación habitual, «Soy Brizno. Traigo cartas de la otra punta del monte».

La prueba de la despedida usa dos páginas bilingües de ensayo en memoria mientras el autor prepara la frase definitiva. Al incorporar al catálogo la entrada `prestige_farewell` con sus páginas en español e inglés, el mismo recorrido usa el texto del juego. [Catálogo de Brizno](../../../assets/charlas_de_brizno.tres)

Para repetir los seis cierres desde la raíz del repositorio, ejecutá el siguiente comando con Godot en el PATH. El proceso crea un perfil temporal propio y lo retira al terminar.

```powershell
.\tests\run-tests.ps1 -PrestigeCheckpointsOnly
```
