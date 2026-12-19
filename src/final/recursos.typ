#import "/src/config/global.typ": *

#pagebreak(weak: true)
#heading(numbering: none)[Recursos] <recursos>

Páginas gratuitas para seguir aprendiendo y para consultar. Todas están en inglés. Las marcadas como _oficial_ las mantiene el proyecto Rust.

#set heading(numbering: none, outlined: false)

// Una fila: nombre, dirección (visible también en papel) y para qué sirve
#let recurso(nombre, url, para, oficial: false) = (
  {
    set par(justify: false)
    [*#nombre*#if oficial { text(9pt, fill: rust-mid)[ · _oficial_] } \ ]
    link(url, text(8.5pt, font: ("JetBrains Mono", "IBM Plex Mono"), url.replace("https://", "").trim("/", at: end)))
  },
  { set par(justify: false); para },
)
#let lista(..filas) = block(breakable: false, table(columns: (1.15fr, 1fr), [Página], [Para qué], ..filas.pos().flatten()))

== Aprender

#lista(
  recurso(oficial: true, "The Rust Programming Language", "https://doc.rust-lang.org/book/", [El libro oficial, completo. También con `rustup doc --book`, sin internet]),
  recurso(oficial: true, "Rust by Example", "https://doc.rust-lang.org/rust-by-example/", [Cada tema con un programa corto que puedes cambiar y ejecutar]),
  recurso(oficial: true, "Rustlings", "https://rustlings.rust-lang.org/", [Ejercicios pequeños que se corrigen con el compilador]),
  recurso("Exercism", "https://exercism.org/tracks/rust", [Más ejercicios, con la opción de que alguien revise tu código]),
  recurso("Command Line Applications in Rust", "https://rust-cli.github.io/book/", [Programas de terminal: argumentos, errores, tests y cómo compartirlos]),
  recurso("Tutorial de Tokio", "https://tokio.rs/tokio/tutorial", [_Async_ en la práctica, paso a paso]),
)

== Consultar

#lista(
  recurso(oficial: true, "Biblioteca estándar", "https://doc.rust-lang.org/std/", [Todos los tipos y métodos de Rust. Tiene buscador]),
  recurso(oficial: true, "Errores del compilador", "https://doc.rust-lang.org/error_codes/", [Cada código, como `E0384`, explicado con un ejemplo]),
  recurso(oficial: true, "The Cargo Book", "https://doc.rust-lang.org/cargo/", [Todo lo que hacen Cargo y `Cargo.toml`]),
  recurso(oficial: true, "crates.io", "https://crates.io/", [Buscar librerías]),
  recurso(oficial: true, "Docs.rs", "https://docs.rs/", [La documentación de cada librería publicada]),
  recurso(oficial: true, "Rust Playground", "https://play.rust-lang.org/", [Probar código en el navegador, sin instalar nada]),
)

== Escribir mejor código

#lista(
  recurso(oficial: true, "Libro de Clippy", "https://doc.rust-lang.org/clippy/", [Cómo usar y configurar `cargo clippy`]),
  recurso(oficial: true, "Lista de avisos de Clippy", "https://rust-lang.github.io/rust-clippy/", [Qué significa cada aviso y cómo arreglarlo]),
  recurso(oficial: true, "Guía de estilo", "https://doc.rust-lang.org/style-guide/", [Las reglas de formato que aplica `cargo fmt`]),
  recurso(oficial: true, "Opciones de rustfmt", "https://rust-lang.github.io/rustfmt/", [Lo que se puede cambiar en `rustfmt.toml`]),
  recurso(oficial: true, "Rust API Guidelines", "https://rust-lang.github.io/api-guidelines/", [Consejos para nombrar y diseñar una librería que otros usarán]),
  recurso("Rust Design Patterns", "https://rust-unofficial.github.io/patterns/", [Costumbres, patrones y errores frecuentes, reunidos por la comunidad]),
  recurso("Effective Rust", "https://effective-rust.com/", [35 consejos cortos para pasar de saber Rust a escribirlo bien]),
  recurso("Refactoring.Guru", "https://refactoring.guru/design-patterns/rust", [Los patrones de diseño clásicos, con dibujos y ejemplos en Rust]),
)

== Seguir las novedades

#lista(
  recurso(oficial: true, "Notas de cada versión", "https://github.com/rust-lang/rust/blob/master/RELEASES.md", [Todo lo que cambia en cada versión, ordenado por apartados]),
  recurso(oficial: true, "Guía de ediciones", "https://doc.rust-lang.org/edition-guide/", [Qué cambia en cada edición y cómo pasar a la siguiente]),
  recurso(oficial: true, "Cambios de Cargo", "https://doc.rust-lang.org/cargo/CHANGELOG.html", [Lo nuevo de Cargo, versión por versión]),
  recurso("Rust Changelogs", "https://releases.rs/", [Las notas de cada versión, una página por versión y más fáciles de leer]),
)

== Comunidad

#lista(
  recurso(oficial: true, "Foro de usuarios", "https://users.rust-lang.org/", [Preguntar cuando te atascas. Las dudas de principiante son bienvenidas]),
  recurso(oficial: true, "Blog de Rust", "https://blog.rust-lang.org/", [Las novedades de cada versión]),
  recurso("This Week in Rust", "https://this-week-in-rust.org/", [Un resumen semanal de lo que pasa en Rust]),
)
