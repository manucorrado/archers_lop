# Archers Lop · Salida de la demo en Windows

24 de diciembre de 2026 · Ensayo interno 0.23.0 · [Campaña](../build/versiones/0.23.0/windows/ArchersLop.exe) · [Primer reinicio con un perfil aparte](../build/itch/0.23.0/Probar-prestigio.cmd)

**El árbol 20 cierra la demo.** Desde el resumen del 10, Brizno ofrece el prestigio, que permite volver al principio con una mejora permanente antes de la barrera del 11. La despedida todavía necesita el texto del autor. El título definitivo es **Archers Lop** en ambos idiomas. El autor confirmó la firma pública **Kenzah** el 11 de diciembre. Queda por elegir la dirección de la ficha. [Perfil de itch.io](https://kenzah.itch.io)

**Pendiente de autoría.** El ZIP es para ensayo interno. El control de publicación con `-GuionDefinitivo` detecta la ausencia de la despedida en el catálogo de campaña. Los ensayos de continuidad permiten verificar el recorrido mientras se escribe. [Resultados y accesos del ensayo](ritmo-demo.md)

## P0 · Antes de cerrar el juego de la demo

| Orden | Autor | Desarrollo |
|---|---|---|
| 1 · Brizno | Completar en español la [despedida y revisión de los siete relatos](textos-de-brizno.md). Marcar cuáles quedan, cuáles salen y cuáles cambian. | Adaptar el inglés, integrar las páginas y probar que se retoman en orden. La primera irreverencia se habilita al romper el primer árbol del regreso. Todavía se usa texto de ensayo únicamente en pruebas. |
| 2 · Ritmo | Probar [Daño](../tests/windows/Jugar-dano.cmd) priorizando el arco y [Producción](../tests/windows/Jugar-produccion.cmd) priorizando la fabricación de flechas. Valorar esperas, cambios al comprar, blancos opcionales y fatiga sonora. | Comparar los registros locales con las [rutas simuladas](../practice/results/ajustes-021.md). Los perfiles se guardan por separado y permiten continuar. |
| 3 · Lectura | Elegir a alguien que pueda jugar sin indicaciones en otro equipo. | Usar la [hoja de observación](distribucion/p1/observacion.md). Ver si encuentra la primera compra, descubre cómo recuperar flechas, vuelve a comprar durante el árbol 11 y entiende dónde apuntar. |

Se demora la publicación si las compras no cambian cómo se juega o si se pierde el recorrido hasta la despedida. Ver los [criterios acordados](decisiones-pendientes.md#corte-de-demo).

### Qué se comprobó en 0.23

- **El disparo triple** lanza tres proyectiles por una sola flecha. La ruta de prueba lo sostuvo cuatro veces por segundo en el árbol 9. El primer nivel de Atados abundantes, que sube de tres a seis las flechas de cada envío del taller, quitó casi toda la caminata del 20 en la simulación con reinicio. [Mediciones](ritmo-demo.md)
- **Las cartas**, ventajas que duran hasta reiniciar, ofrecen apoyo en el 5 y el 10 y daño al terminar el 15. Cosecha abundante deja 64 flechas junto a cada árbol que se derriba después de elegirla. Acertar un brote móvil en el 15 suma un segundo de daño del equipo al tronco, con tope del 4 % de la vida máxima. Las vueltas antiguas respetan las reglas anteriores hasta reiniciar. Se conservan los precios de 0.21.
- Las tres exportaciones de Windows arrancaron sin errores ni avisos. Se comprobó el guardado al actualizar desde 0.22, la interfaz en ambos idiomas, los controles, el audio y el rendimiento. La prueba a 1080p dio 143,90 FPS de media y 142 de mínimo por segundo en este equipo. [Informe y huellas](pruebas/p1-demo/0.23.0.md)
- [ZIP de campaña 0.23](../build/itch/ArchersLop-0.23.0-demo-win64.zip) · SHA-256 `654D1529BDEC8E8E21FDA2155D9A81E0C64A29C82FBAB829D7A51AA7D1E68CC8`
- [Kit interno 0.23](../build/itch/ArchersLop-0.23.0-prueba-interna-win64.zip) · SHA-256 `3C53A6A9A3D8D324A8C00045125A22A5B4742C5A995A026869E7F5EF9C00571E`

### Historial · Qué se comprobó en 0.21

- **27 comprobaciones de juego y guardado**. Campaña, sala y estudio arrancaron con los mismos scripts compartidos. Exportación sin errores ni avisos. Los dos ZIP se probaron tras extraerlos. Los ocho accesos del kit reinician su escenario por defecto. La [carpeta Continuar](../build/itch/0.21.0/Continuar/) retoma cada intento con sus ajustes y récords.
- **[Revisión de pantallas](lectura-demo.md)**. Se verificaron el último impacto del árbol 10, el salto en el claro, el acceso a la Vidriera del alba para elegir mejoras permanentes y la confirmación breve en ambos idiomas. [Comparación visual local del ensayo](../build/itch/revision-0.21.0.html).
- **[Daño y savia](curvas-de-costes-incrementales.md)**. Al cambiar de árbol, el daño de la misma flecha ya no se multiplica. Se ajustó la vida conservando el ingreso por árbol. Una partida 0.20 del árbol 11 conservó 509 de savia al abrirla dos veces en 0.21. El proyectil en vuelo se convirtió una vez y el árbol pagó 1.948.338 en total.
- **[Duración del ensayo](ritmo-demo.md)**. Retirarse al terminar el 10 y comprar ambos niveles del taller deja la ruta simulada en 48 min 56 s. En la partida real se registraron 1 h 06 min 19 s con el juego en foco entre las cuatro vueltas. Queda comparar caminatas, reservas y esperas.

[ZIP de campaña 0.21](../build/itch/ArchersLop-0.21.0-demo-win64.zip) · SHA-256 `8491411779849E26890E30DC9D473987FB3562F724BC495520127EFA46B36A2D`

[Kit interno 0.21](../build/itch/ArchersLop-0.21.0-prueba-interna-win64.zip) · SHA-256 `400922EE64916BCA218EF2C5BA2EA77E856E113AC0CC225B01EFD4FAE481F8B0`

### Historial · Qué se comprobó en 0.20

- El primer cobro se habilita tras el 10, se puede posponer y cobrar desde Brizno ante el 11. El recorrido de seis procesos independientes cubre el cobro, la compra, el regreso y la continuidad de una despedida de prueba. Los relatos definitivos siguen pendientes.
- Atados abundantes, que duplica la producción y el envío de flechas, cuesta 2.000.000 de savia desde el 11. Se verificaron requisitos, cobro, guardado, reembolso, entregas en vuelo y conservación de munición. La ruta de ensayo compra en el 13 y conserva la ventaja de priorizar daño. [Comparación completa](ritmo-demo.md).
- Pasaron **27 comprobaciones de juego y guardado**. Campaña, sala y estudio arrancaron con idénticos scripts compartidos. El exportador final cerró sin errores ni avisos. Una partida del paquete 0.19 continuó dos veces en 0.20 en el árbol 11, con 509 de savia y la misma vida restante.
- Se revisaron la invitación y la compra en español e inglés a 1280 × 720. El ZIP público incluye solo campaña, instrucciones y créditos. El kit interno incorpora accesos separados al primer retiro y al árbol 20 con y sin la compra pagada. Su progreso queda aislado del perfil habitual.

Los siete accesos `Probar-*.cmd` vuelven a las condiciones iniciales de su prueba. Para recuperar el último intento, usá el acceso de la [carpeta Continuar](../build/itch/0.20.0/Continuar/) o agregá `continuar` al comando. Se verificaron ambos modos con perfiles independientes, incluidos guardados en la segunda ranura y la conservación de ajustes y récords.

[ZIP de campaña 0.20](../build/itch/ArchersLop-0.20.0-demo-win64.zip), SHA-256 `FA6246C117028C7999A59C6CB82F9AA0A0614F9E30C1869A5AEB80E4185F12AF`. [Kit interno 0.20](../build/itch/ArchersLop-0.20.0-prueba-interna-win64.zip), SHA-256 `ECD634F4A380A8DA1D5353C9DFFAC6995AFD3672F6B9DCC858A4E0E224991F37`. La duración de unos 59 minutos con retiro y compra es una medición del piloto. Coste y efecto siguen sujetos a prueba humana y ajuste de duración.

### Historial · Qué se comprobó en 0.19

- El primer cobro muestra a Brizno saltando y girando en el resumen. Se ve aunque el jugador esté mirando en otra dirección. Con balanceo y vibración en cero queda quieto. Volver de la Vidriera del alba, donde se eligen las mejoras permanentes, o cargar la partida conserva el retrato sin repetir el salto. Se revisó el cierre en ambos idiomas y la Vidriera con los efectos al mínimo.
- El recorrido de guardado cubre el cobro, la compra y el regreso, incluida una interrupción a mitad de una despedida de prueba. Repetir con el guion definitivo y con una carta pendiente o medallas de un hito anterior.
- Se corrigieron pistas de Pipo, que abre las compras de la vuelta, y de la rama, que permite recuperar flechas al golpear la madera de cerca. Falta observar a alguien nuevo.
- El disparo triple, que consume hasta tres flechas por suelta, se sostuvo durante todo el árbol 9 en una prueba con reserva previa. La ruta corta de compras tarda cerca de dos horas en la simulación. Otra que reinvierte en más niveles baja de una hora y cuarto. Se mantuvieron precios, daño e ingresos para comparar con la partida del autor.
- La campaña normal conserva la carpeta histórica de guardado. Cerrar la versión anterior antes de abrir otra con el mismo perfil. El [kit interno](../build/itch/ArchersLop-0.19.0-prueba-interna-win64.zip) usa perfiles de prueba por versión. Para terminar una comparación iniciada con 0.18, seguir con su acceso original.

### Historial · Verificación de Windows 0.19

Pasaron las 26 comprobaciones de juego y guardado. La campaña, la sala y el estudio arrancaron con los mismos scripts compartidos. Una partida de 0.18 continuó dos veces en 0.19 en el árbol 11, con 509 de savia y la misma vida restante. Los dos ZIP se extrajeron y arrancaron con perfiles de prueba. Godot avisó de tres objetos pendientes al salir durante el empaquetado. El aviso no apareció al abrir los ZIP.

El [ZIP de ensayo de campaña](../build/itch/ArchersLop-0.19.0-demo-win64.zip) tiene la huella SHA-256 `31AB921B9DB4CDDF04B70296A967EB9CE399875B0E5E639A7C0AF0963EC5F5CB`. Todavía falta el guion para preparar la candidata privada.

## P1 · Prueba privada y distribución

**Del autor.** Elegir dirección, contacto, recepción de comentarios y modalidad de descarga. Verificar recuperación y seguridad de la cuenta en privado. Elegir a quién invitar, autorizar la carga restringida y aprobar la ficha, el ZIP y la fecha antes de abrir la descarga. La cuenta de creador ya está creada.

**Estado del panel.** El 24 de diciembre la cuenta de Kenzah todavía no tenía proyectos. La [ficha bilingüe](ficha-demo.md), la [portada, las cuatro capturas y los créditos](distribucion/p1/README.md) están preparados localmente. La candidata privada espera el guion definitivo y la autorización del titular.

### Comprobaciones de la candidata

- [x] [Ensayo local 0.23.0](pruebas/p1-demo/0.23.0.md) con navegación, controles reasignados, ráfagas, volúmenes, escala y recortes ES/EN en ventana y pantalla completa, rendimiento con Lluvia de flechas, que añade impactos desde arriba, y arranque con red restringida.
- [ ] Repetir con el guion definitivo en la versión que se descargue de itch.io. Probar el arranque en otro equipo sin conexión.

### Material y configuración de itch.io

- [x] Preparar el [borrador ES/EN y las instrucciones para informar errores](ficha-demo.md), la [portada de 630 × 500](distribucion/p1/portada.png) y [cuatro capturas del ensayo 0.23 a 1920 × 1080](distribucion/p1/capturas-0.23.0/). Son capturas del motor sin retoque.
- [ ] Aprobar las imágenes. Al cerrar la candidata actualizar duración observada, versión, problemas conocidos y contacto. Reservar la despedida para el juego.
- [ ] Revisar autoría y permisos de imágenes, tipografías, sonidos y textos. Incluir créditos del equipo, [grabaciones](../assets/audio/freesound/CREDITOS.md), [motor y bibliotecas](https://docs.godotengine.org/en/stable/about/complying_with_licenses.html). Completar con el autor la declaración de IA según el uso efectivo en código y recursos publicados. [Pautas de itch.io](https://itch.io/docs/creators/quality-guidelines).
- [ ] Con acceso y autorización, buscar primero el borrador en el [panel](https://itch.io/dashboard). Si falta, crear *Archers Lop*. Probar la dirección `archers-lop`, elegir **Games**, **Downloadable**, **Draft**, Windows x64, idiomas, estado de desarrollo, género y etiquetas. Se propone [No payments](https://itch.io/docs/creators/pricing). [Guía de la primera ficha](https://itch.io/docs/creators/getting-started).
- [ ] Configurar comentarios, correo o formulario según la elección del autor. Probar recepción y respuesta. Para balance alcanza compartir voluntariamente el registro local. Si se agrega medición remota, definir consentimiento, alcance y retención antes de activarla.

### Ensayo privado y lanzamiento

- [ ] Generar la candidata desde la revisión probada en staging. Registrar versión, commit, huella SHA-256, equipo y resultado. Conservar ZIP anterior y copia del guardado de prueba. Verificar que el paquete de distribución contiene solo campaña, instrucciones y créditos.
- [ ] Subir en **Restricted**, marcar Windows y usar contraseña o clave privada. Desde otra sesión y preferentemente otro equipo, descargar, extraer en carpeta nueva, verificar avisos de Windows y abrir sin editor. Crear una partida, sustituir el ZIP por el definitivo y comprobar que la actualización permite continuar. Evitar mezclar carpetas con un `override.cfg` de pruebas. [Control de acceso](https://itch.io/docs/creators/access-control).
- [ ] Hacer la prueba en frío sin sugerir compras ni adelantar el remate. Preguntar «¿Qué cambiaste después de comprar?» y «¿Qué te quedó de Brizno?». Registrar tropiezos y repetir los tramos corregidos.
- [ ] Comprobar que main contiene la revisión publicada de staging y que el paquete corresponde a esa revisión. Una vez aprobado, cambiar a **Public**, revisar sin iniciar sesión, descargar, comparar huella, abrir, guardar y probar el contacto. Conservar la versión previa para revertir regresiones. Priorizar bloqueos, pérdidas de partida y problemas de ritmo.

## Resuelto en el ensayo 0.18

- [x] **Prestigio**, que permite conservar mejoras al volver al principio. E junto a Brizno abre la Vidriera desde el primer árbol. Otra E abre el relato disponible. El primer cobro requiere romper el 20. Si más adelante se sigue con medallas pendientes, se pueden cobrar en el claro con confirmación.
- [x] **Savia**, la moneda de las compras de la vuelta. Los primeros 10.000 de daño efectivo pagan 509 en todos los árboles del 10 al 20. Los guardados 0.15–0.17 recuperan el faltante de la vuelta actual una sola vez. Se verificó el paso de 7 a 509 usando los paquetes 0.17 y 0.18 con la misma vida restante.
- [x] **Arte**. Vidriera del alba con anillos y ramas lineales. El propio tronco alterna entre apertura en V y corte diagonal. Se conservan la variante y el avance al guardar.
- [x] Pasaron 26 comprobaciones de juego y guardado. Se abrieron las tres builds de Windows y se comprobó la tasa en los scripts empaquetados. Se extrajeron y arrancaron los dos ZIP con perfiles aislados. Godot avisó de tres objetos pendientes al salir durante el empaquetado. El aviso no se reprodujo al abrir los ZIP.
- [x] [Campaña](../build/versiones/0.18.0/windows/ElArqueroDelClaro.exe) y [ZIP de ensayo de distribución](../build/itch/ElArqueroDelClaro-0.18.0-demo-win64.zip) con el perfil normal. Huella del ZIP de este ensayo `A60C029288B726EA9EF0AAFAE8C835D31BB6B99F90770F31CB994205D4570515`. Al regenerarlo, registrar la nueva huella. El [kit interno](../build/itch/ElArqueroDelClaro-0.18.0-prueba-interna-win64.zip) usa perfiles separados por versión, incluye accesos de prueba y una partida preparada. La [sala de pruebas 0.18](../build/versiones/0.18.0/practice/SalaDePruebas.exe) también tiene su propio perfil. [Exportador](../tests/export-windows.ps1).

## Después de la demo

Los árboles 21–50, nuevas ramas permanentes, más puestos y ampliar la sala quedan en el [backlog](proximas-tareas.md). Las medallas de retorno en 5, 10 y 15 siguen **exclusivamente como ajuste provisional**. Sustituir ese reparto y ampliar el [prestigio](prestigio.md) para que sea necesario para el 100 % en unas cuatro horas. La duración completa todavía no se puede validar.

Para la salida gratuita prevista en itch.io no se identificó otra cuenta obligatoria. Steamworks, alta fiscal y bancaria, tarifa de aplicación, página de Steam, tráiler, deseos, depósitos y revisión de Valve pertenecen a la futura salida en Steam. Cobros, dominio, servidor, Discord, redes, analítica remota y firma de código pueden esperar. Si Windows impide abrir la descarga, resolverlo antes de publicar.
