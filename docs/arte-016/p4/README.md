# P4 · Herbario de luz

[Abrir el prototipo](index.html) en un navegador. El prestigio permite volver al árbol 1 y llevar mejoras a la siguiente vuelta. Esta maqueta simula la confirmación y deja la partida intacta.

## Dirección

Parte de [B, Anillos de memoria](../../prestigio-ui/b.html). Brizno ocupa el centro de un corte de madera hecho con capas de papel blanco. La luz cálida atraviesa los anillos y recorre tres ramas. La elegida se distingue por el trazo dorado, el sello verde y una marca de selección. El saldo despliega las cuentas y la revisión explica qué se reinicia.

La composición horizontal deja espacio para leer los efectos junto a cada sello. En vertical la ilustración queda encima de los botones y se pierde la conexión directa entre rama y sello. Conviene comparar esa lectura en la pantalla de destino.

## Qué probar

1. Al cerrar el árbol 20 se cobran tres medallas. Cada rama cuesta dos. Daño aumenta un 50 % el daño del arco, Cadencia permite disparar un 50 % más seguido y Savia duplica lo recibido por daño y rotura.
2. Elegí y quitá una rama con clic, Intro o Espacio. Abrí el saldo y revisá el reinicio. Escape permite volver antes de confirmar.
3. En la segunda vuelta, al cerrar el árbol 5, hay una medalla guardada, dos invertidas y una por cobrar. Podés combinar dos ramas o reasignar las cuatro medallas. Si saltás directamente a esta prueba, Daño aparece elegido por defecto.

## Fuente y comprobación

HTML, CSS y SVG editables en un solo archivo, sin dependencias externas. Los contornos, hojas, sellos y la figura de Brizno se dibujan en el propio documento. Los efectos de sombra de cada capa requerirían medir el coste de renderizado al trasladarlos al juego.

Probado en Chrome a 1280 × 720, 960 × 600, 800 × 450, 390 × 844 y 320 × 568. Se verificaron selección, bloqueo por saldo, teclado, cancelación, confirmación simulada, segunda vuelta y reasignación. La captura inicial está en `build/qa/p4-016.png`.
