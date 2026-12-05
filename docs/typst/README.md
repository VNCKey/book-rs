# Documentación local de Typst 0.15.1

Copiada de https://github.com/typst/typst (etiqueta `v0.15.1`, licencia Apache-2.0: ver `LICENSE` y `NOTICE`).
Son fuentes, no páginas renderizadas: las marcas `@algo` son enlaces internos de la documentación.

| Necesito | Dónde mirar |
|---|---|
| Parámetros de una función | `funciones/<módulo>.md` (model, layout, text, visualize, foundations, introspection, math...) |
| Sintaxis, `set`/`show`, scripting, `context` | `reference/language/` |
| Página, tablas, accesibilidad | `guides/` |
| Aprender desde cero | `tutorial/` |
| PDF, HTML, PNG | `reference/export/` |
| Cambios entre versiones | `changelog/` |

Buscar una función: `grep -n '^## .*heading' docs/typst/funciones/*.md`

No incluye los paquetes (codly, cetz, fletcher, pinit, meander).
Al actualizar Typst: clonar la nueva etiqueta, copiar `docs/content/` y ejecutar `python3 -I scripts/typst-ref.py <repo> docs/typst/funciones` (la carpeta destino no debe existir).
