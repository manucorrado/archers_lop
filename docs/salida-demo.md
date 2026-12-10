# Salida de la demo en Windows

10 de diciembre de 2026 · Ensayo 0.18.0 · Primera publicación prevista en itch.io

**Lo primero que falta del autor es el texto de Brizno.** En paralelo se puede probar el ritmo, preparar la ficha y revisar la versión de Windows. Se ensaya un corte en el árbol 20. Los [dos motivos de demora acordados](decisiones-pendientes.md#corte-de-demo) son que las compras no cambien lo que hace el jugador o que se pierda el recorrido hasta la despedida.

## Orden de trabajo

| Prioridad | Lo que necesita al autor | Lo que puede avanzar desarrollo | Para darlo por cerrado |
|---|---|---|---|
| 1 · Final de la demo | Escribir en español la primera frase irreverente de Brizno y elegir los pocos relatos que quedan en la demo. | Revisar el recorrido actual, traducir, integrar los textos y probar el orden, la lectura y la reanudación en ambos idiomas. | Una persona puede escuchar el remate después del primer árbol de la nueva vuelta, incluso si cerró el juego. |
| 2 · Ritmo y corte | Jugar la versión corregida, valorar cuánto se espera y confirmar el último árbol. | Comparar rutas y registros, localizar esperas y ajustar el tramo que falle. Mantener el 20 como propuesta inicial. | Las dos estrategias muestran su ventaja y ambas llegan al reinicio. |
| 3 · Ficha y contacto, en paralelo | Confirmar nombre público, dirección de la página, contacto, canal de devoluciones y descarga gratuita. Verificar el acceso a itch.io. | Preparar portada, seleccionar capturas, cerrar la [ficha ES/EN](ficha-demo.md), revisar créditos y preparar el paquete privado. | Ficha en borrador, identidad correcta y medio para recibir errores. |
| 4 · Candidata privada | Autorizar la carga restringida y facilitar al menos una persona nueva para jugar. | Verificar Windows, descarga, actualización, guardado y rendimiento. Preparar la prueba sin pistas, recoger resultados y corregir bloqueos. | Alguien descarga, juega y puede explicar qué cambió al comprar y qué recuerda de Brizno. |
| 5 · Salida | Aprobar la ficha, el ZIP exacto y la fecha. Autorizar el paso a público. | Congelar la revisión probada, conservar la anterior, comprobar la descarga pública y ordenar los primeros informes. | La versión aprobada se puede descargar, abrir, guardar y continuar desde una sesión externa. |

## Qué hace falta del autor

- [ ] **Texto.** Brizno todavía es afable al ofrecer el reinicio. Su primera irreverencia llega después de romper el primer árbol del retorno. Alcanza con entregar el texto en español, separado por páginas si importa el ritmo. Indicar también qué relatos actuales conservar, cambiar o retirar. Desarrollo prepara el inglés. Hoy existe la lógica de la despedida y en pruebas se usa una frase de ensayo. Falta el contenido definitivo en [los diálogos](../assets/charlas_de_brizno.tres).
- [ ] **Criterio de juego.** Comparar dos partidas nuevas en 0.18, preferentemente con cartas distintas. Una prioriza daño y después suministro básico. La otra empieza por el taller, que produce flechas para recoger. Anotar cuándo se pudo pagar cada compra importante, cuándo se hizo, dónde se notó y cuándo hubo espera por savia o munición. Si falta tiempo, priorizar el paso 10–12 y el cierre. La escasez hacia el 5 y la resistencia del 11 ya fueron aceptadas.
- [ ] **Corte.** Mantener el 20 si las dos rutas se disfrutan hasta ahí. Acortar si ya mostraron su mejor momento y sobra repetición. Si cambia, desarrollo adapta el primer cobro, los textos, la ficha y las pruebas.
- [ ] **Identidad y cuenta.** La cuenta de creador de itch.io figura creada en el [registro del proyecto](plan-de-produccion.md#cuenta-y-ficha-de-itchio). No se consultó el panel privado en esta revisión. Verificar acceso, correo, recuperación, segundo factor y si ya hay borrador. Mantener las claves en privado. Confirmar firma del autor, dirección deseada, contacto y quién responde. Basta el correo actual si se quiere usarlo. Un alias de soporte es opcional.
- [ ] **Prueba y publicación.** Elegir a quién invitar, autorizar la distribución privada y finalmente aprobar apertura al público.

## Qué puede avanzar desarrollo

### Juego y comprobaciones

- [ ] Revisar el inicio sin explicaciones. Comprobar si se descubre la primera compra y cómo recuperar flechas golpeando el tronco con la rama al quedarse sin munición.
- [ ] Probar durante un árbol entero el disparo triple, que gasta hasta tres flechas por suelta, a cadencia alta. Comprobar si recoger atados permite sostenerlo. Medir el tiempo sin flechas y la utilidad de Buena racha, que potencia los siguientes tiros al acertar seguido.
- [ ] Comparar el ingreso por golpe en 10–12, el gasto en las ramas exteriores del Atlas de Pipo y el saldo al 20. El Atlas reúne mejoras de una sola vuelta. La ruta simulada de daño y suministro tarda **1 h 59 min 41 s**. Falta contrastar tiempos humanos y compras durante el combate. [Mediciones reproducibles](../practice/results/lectura.md).
- [ ] Revisar las dos roturas del 5 al caminar y apuntar, las cavidades del 10 y los brotes del 15 que transmiten daño al tronco. Validar claridad del último golpe y lectura de la Vidriera con efectos reducidos. Evaluar el salto con giro de Brizno al primer premio si hace falta llamar la atención sobre el retiro.
- [ ] Revisar textos provisionales, navegación, controles reasignados, audio rápido y volúmenes, escala y recortes ES/EN en ventana y pantalla completa. Medir estabilidad y objetivo de 60 FPS a 1080p en una escena cargada con Lluvia de flechas, que añade impactos desde arriba. Documentar equipo y mínimos observados. Probar sin red y revisar el aviso de cierre del exportador.
- [ ] En cuanto llegue el texto, integrarlo y repetir guardado antes de cobrar, tras gastar, al llevar medallas de un hito anterior, con una carta pendiente y a mitad de despedida. Verificar que se acredita una vez, se percibe la mejora y sobreviven saldo, récords y página de lectura.

### Material y configuración de itch.io

- [x] Preparar [borrador ES/EN e informe de errores](ficha-demo.md) y [cuatro capturas de ensayo a 1920 × 1080](../build/itch/capturas-0.18/). Se prepararon estados de juego para las tomas. Son capturas del motor sin retoque. Compararlas con la candidata antes de subirlas.
- [ ] Preparar portada de 630 × 500, confirmar 3–5 capturas definitivas y adaptar duración, alcance, requisitos, controles, instrucciones, versión, problemas conocidos y contacto. Reservar la despedida para el juego.
- [ ] Revisar autoría y permisos de imágenes, tipografías, sonidos y textos. Incluir créditos del equipo, [grabaciones](../assets/audio/freesound/CREDITOS.md), [motor y bibliotecas](https://docs.godotengine.org/en/stable/about/complying_with_licenses.html). Completar con el autor la declaración de IA según el uso efectivo en código y recursos publicados. [Pautas de itch.io](https://itch.io/docs/creators/quality-guidelines).
- [ ] Con acceso y autorización, buscar primero el borrador en el [panel](https://itch.io/dashboard). Si falta, crear *El arquero del claro*. Probar la dirección `el-arquero-del-claro`, elegir **Games**, **Downloadable**, **Draft**, Windows x64, idiomas, estado de desarrollo, género y etiquetas. Se propone [No payments](https://itch.io/docs/creators/pricing). [Guía de la primera ficha](https://itch.io/docs/creators/getting-started).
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
- [x] [Campaña](../build/windows/ElArqueroDelClaro.exe) y [ZIP de ensayo de distribución](../build/itch/ElArqueroDelClaro-0.18.0-demo-win64.zip) con el perfil normal. Huella del ZIP de este ensayo `A60C029288B726EA9EF0AAFAE8C835D31BB6B99F90770F31CB994205D4570515`. Al regenerarlo, registrar la nueva huella. El [kit interno](../build/itch/ElArqueroDelClaro-0.18.0-prueba-interna-win64.zip) usa perfiles separados por versión, incluye accesos de prueba y una partida preparada. La [sala de pruebas 0.18](../build/versiones/0.18.0/practice/SalaDePruebas.exe) también tiene su propio perfil. [Exportador](../tests/export-windows.ps1).

## Después de la demo

Los árboles 21–50, nuevas ramas permanentes, más puestos y ampliar la sala quedan en el [backlog](proximas-tareas.md). Las medallas de retorno en 5, 10 y 15 siguen **exclusivamente como ajuste provisional**. Sustituir ese reparto y ampliar el [prestigio](prestigio.md) para que sea necesario para el 100 % en unas cuatro horas. La duración completa todavía no se puede validar.

Para la salida gratuita prevista en itch.io no se identificó otra cuenta obligatoria. Steamworks, alta fiscal y bancaria, tarifa de aplicación, página de Steam, tráiler, deseos, depósitos y revisión de Valve pertenecen a la futura salida en Steam. Cobros, dominio, servidor, Discord, redes, analítica remota y firma de código pueden esperar. Si Windows impide abrir la descarga, resolverlo antes de publicar.
