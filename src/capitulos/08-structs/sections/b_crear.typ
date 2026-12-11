#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_11.typ": ficha-en-blanco

== Crear y usar un struct

Primero se *define*: qué datos lleva y de qué tipo es cada uno. Cada dato se llama _field_ (campo):

#grid(columns: (1fr, 6.7cm), column-gutter: 14pt, align: horizon,
[
```rust
struct Libro {
    titulo: String,
    autor: String,
    año: u32,
}
```
],
ficha-en-blanco)

Es como una ficha en blanco: dice qué datos hay que rellenar, pero todavía no hay ningún libro. El nombre de un struct empieza con mayúscula, `Libro`, y si tiene varias palabras, cada una lleva la suya: `LibroUsado`.

Para *crear* un libro, rellenas la ficha: escribes el nombre del struct y, entre *llaves* `{ }`, cada campo con su valor. Cada libro que creas es una _instance_ (instancia):

// En `resaltado` la ñ cuenta como dos posiciones
#resaltado("let libro = Libro {\n    titulo: String::from(\"Domina Rust\"),\n    autor: String::from(\"Alex Villanueva\"),\n    año: 2025,\n};\nprintln!(\"{} ({})\", libro.titulo, libro.año);", (
  (line: 2, start: 5, end: 10, fill: rgb("#3d8ed9")),
  (line: 2, start: 13, end: 39, fill: rgb("#d742f5")),
  (line: 3, start: 5, end: 9, fill: rgb("#3d8ed9")),
  (line: 3, start: 12, end: 42, fill: rgb("#d742f5")),
  (line: 4, start: 5, end: 8, fill: rgb("#3d8ed9")),
  (line: 4, start: 11, end: 14, fill: rgb("#d742f5")),
))

Cada línea de la ficha tiene dos partes, separadas por dos puntos. Por ejemplo, en `año: 2025`:

#leyenda(
  (rgb("#3d8ed9"), "año", [*Campo*: el nombre del dato.]),
  (rgb("#d742f5"), "2025", [*Valor*: lo que guardas en él. Como definiste `año: u32`, es un `u32`.]),
)

Para leer un campo, pon un punto y su nombre: `libro.año` vale `2025`. Por eso el programa imprime:

#salida("Domina Rust (2025)")

El orden de los campos da igual, pero hay que rellenarlos todos.

#error-comun[
  #raw("missing field `autor` in initializer of `Libro`"): te faltó un campo, y Rust te dice cuál.
]

=== Cambiar un campo

Igual que con cualquier variable, necesitas `mut`:

#resaltado("let mut libro = Libro {\n};\nlibro.año = 2026;", (
  (line: 1, start: 5, end: 7, fill: rgb("#3d8ed9")),
  (line: 6, start: 1, end: 17, fill: rgb("#d742f5")),
), ..oculto(2, 3, [los mismos campos]))

El `mut` vale para el libro entero: no puedes decir que cambie un campo y otro no.
