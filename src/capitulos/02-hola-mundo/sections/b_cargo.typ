#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== De `rustc` a Cargo

Compilar a mano con `rustc` sirve para aprender, pero se vuelve incómodo en cuanto el programa crece: librerías externas, varios archivos, un orden de compilación... #termino("cargo")[*Cargo*] se encarga de todo eso. Es la herramienta que usarás casi siempre, y ya se instaló junto con Rust.

Vamos a crear tu primer proyecto con Cargo.

#paso(1)[Crea el proyecto]

En la carpeta donde quieras guardarlo, escribe (es igual en todos los sistemas):

```bash
cargo new rustaceans
cd rustaceans
```

El nombre no es casualidad: _rustaceans_ (en español, _rustáceos_) es como se llaman a sí mismas las personas que programan en Rust.

Cargo crea una carpeta con todo lo necesario:

#arbol((0, "rustaceans/"), (1, "Cargo.toml"), (1, "src/"), (2, "main.rs"), (1, ".gitignore"))

El archivo `.gitignore` es para #termino("git")[_Git_], un programa que guarda el historial de los cambios de tu código. Si tienes Git instalado, Cargo también crea una carpeta oculta, `.git`. Por ahora no necesitas ninguno de los dos.

#paso(2)[Ejecútalo]

Cargo ya escribió un programa por ti. Compílalo y ejecútalo en un solo paso:

#resaltado("> cargo run\n   Compiling rustaceans v0.1.0 (~/rustaceans)\n    Finished `dev` profile [unoptimized + debuginfo] target(s) in 0.63s\n     Running `target/debug/rustaceans`\nHello, world!", (

  (line: 1, start: 3, end: 11, fill: rgb("#a853e0")),
  (line: 2, start: 1, end: 45, fill: rgb("#53e055")),
  (line: 3, start: 1, end: 71, fill: rgb("#53e055")),
  (line: 4, start: 1, end: 38, fill: rgb("#53e055")),
  (line: 5, start: 1, end: 13, fill: rgb("#5395e0")),
), terminal: true)

#leyenda(
  lang: none,
  (rgb("#a853e0"), "cargo run", [Tu orden: compila y ejecuta.]),
  (rgb("#53e055"), "Compiling… Running", [Cargo traduce tu código con `rustc` y lo pone a funcionar. Esas líneas son su informe.]),
  (rgb("#5395e0"), "Hello, world!", [Lo que imprime el programa. Cargo ya trae un saludo en inglés: puedes cambiarlo por el tuyo en `src/main.rs`.]),
)

== ¿Qué hay dentro del proyecto?

El corazón es `Cargo.toml`, el «manifiesto»: dice qué es tu proyecto y qué necesita. Cargo lo escribió por ti:

#en-archivo("Cargo.toml")[```toml
[package]
name = "rustaceans"
version = "0.1.0"
edition = "2024"

[dependencies]
```]

#leyenda(
  lang: "toml",
  (rgb("#2F5D8C"), "[package]", [La ficha del proyecto: su nombre, su versión y la edición de Rust.]),
  (rgb("#CE422B"), "version", [`0.1.0` indica que está en desarrollo inicial. La `1.0.0` suele reservarse para cuando el proyecto ya es estable.]),
  (rgb("#9A6B00"), "edition", [Rust no tendrá un «Rust 2.0» que rompa el código viejo: cada pocos años publica una _edición_ (2015, 2018, 2021, 2024). Con `"2024"` usas las reglas más modernas, y las librerías de otras ediciones siguen funcionando contigo.]),
  (rgb("#2E7D5B"), "[dependencies]", [Aquí irán las librerías (#termino("crate")[_crates_]) que uses, descargadas de #link("https://crates.io")[crates.io]. Por ahora está vacío.]),
)

Tu código vive siempre en `src/main.rs`: Cargo espera encontrarlo ahí. Es la idea de «convención sobre configuración»: si sigues las costumbres, no tienes que explicarle nada.

=== Dos archivos que aparecen solos

Al compilar, Cargo crea dos cosas que tú no escribiste:

#tarjetas(
  tarjeta("Cargo.lock", none, [El registro])[Anota la versión exacta de cada librería que usaste, para que otra persona compile lo mismo que tú. No lo edites a mano: Cargo lo gestiona.],
  tarjeta("target/", none, [El taller])[Aquí van los ejecutables y los archivos temporales. Puede pesar varios GB: bórrala con `cargo clean`. Nunca se sube a Git; Cargo ya la excluye en `.gitignore`.],
)

== Los comandos de todos los días

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    [Comando], [Qué hace], [Cuándo usarlo],
    [`cargo new nombre`], [Crea un proyecto nuevo], [Al empezar algo],
    [`cargo run`], [Compila y ejecuta], [Mientras desarrollas],
    [`cargo check`], [Busca errores sin generar el programa (muy rápido)], [Mientras editas],
    [`cargo build`], [Solo compila], [Para tener el ejecutable en `target/debug/`],
    [`cargo build --release`], [Compila optimizado], [Para publicar o medir velocidad; queda en `target/release/`],
    [`cargo clean`], [Borra `target/`], [Para liberar espacio],
  ),
  caption: [Comandos de Cargo. Escribe `cargo --help` para ver más.],
  supplement: [Tabla],
)

#pruebalo[
  Abre `src/main.rs`, borra el `!` de `println!` y ejecuta `cargo check`. Lee el mensaje: el compilador te dice en qué línea está el error y hasta te sugiere cómo arreglarlo (`help: use ! to invoke the macro`). Vuelve a poner el `!`.
]

#ya-sabes[
  Cargo crea, compila y ejecuta proyectos. Su ficha es `Cargo.toml`, tu código va en `src/main.rs`, y `cargo run` es el comando que más usarás.
]
