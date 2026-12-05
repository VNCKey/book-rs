# Rust · Software seguro 🦀

*Diviértete reescribiendo el universo.*

Un libro **abierto** sobre Rust, en español, para **todos los niveles**: desde cero absoluto hasta quien ya programa. Pensado con especial cuidado para lectores con TDAH. Escrito en [Typst](https://typst.app/) por **VNCKey**.

> **Estado:** en desarrollo. El diseño y las páginas iniciales están avanzados; los capítulos se están escribiendo.

- [Visión y misión](./docs/VISION.md)
- [Tabla de contenido planeada](./docs/TABLA_DE_CONTENIDO.md)

## Requisitos

- **Rust + Cargo**: [rustup.rs](https://rustup.rs/)
- **Typst** (probado con 0.15.1): `cargo install --locked typst-cli`
- **Just**: `cargo install just`
- **Zathura** (opcional): para `just zathura`
- **entr** y **Python 3** (opcional): para el visor web de `just`

Los comandos de `just` esperan Typst en `~/.cargo/bin/typst`.

## Inicio rápido

```bash
git clone https://github.com/VNCKey/book-rs.git
cd book-rs
just build
```

El libro queda en `output/libro.pdf`.

## Comandos

| Comando | Qué hace |
|---------|----------|
| `just zathura` | Abre el PDF y recompila al guardar (recomendado para escribir) |
| `just` | Visor web en http://localhost:8080/viewer.html con recarga. Queda visible en tu red local |
| `just build` | Solo compila `output/libro.pdf` |
| `just clean` | Borra los PDF generados |

## Estructura

```
book-rs/
├── main.typ             # Entrada: define el orden del libro
├── refs.bib             # Bibliografía
├── src/
│   ├── config/          # Datos, colores y estilo
│   ├── componentes/     # Cajas y tarjetas reutilizables
│   ├── portada/         # Portada y sus dibujos
│   ├── preliminares/    # Portada interior, créditos, dedicatoria, prefacio
│   ├── capitulos/       # Un directorio por capítulo (se incluyen en mod.typ)
│   ├── final/           # Sobre la portada y sobre el autor
│   └── assets/          # Imágenes
├── fonts/               # Fuentes del libro
├── docs/                # Visión, plan y documentación local de Typst
└── archivo/             # Material antiguo, no se publica
```

## Cómo escribir

Además del texto normal, el libro usa estas cajas (definidas en `src/componentes/cajas.typ`):

| Caja | Para qué |
|------|----------|
| `#en-simple[...]` | Una analogía para quien empieza |
| `#a-fondo[...]` | Detalle técnico que se puede saltar |
| `#error-comun[...]` | Un tropiezo típico y lo que dice el compilador |
| `#pruebalo[...]` | Un mini reto de código |
| `#ya-sabes[...]` | Resumen al final de una sección |

Ideas cortas, una por párrafo. Cada término nuevo se explica la primera vez.

## Colaborar y traducir

Las correcciones y traducciones son bienvenidas mediante *issues* y *pull requests*.

## Licencia

Texto y figuras: [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.es). Ejemplos de código: MIT. Las fuentes, la documentación de Typst y los logotipos de terceros conservan sus propias condiciones.
