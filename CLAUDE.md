# Libro de Rust en Typst: "Rust, software seguro"

Libro abierto en español, para todos los niveles, desde cero absoluto hasta expertos, con cuidado especial para lectores con TDAH.
Autor: VNCKey. Escribe de forma informal y con erratas: interpreta la intención, responde en español, corto y sencillo.

## Comandos
- `just zathura` (escribir), `just build`, `just` (visor web). Typst 0.15.1.

## Estructura
- `main.typ`: portada, hoja en blanco, preliminares, índice, prefacio, capítulos, bibliografía, sobre la portada, sobre el autor.
- `src/config/`: `libro.typ` (datos y marca), `tema.typ` (colores y fuentes), `global.typ` (estilo; reexporta los otros dos y las cajas). `src/portada/`: `portada.typ` y `arte.typ` (dibujos, los reutiliza `sobre_portada.typ`).
- `src/figuras/`: figuras por capítulo (`capitulo_01.typ`, usa `fletcher`).
- `src/componentes/`: piezas reutilizables (`cajas.typ`, que `global.typ` reexporta; `tarjetas.typ`: `cifra`, `tarjetas`, `tarjeta`).
- `src/preliminares/`: `frond_matter.typ`, `prefacio.typ`. `src/final/`: `sobre_portada.typ`, `sobre_autor.typ`.
- `src/capitulos/mod.typ` incluye los capítulos. `01-hardware/` se publica; `02-hola-mundo/` todavía no.
- `archivo/`: material antiguo y pruebas, no se publica; tiene contenido único, no borrar. Sus rutas de import ya no valen.
- Plan del libro: `docs/TABLA_DE_CONTENIDO.md`. Visión: `docs/VISION.md`.

## Skills y agente
`typst` (documentación en `docs/typst/`), `estilo-libro`, `diseno-libro`, agente `revisor-libro`.

## Pendiente
- "Sobre el autor" con texto de relleno. Prólogo quitado por ahora; quizá se añada después (lo escribe otra persona).
- Prefacio, "Cómo leer", "Sobre la portada" y "Sobre el autor" no salen en el índice.
- Prefacio ya corregido; conservar la voz del autor.
- "Sobre la portada" describe las figuras de la portada: actualizar si cambian.
- Licencia CC BY-SA 4.0 (texto) y MIT (código): escrita en créditos, sin confirmar; faltan archivos LICENSE.
