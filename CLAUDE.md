# Libro de Rust en Typst: "Rust, software seguro"

Libro abierto en español, para todos los niveles, desde cero absoluto hasta expertos, con cuidado especial para lectores con TDAH.
Autor: VNCKey. Escribe de forma informal y con erratas: interpreta la intención, responde en español, corto y sencillo.

## Comandos
- `just zathura` (escribir), `just build`, `just` (visor web). Typst 0.15.1.

## Estructura
- `main.typ`: portada, hoja en blanco, preliminares, índice, prefacio, capítulos, bibliografía, sobre la portada, sobre el autor.
- `src/utils/portada.typ`: portada; sus dibujos están en `arte.typ` (los reutiliza `sobre_portada.typ`). `src/contents/frond_matter.typ`: portada interior, créditos, dedicatoria, epígrafe.
- `src/contents/prefacio.typ`, `sobre_autor.typ`; capítulos en `src/contents/MODULE_I/`.
- No se publican: `src/chapters/`, `src/borradores/`, `MODULE_I/capitulo_2/`, `book-old-migrate/` (tiene material único; no borrar).
- Plan del libro: `docs/TABLA_DE_CONTENIDO.md`. Visión: `docs/VISION.md`.

## Skills y agente
`typst` (documentación en `docs/typst/`), `estilo-libro`, `diseno-libro`, agente `revisor-libro`.

## Pendiente
- "Sobre el autor" con texto de relleno. Prólogo quitado por ahora; quizá se añada después (lo escribe otra persona).
- Prefacio, "Cómo leer", "Sobre la portada" y "Sobre el autor" no salen en el índice.
- Prefacio ya corregido; conservar la voz del autor.
- "Sobre la portada" describe las figuras de la portada: actualizar si cambian.
- Licencia CC BY-SA 4.0 (texto) y MIT (código): escrita en créditos, sin confirmar; faltan archivos LICENSE.
