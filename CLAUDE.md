# Libro de Rust en Typst: "Rust, software seguro"

Libro abierto en español, para todos los niveles, desde cero absoluto hasta expertos, con cuidado especial para lectores con TDAH.
Autor: VNCKey. Escribe de forma informal y con erratas: interpreta la intención, responde en español, corto y sencillo.

## Comandos
- `just view [visor]` (escribir; visor del sistema o el indicado, p. ej. `zathura`), `just build`, `just` (visor web; `PORT=8081 just` si 8080 está ocupado). Typst 0.15.1. Soporte: Linux probado, macOS sin probar, Windows aún no.

## Estructura
- `main.typ`: portada, hoja en blanco, preliminares, índice, prefacio, capítulos, glosario, referencia rápida, bibliografía, sobre el autor, contraportada.
- `src/config/`: `libro.typ` (datos y marca), `tema.typ` (colores y fuentes), `global.typ` (estilo; reexporta los otros dos y las cajas). `src/portada/`: `portada.typ`, `arte.typ` (galaxia, esporas de la roya, curva de Hilbert 3D, polvo cósmico, cometas), `nebulosa.typ` y `contraportada.typ` (nebulosa, texto corto y logo).
- `src/figuras/`: figuras por capítulo (`capitulo_01.typ`, `capitulo_03.typ`; usan `fletcher`).
- `src/componentes/`: piezas reutilizables (`cajas.typ`, que `global.typ` reexporta; `tarjetas.typ`: `cifra`, `tarjetas`, `tarjeta`; `arbol.typ`; `pasos.typ`: `paso`, `por-sistema`; `leyenda.typ`; `comparar.typ`; `codigo.typ`: `resaltado` (con `archivo:`) y `oculto` (sustituye por «⋯» las líneas ya vistas); código en línea con colores: ```` ```rs println!("hola")``` ```` (rs, no rust); `marco.typ`: barra de los bloques de código, `en-archivo("src/main.rs")[```rust …```]` pone el nombre del archivo; `salida.typ`: `salida` (lo que imprime un programa); `logo.typ`: `logo-vnc(ancho:, letras:)`, el logo dibujado con cetz, generado desde `src/assets/logo.svg` con `python3 scripts/svg2cetz.py src/assets/logo.svg src/componentes/logo.typ`; va en la portada interior; `mod.typ` los reúne).
- Glosario (glossarium): palabras en `src/config/glosario.typ`; en el texto `#termino("clave")[palabra]` donde se explica; se imprime en `src/final/glosario.typ`.
- `src/preliminares/`: `frond_matter.typ`, `prefacio.typ`. `src/final/`: `glosario.typ`, `referencia.typ`, `sobre_autor.typ` («Sobre la portada» quitado en dic. 2026).
- `src/capitulos/mod.typ` incluye los capítulos: `01-hardware/` (cap. 1 a 3: `a_computadora.typ` «Cómo funciona tu computadora», `b_por_que_rust.typ` «¿Por qué Rust?», `forja.typ` instalación), `02-hola-mundo/` (cap. 4 y 5, en `sections/`) `03-tipos/` (cap. 6) y de `04-control/` a `20-conclusion/` (cap. 7 a 23: control, funciones, propiedad y préstamos, colecciones, structs, enums, errores, iteradores, genéricos, traits, módulos, lifetimes, tests, punteros, concurrencia, async, conclusión). Cada capítulo importa solo `/src/config/global.typ` y `/src/componentes/mod.typ`.
- La versión antigua del libro (`archivo/`) se borró en dic. 2026; está en git con la etiqueta `archivo-final` (`git checkout archivo-final -- archivo` para recuperarla).
- Plan del libro: `docs/TABLA_DE_CONTENIDO.md`. Visión: `docs/VISION.md`.
- **Gustos del autor y reglas de estilo: `docs/ESTILO.md`. Leerlo antes de escribir o revisar un capítulo.** Figuras con el kit `src/figuras/kit.typ`.

## Skills y agente
`revisar-capitulo` (`.claude/skills/`): el método para revisar o reescribir un capítulo y sus figuras. Documentación de Typst en `docs/typst/`.

## Pendiente
- Todos los capítulos reescritos con el estilo del libro. Pendiente pequeño: las conversiones con `as` (de `f64` a entero…) no se explican en ningún sitio. Ejemplos: `python3 scripts/probar-ejemplos.py src/capitulos/*/sections/*.typ` (muchos fallan por ser fragmentos o errores a propósito).
- "Sobre el autor" con texto de relleno. Prólogo quitado por ahora; quizá se añada después (lo escribe otra persona).
- **Revisión con el autor, página a página (dic. 2026)**: caps. 1 a 11 revisados (hasta «Structs»; ahí falta quitar huecos de página y explicar los structs sin nombres o sin campos). Caps. 12 «Enums y Patrones» y 13 «Manejo de Errores» reescritos y guardados. Cap. 14 «Iteradores» reescrito y guardado (closures explicados ahí por primera vez). Cap. 15 «Genéricos» reescrito y guardado. Cap. 16 «Traits» reescrito y guardado. Cap. 17 «Módulos» (movido antes de Lifetimes a petición del autor; carpetas `14-modulos` y `15-lifetimes`) reescrito y guardado. Cap. 18 «Lifetimes» reescrito y guardado. Cap. 21 «Concurrencia» es nuevo (dic. 2026, a petición del autor: hilos, `move`, `Arc`, `Mutex`, canales; carpeta `18-concurrencia`); revisado por la IA (Arc y Mutex enlazados con Rc y RefCell, figura del canal, aviso de _deadlock_); falta que lo revise el autor. Cap. 19 «Tests» reescrito (dic. 2026: `con_descuento`, `assert_eq!`, `should_panic`, `tests/`, doc tests; falta que lo revise el autor). Cap. 20 «Punteros inteligentes» reescrito (dic. 2026: `Box`, lista recursiva, `Rc`, `RefCell`; falta que lo revise el autor). Cap. 22 «Async» reescrito (dic. 2026: `async fn`, `.await`, Tokio, `join!`, `tokio::spawn`, no bloquear; ejemplos probados con tokio 1.54; falta que lo revise el autor). Conclusión (cap. 23) repasada (dic. 2026): vuelve a la cocina, proyectos para practicar, enlaces y camino de Ferris. Todos los capítulos reescritos; falta la revisión del autor de los caps. 19 a 23. Cada capítulo revisado termina con el camino de Ferris.
- Capítulos 4 a 7 reescritos con los componentes; ejemplos de Rust probados con `rustc`, comandos de Windows sin probar. Falta revisión del autor.
- Prefacio ya corregido; conservar la voz del autor.
- Licencia CC BY-SA 4.0 (texto) y MIT (código): escrita en créditos, sin confirmar; faltan archivos LICENSE.
- Caps. 1 y 2 reescritos para lectores desde cero (dic. 2026): sin jerga, con la analogía de la cocina (CPU cocinero, RAM mesa, disco despensa) y los casilleros de memoria; el cap. 2 la retoma con el inspector (compilador).
- Orden de capítulos (dic. 2026): colecciones (cap. 10) va justo después de propiedad (cap. 9) y antes de structs y enums, porque `String`/`Vec` necesitan la propiedad y los structs los usan. `String` y `&str` se presentan en el cap. 9. Caps. 6 a 10 ya reescritos. En el cap. 10 se presenta `Option` en corto («caja que puede venir vacía»); a fondo en enums.
