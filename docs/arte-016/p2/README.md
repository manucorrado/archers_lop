# P2 · Vidriera del alba

[Abrir el prototipo editable](index.html). La pantalla simula cómo repartir medallas de prestigio entre mejoras que se conservan al reiniciar. No lee ni escribe partidas.

## Encargo y decisiones

Partir de [Anillos de memoria](../../prestigio-ui/b.html). Conservar a Brizno, los anillos de crecimiento y las tres ramas. Reducir las explicaciones, acercar el dibujo al blanco y darle una luz etérea. La dirección específica de esta variante es una vidriera de amanecer, con nervaduras de árbol y mosaicos nacarados.

Brizno ocupa el centro inferior del rosetón. Las ramas suben hacia tres medallones de cristal. Una línea dorada recorre cada rama elegida. La marca de selección, la moneda y el saldo permiten leer qué se conserva sin abrir una ficha. En móvil la copa da paso a una lista de medallones más fáciles de pulsar. Para ampliar el catálogo habrá que reservar más espacio entre las ramas.

## Probar

Al romper el árbol 20 hay tres medallas pendientes. Cada rama cuesta dos. Elegí más daño por flecha, más sueltas por segundo o el doble de savia por daño y rotura. Volvé a pulsar para quitar la elección. La revisión muestra lo que se conserva y lo que se reinicia. Podés volver con Escape. El ensayo de segunda vuelta permite combinar dos mejoras y reasignarlas.

## Fuente y comprobación

HTML, CSS, SVG y JavaScript en un archivo. El retrato y los pictogramas adaptan el dibujo de B. El cristal, las hojas, el tronco y los anillos son vectores locales. La teselación se genera de forma determinista. No hay materiales externos.

En Chrome comprobé selección con teclado y ratón, saldo, cancelación, confirmación simulada y reasignación en 1280 × 720, 960 × 600, 800 × 450 y 390 × 844. La propuesta queda para comparar en el navegador. Integrarla en Godot requiere adaptar dibujo y controles.
