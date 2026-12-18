#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Que Rust escriba el código: `derive`

Rust no sabe imprimir un `Libro` entero, porque es un tipo que has creado tú. Para enseñarle, pon `#[derive(Debug)]` encima del struct:

#resaltado("#[derive(Debug)]\nstruct Libro {\n}", (
  (line: 1, start: 3, end: 8, fill: rgb("#3d8ed9")),
  (line: 1, start: 10, end: 14, fill: rgb("#d742f5")),
), ..oculto(3, 3, [los mismos campos]))

Lo que va entre `#[` y `]` es un #termino("atributo")[_attribute_] (atributo): una nota para el compilador sobre lo que viene debajo. Esta nota tiene dos partes:

#leyenda(
  (rgb("#3d8ed9"), "derive", [*La orden*: «Rust, escribe tú el código».]),
  (rgb("#d742f5"), "Debug", [*Qué código*: el de imprimir. Es una _macro_, como `println!`: escribe código por ti al compilar.]),
)

Ahora puedes imprimir el libro con `{:?}`:

```rust
println!("{:?}", libro);
```

#salida("Libro { titulo: \"Domina Rust\", autor: \"Alex Villanueva\", año: 2025 }")

#error-comun[
  #raw("`Libro` doesn't implement `Debug`"): al struct le falta `#[derive(Debug)]` para poder imprimirse con `{:?}`.
]

Puedes pedir varias cosas a la vez, separadas por comas. Con ```rs #[derive(Debug, Clone, PartialEq)]```, el libro también se puede *clonar* (`Clone`) y *comparar* con `==` (`PartialEq`):

```rust
let copia = libro.clone();
println!("{}", libro == copia);   // true
```

Pon solo los que necesites. Los demás, y cómo funcionan por dentro los atributos y las macros, están en la #ver-referencia(<ref-macros>).

=== Mirar un valor mientras pruebas: `dbg!`

Cuando algo no sale como esperabas, quieres ver qué valen las cosas *en ese momento*. `dbg!` (de _debug_) te lo enseña con el archivo, la línea y lo que escribiste:

```rust
dbg!(&libro);
let siguiente = dbg!(libro.año + 1);
```

#salida("[src/main.rs:14:5] &libro = Libro {\n    titulo: \"Domina Rust\",\n    autor: \"Alex Villanueva\",\n    año: 2025,\n}\n[src/main.rs:15:21] libro.año + 1 = 2026")

Dos detalles lo hacen muy cómodo. Devuelve el mismo valor que recibe, así que puedes ponerlo en mitad de una cuenta sin cambiar nada (`siguiente` vale 2026). Y usa `Debug`, así que funciona con todo lo que lleve `#[derive(Debug)]`. Es una herramienta para buscar fallos: cuando lo encuentres, bórralo.
