# Rust · Software seguro 🦀

*Diviértete reescribiendo el universo.*

Un libro **abierto** sobre Rust, en español, para **todos los niveles**: desde cero absoluto hasta quien ya programa. Pensado con especial cuidado para lectores con TDAH. Escrito en [Typst](https://typst.app/) por **VNCKey**.

> **Estado:** en desarrollo. El diseño y las páginas iniciales están avanzados; los capítulos se están escribiendo.

- [Visión y misión](./docs/VISION.md)
- [Tabla de contenido planeada](./docs/TABLA_DE_CONTENIDO.md)

## Requisitos

Probado en **Linux**. En **macOS** debería funcionar igual, pero aún no se ha probado: si lo usas, cuéntanos. Windows todavía no está soportado.

| Herramienta | Para qué | Linux | macOS |
|---|---|---|---|
| **Typst** 0.15.1 | Compilar el libro | `cargo install --locked typst-cli` | `brew install typst` |
| **just** | Atajos de comandos | `cargo install just` o el gestor de tu distro | `brew install just` |
| **Python 3** (opcional) | Visor web (`just`) | Suele venir instalado | Viene instalado |
| **Rust** (opcional) | Probar los ejemplos | [rustup.rs](https://rustup.rs/) | [rustup.rs](https://rustup.rs/) |

Si instalaste Typst o just con `cargo`, los comandos encuentran `~/.cargo/bin` aunque no esté en tu `PATH`.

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
| `just view` | Abre el PDF en el visor de tu sistema y lo recompila al guardar (recomendado para escribir) |
| `just view <programa>` | Igual, con el visor que elijas: `just view zathura`, `just view sioyek`, `just view okular`… |
| `just zathura` | Atajo de `just view zathura` |
| `just` | Visor web en http://localhost:8080/viewer.html, con recarga. Se ve también desde otros equipos de tu red. Otro puerto: `PORT=8081 just` |
| `just build` | Solo compila `output/libro.pdf` |
| `just clean` | Borra los PDF generados |

### Visores de PDF recomendados

Para escribir conviene un visor que recargue el PDF solo al cambiar, sin perder la página:

| Sistema | Recomendado | Otras opciones |
|---|---|---|
| **Linux** | [Zathura](https://pwmt.org/projects/zathura/) (mínimo, teclas de vim) | [Sioyek](https://sioyek.info/) (para libros técnicos), Papers, Okular, Evince |
| **macOS** | [Skim](https://skim-app.sourceforge.io/) (activa en sus preferencias la opción de buscar cambios en el archivo) | Vista Previa no siempre recarga sola |
| **Windows** | [SumatraPDF](https://www.sumatrapdfreader.org/) | — (los comandos de `just` aún no funcionan en Windows) |

Para escribir también ayuda la extensión [Tinymist](https://github.com/Myriad-Dreamin/tinymist) (VS Code, Neovim, Helix…): muestra la vista previa mientras escribes y salta del PDF al código con un clic.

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
