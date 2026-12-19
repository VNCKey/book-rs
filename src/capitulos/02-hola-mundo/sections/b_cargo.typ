#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris
#import "/src/figuras/capitulo_03.typ": editor-analyzer, quien-revisa, un-formato, versiones-ediciones

== De `rustc` a Cargo

Compilar a mano con `rustc` sirve para aprender, pero se vuelve incómodo en cuanto el programa crece: librerías externas, varios archivos, un orden de compilación... #termino("cargo")[*Cargo*] se encarga de todo eso. Es la herramienta que usarás casi siempre, y ya se instaló junto con Rust.

Vamos a crear tu primer proyecto con Cargo.

#paso(1)[Crea el proyecto]

#grid(columns: (1fr, auto), column-gutter: 18pt, align: top, [
En la carpeta donde quieras guardarlo, escribe (es igual en todos los sistemas):

```bash
cargo new rustaceans
cd rustaceans
```

El nombre no es casualidad: _rustaceans_ (en español, _rustáceos_) es como se llaman a sí mismas las personas que programan en Rust.

Cargo crea una carpeta con todo lo necesario; la ves a la derecha.
], arbol((0, "rustaceans/"), (1, "Cargo.toml"), (1, "src/"), (2, "main.rs"), (1, ".gitignore")))

El archivo `.gitignore` es para #termino("git")[_Git_], un programa que guarda el historial de los cambios de tu código. Si tienes Git instalado, Cargo también crea una carpeta oculta, `.git`. Por ahora no necesitas ninguno de los dos.

Así se crea un _programa_, algo que se ejecuta. Rust también tiene _librerías_: código pensado para que lo usen otros programas, no para ejecutarse solo. Se crean con `cargo new --lib nombre`, y en lugar de `src/main.rs` tienen `src/lib.rs`. Las verás en el capítulo de módulos; por ahora, todo lo que hagas será un programa.

#paso(2)[Ejecútalo]

Cargo ya escribió un programa por ti. Compílalo y ejecútalo en un solo paso:

```bash
cargo run
```

Verás algo así:

#salida("   Compiling rustaceans v0.1.0 (~/rustaceans)\n    Finished `dev` profile [unoptimized + debuginfo] target(s) in 0.63s\n     Running `target/debug/rustaceans`\nHello, world!",
  colores: ("1": rgb("#53e055"), "2": rgb("#53e055"), "3": rgb("#53e055"), "4": rgb("#5395e0")))

#leyenda(
  lang: none,
  (rgb("#53e055"), "Compiling… Running", [El informe de Cargo: traduce tu código con `rustc` y lo pone a funcionar.]),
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

=== Dos cosas que aparecen solas

Al compilar, Cargo crea dos cosas que tú no escribiste:

- *`Cargo.lock`*: anota la versión exacta de cada librería que usas, para que otra persona compile lo mismo que tú. No lo edites a mano: Cargo se encarga.
- *`target/`*: la carpeta donde van los ejecutables y los archivos temporales. Puede pesar varios GB; bórrala con `cargo clean` cuando quieras. Nunca se sube a Git: Cargo ya la excluye en `.gitignore`.

== Versión y edición: no son lo mismo <versiones>

En `Cargo.toml` viste `edition = "2024"`, pero tu Rust tiene otro número. ¿Cuál es cuál? Pregúntaselo a `rustc`:

#block(breakable: false)[
```bash
rustc --version
```

#salida("rustc 1.100.1 (20ddd0171 2026-11-25)")
]

El tuyo tendrá otros números. `1.100.1` es la *versión* de Rust: el `100` sube cada seis semanas, y el último número solo sube cuando hace falta arreglar un fallo. Entre paréntesis van el identificador interno de esa compilación y su fecha.

La #termino("edicion")[*edición*] es otra cosa. Son las reglas del lenguaje con las que escribes tu proyecto:

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    [], [Versión], [Edición],
    [Qué es], [El compilador y Cargo: la herramienta], [Las reglas del lenguaje: cómo escribes],
    [Cada cuánto], [Cada seis semanas], [Cada tres años, más o menos],
    [Quién la elige], [Tú, al instalar o actualizar], [Cada proyecto, en `Cargo.toml`],
    [Ejemplo], [`1.100`], [`2024`],
    [Al subir], [Todo lo que compilaba sigue compilando], [Puede pedirte cambios pequeños],
  ),
  caption: [Versión frente a edición.],
  supplement: [Tabla],
)

#versiones-ediciones

Las ediciones salen siempre con una versión: la edición 2024 llegó con la versión 1.85, así que necesitas esa versión o una más nueva para usarla.

=== ¿Para qué sirven las ediciones?

A veces, mejorar Rust exige un cambio que rompería programas viejos. Por ejemplo, en la edición 2024 `gen` pasó a ser una palabra reservada: Rust la guarda para algo que traerá más adelante. Quien tuviera una variable llamada `gen` vería que su programa deja de compilar al actualizar.

Para evitarlo, esos cambios solo se activan en una edición nueva, y *cada proyecto elige la suya*. Es como una reforma ortográfica: los textos de antes se siguen entendiendo, y cada autor decide con qué ortografía escribe.

#en-archivo("src/main.rs")[```rust
fn main() {
    let gen = 5;
    println!("{gen}");
}
```]

#block(sticky: true)[Con `edition = "2021"` compila. Con `edition = "2024"`, el compilador dice:]

#salida("error: expected identifier, found reserved keyword `gen`\n --> src/main.rs:2:9\n  |\n2 |     let gen = 5;\n  |         ^^^ expected identifier, found reserved keyword\n  |\nhelp: escape `gen` to use it as an identifier\n  |\n2 |     let r#gen = 5;\n  |         ++",
  colores: ("1": rgb("#e05353"), "4": rgb("#e2623f"), "6": rgb("#53e055"), "8": rgb("#53e055")))

Es un mensaje como el de antes: el `^^^` marca el problema y el `help` con `++` dice qué añadir. `r#gen` (_raw identifier_, identificador en crudo) deja usar como nombre una palabra reservada.

Y las ediciones se llevan bien entre sí. Una librería escrita en 2021 puede usarse desde un proyecto 2024, aunque tenga una función llamada `gen`:

```rust
fn main() {
    println!("{}", vieja::r#gen());
}
```

#salida("7")

=== Cambiar de edición

Cuando salga una edición nueva no estás obligado a cambiar. Si quieres hacerlo, Cargo te ayuda:

```bash
cargo fix --edition
```

Ese comando reescribe lo que cambia (en el ejemplo, `let gen` pasó a `let r#gen`). Después cambias `edition` a mano en `Cargo.toml` y compilas. Antes, guarda tus cambios en Git: si no hay Git, Cargo se niega.

=== Canales: `stable`, `beta` y `nightly`

#block(sticky: true)[Rust se publica por tres canales. Casi siempre usarás el primero:]

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Canal], [Qué es], [Cada cuánto],
    [`stable`], [La versión normal. Es la que instalaste], [Cada seis semanas],
    [`beta`], [La que será `stable` en seis semanas. Sirve para probar tu proyecto antes], [Cada seis semanas],
    [`nightly`], [La del día. Tiene cosas experimentales que aún no son oficiales], [Cada noche],
  ),
  caption: [Los tres canales de Rust.],
  supplement: [Tabla],
)

Algunas herramientas necesitan `nightly`. Se instala con `rustup toolchain install nightly`, y se usa solo cuando lo pides, con un `+` delante: `cargo +nightly build`. El resto del tiempo, tu proyecto sigue en `stable`.

=== Cómo enterarte de las novedades

Rust cambia poco a poco, y este libro tiene fecha: está escrito con Rust 1.100 y la edición 2024, a finales de 2026. Para saber qué cambió desde entonces, o si un ejemplo de otro sitio es antiguo, mira estas páginas:

#figure(
  table(
    columns: (auto, 1fr),
    [Dónde], [Qué vas a encontrar],
    [#link("https://blog.rust-lang.org/")[Blog de Rust]], [Un anuncio por versión, corto y con lo más importante. Empieza aquí],
    [#link("https://github.com/rust-lang/rust/blob/master/RELEASES.md")[`RELEASES.md`]], [Las notas completas de cada versión, con un enlace a cada cambio. Es largo: busca tu versión],
    [#link("https://doc.rust-lang.org/edition-guide/")[Guía de ediciones]], [Qué cambia en cada edición y cómo pasar de una a otra],
    [#link("https://doc.rust-lang.org/cargo/CHANGELOG.html")[Cambios de Cargo]], [Lo mismo, pero solo de Cargo],
  ),
  caption: [Dónde mirar cuando sale una versión nueva.],
  supplement: [Tabla],
)

Las notas completas están en inglés y siempre tienen los mismos apartados:

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Apartado], [Qué cuenta], [¿Lo miro?],
    [_Language_], [Lo que puedes escribir de otra forma], [Sí],
    [_Stabilized APIs_], [Funciones nuevas, ya listas para usar], [Sí],
    [_Cargo_], [Cambios en Cargo], [Sí],
    [_Libraries_ y _Compiler_], [Cambios por dentro de la biblioteca y del compilador], [Si te interesa],
    [_Compatibility Notes_], [Lo único que podría romper algo tuyo], [Sí, primero],
  ),
  caption: [Los apartados de las notas de una versión.],
  supplement: [Tabla],
)

#pruebalo[
  Escribe `rustc --version` y `rustup toolchain list`. ¿Qué versión tienes? Después abre el `Cargo.toml` de uno de tus proyectos: ¿qué edición usa?
]

== Los comandos de todos los días

#figure(
  table(
    columns: (auto, 1.25fr, 1fr),
    [Comando], [Qué hace], [Cuándo usarlo],
    [`cargo new nombre`], [Crea un proyecto nuevo], [Al empezar algo],
    [`cargo run`], [Compila y ejecuta], [Mientras desarrollas],
    [`cargo check`], [Busca errores, muy rápido], [Mientras editas],
    [`cargo build`], [Compila en `target/debug/`], [Para tener el ejecutable],
    [`cargo build --release`], [Compila optimizado en `target/release/`], [Para publicar],
    [`cargo clean`], [Borra `target/`], [Para liberar espacio],
    [`cargo fmt`], [Ordena el formato del código], [Antes de guardar cambios],
    [`cargo clippy`], [Sugiere cómo escribirlo mejor], [De vez en cuando],
  ),
  caption: [Comandos de Cargo. Escribe `cargo --help` para ver más.],
  supplement: [Tabla],
)

== Pedir ayuda: `--help`

No hace falta memorizar los comandos: Cargo te los explica. `cargo --help` muestra la lista completa, y detrás de cualquier comando, `--help` explica ese comando:

```bash
cargo new --help
```

Verás algo así (aquí, recortado):

#salida("Create a new cargo package at <path>\n\nUsage: cargo new [OPTIONS] <PATH>\n\nOptions:\n      --bin       Use a binary (application) template [default]\n      --lib       Use a library template\n  -q, --quiet     Do not print cargo log messages\n  -h, --help      Print help",
  colores: ("3": oro-oscuro))

La línea `Usage` (uso) es la más importante, y se lee igual en casi todos los programas de terminal:

#figure(
  table(
    columns: (auto, 1fr),
    [En la ayuda], [Qué significa],
    [`<PATH>`], [Entre `< >`: tienes que escribirlo tú. Aquí, el nombre o la carpeta del proyecto],
    [`[OPTIONS]`], [Entre `[ ]`: opcional. Las opciones de la lista de abajo],
    [`-q, --quiet`], [La misma opción en corto (un guion) y en largo (dos guiones)],
    [`[default]`], [Lo que pasa si no dices nada: `cargo new` crea un programa, no una librería],
  ),
  caption: [Cómo leer una ayuda de terminal.],
  supplement: [Tabla],
)

Así, `cargo new --lib calculadora` se lee: el comando `new`, la opción `--lib` y el nombre `calculadora`. Muchos comandos tienen un atajo de una letra que aparece en la lista de `cargo --help`: `cargo r` es `cargo run`, `cargo b` es `cargo build` y `cargo c` es `cargo check`.

Dos ayudas más que vienen con Rust:

- `cargo --explain E0384` explica a fondo un error del compilador, con un ejemplo. El código (`E0384`) aparece en el propio mensaje de error.
- `rustup doc` abre en el navegador toda la documentación oficial, sin internet: el libro de Rust, la biblioteca estándar y la guía de Cargo.

== Dos ayudantes: `cargo fmt` y `cargo clippy`

Cada persona escribe a su manera: unos ponen espacios de más, otros abren la llave en la línea siguiente. Cuando lees el código de otro, esas diferencias distraen. Rust trae dos ayudantes que ya se instalaron con él.

#termino("rustfmt")[`cargo fmt`] ordena el *formato*: sangría, espacios y llaves, siempre de la misma manera. No cambia lo que hace el programa, solo cómo se ve. Este código funciona, pero está desordenado:

#en-archivo("src/main.rs")[```rust
fn main()
{
println!(  "Hola, Rust"  );
        println!("");
}
```]

Después de `cargo fmt`, el mismo archivo queda así:

#en-archivo("src/main.rs")[```rust
fn main() {
    println!("Hola, Rust");
    println!("");
}
```]

Casi todo el mundo usa el mismo formato, así que cualquier proyecto de Rust se lee igual que el tuyo.

#un-formato

Esas reglas están escritas en la guía de estilo de Rust: #link("https://doc.rust-lang.org/style-guide/")[`doc.rust-lang.org/style-guide`]. No hace falta aprenderlas: `cargo fmt` las aplica por ti.

#termino("clippy")[`cargo clippy`] va más lejos: lee tu código y te avisa de cosas que funcionan pero se pueden escribir mejor. El inspector solo mira si tu código es correcto; Clippy mira, además, si se puede escribir mejor.

#quien-revisa

En el programa de arriba, Clippy encuentra esto:

#salida("warning: empty string literal in `println!`\n --> src/main.rs:3:5\n  |\n3 |     println!(\"\");\n  |     ^^^^^^^^^--^\n  |              |\n  |              help: remove the empty string\n  |\n  = help: for further information visit\n    https://rust-lang.github.io/rust-clippy/…#println_empty_string\n  = note: `#[warn(clippy::println_empty_string)]` on by default",
  colores: ("1": rgb("#e0c053"), "2": rgb("#5ba4e6"), "7": rgb("#53e055"), "9": rgb("#e2623f"), "10": rgb("#e2623f"), "11": rgb("#c792ea")))

#block(sticky: true)[Todos los avisos tienen las mismas partes:]

#leyenda(lang: none,
  (rgb("#c9a227"), "warning:", [*Qué pasa.* _Warning_ es un aviso: el programa compila igual.]),
  (rgb("#3d85c6"), "-->", [*Dónde:* el archivo, la línea 3 y la columna 5.]),
  (rgb("#2e9e4f"), "help:", [*Cómo arreglarlo:* quitar el texto vacío.]),
  (rgb("#e2623f"), "= help:", [*Un enlace* a la explicación completa del aviso.]),
  (rgb("#9b59b6"), "= note:", [*El nombre del aviso*, `clippy::println_empty_string`. _On by default_: viene activado.]),
)

`println!("")` imprime una línea vacía, pero `println!()` hace lo mismo y se lee mejor. Clippy conoce cientos de consejos así; leerlos es una forma muy buena de aprender Rust.

El enlace abre la lista de todos los avisos de Clippy, justo en el tuyo. Está en inglés, y cada aviso se explica casi siempre con tres apartados cortos: _What it does_ (qué detecta), _Why is this bad_ (por qué conviene cambiarlo) y _Example_ (el código que lo provoca y cómo escribirlo mejor). Arriba tiene un buscador: con el nombre del aviso lo encuentras. Y si un día quieres saber todo lo que Clippy puede hacer, tiene su propio libro: #link("https://doc.rust-lang.org/clippy/")[`doc.rust-lang.org/clippy`].

=== En tu editor: rust-analyzer

`rust-analyzer`, la extensión que instalaste con el editor, hace el trabajo del compilador *mientras escribes*, sin esperar a `cargo check`:

- Subraya en rojo los errores en cuanto los escribes. Al pasar el ratón por encima, ves el mensaje.
- Encima de `main` pone _Run_: con un clic se ejecuta, como con `cargo run`.
- Completa las palabras por ti y, más adelante, te mostrará en gris cosas que Rust deduce solo.

#editor-analyzer

#pruebalo[
  Abre `src/main.rs`, borra el `!` de `println!` y ejecuta `cargo check`. Lee el mensaje: el compilador te dice en qué línea está el error y hasta te sugiere cómo arreglarlo (`help: use ! to invoke the macro`). Vuelve a poner el `!`.
]

#ya-sabes[
  Cargo crea, compila y ejecuta proyectos. Su ficha es `Cargo.toml`, tu código va en `src/main.rs`, y `cargo run` es el comando que más usarás. `--help` te explica cualquier comando, `cargo fmt` ordena tu código, `cargo clippy` te enseña a escribirlo mejor y rust-analyzer te avisa mientras escribes.
]

#v(1fr)
#camino-ferris([¡Hola, mundo!], [Compilar y ejecutar], [Crear un proyecto], [Comandos de Cargo], [--help], [fmt y clippy])
