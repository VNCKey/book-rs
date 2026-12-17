#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

== ¿Y en otros lenguajes?

En *Python* y *JavaScript*, cada archivo es un módulo, y casi todo se puede usar desde fuera. *Java* usa paquetes con `public` y `private`. En Rust, un módulo no tiene por qué ser un archivo, y todo empieza privado sin escribir nada.

`self::`, `pub(crate)` (público solo dentro del _crate_), `use … as` (renombrar), `pub use` y el estilo antiguo con `mod.rs` están en la #ver-referencia(<ref-modulos>).

#pruebalo[
  Crea con Cargo un _package_ `notas` con `src/lib.rs` y `src/main.rs`. En la librería, haz un módulo `calculo` con una función pública `media(notas: &Vec<f64>) -> f64` y una privada `suma`, que `media` use por dentro. Llama a `media` desde `main.rs` con `use notas::calculo::media;`. Después intenta llamar a `suma` y lee el error.
]

#ya-sabes[
  Un _package_ tiene uno o dos _crates_: un programa (`main.rs`) y una librería (`lib.rs`). Dentro, `mod` crea módulos, que pueden estar en el mismo archivo o en el suyo (`mod precios;` → `src/precios.rs`). Todo es privado salvo lo que lleva `pub`, también los campos de un struct. Las cosas se nombran con rutas (`precios::con_iva`, `super::`, `crate::`), y `use` crea atajos. `cargo add` trae librerías de crates.io, y `Cargo.toml` decide qué versiones aceptas (_SemVer_), qué _features_ encender y cómo compilar. Un _workspace_ junta varios _packages_ con un solo `Cargo.lock`.
]

#v(1fr)

#camino-ferris([Package], [mod], [pub], [use], [Cargo.toml], [Workspaces])
