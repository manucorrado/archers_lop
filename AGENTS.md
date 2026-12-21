# Planes

- Escribir siempre los planes en Markdown o en un formato de texto similar. Guardar los planes del repositorio en archivos Markdown (`.md`). Nunca crear ni entregar planes en formato web, ni siquiera como versión adicional en HTML.

# Flujo de integración

Todos los cambios destinados a `main` deben pasar primero por `staging`.

1. Crear la rama `staging` si todavía no existe.
2. Integrar los cambios en `staging`, ejecutar las comprobaciones correspondientes y publicar `staging` en el remoto.
3. Integrar en `main` la versión ya publicada de `staging` y publicar `main`.
4. Comprobar en el remoto que `main` contiene la versión de `staging` que se acaba de integrar.

Este orden también se aplica a cambios de documentación y a la primera publicación del repositorio. Si `main` todavía no existe, inicializarla desde la versión ya publicada de `staging`.

# Vocabulario del juego

En conversaciones, revisiones y documentación, acompañar la primera mención de cada mejora, mecánica o fenómeno con una descripción breve de qué hace al jugar. Por ejemplo, «Lluvia de bellotas, cuatro impactos de daño que caen sobre el árbol». Para revisar el inventario y sus nombres alternativos, consultar la [lista de mejoras y prestigios](docs/lista-de-mejoras.md).
