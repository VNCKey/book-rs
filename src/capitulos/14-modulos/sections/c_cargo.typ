#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_17.typ": versiones

== `Cargo.toml` a fondo

`Cargo.toml` empezó con cuatro líneas, pero puede decir mucho más de tu proyecto: qué versiones aceptas de cada librería, qué piezas opcionales usas y cómo se compila. Todo va en formato TOML: secciones entre corchetes y, debajo, líneas `clave = valor`.

=== Qué versiones acepta una dependencia

Después de `cargo add rand`, en `Cargo.toml` aparece una línea como `rand = "0.10.5"`. No quiere decir «exactamente la 0.10.5», sino «la 0.10.5 o una más nueva que sea compatible». Las versiones siguen la regla #termino("semver")[_SemVer_] (_Semantic Versioning_, versiones con significado): tres números, `MAYOR.MENOR.PARCHE`. Si cambia el primero, la librería puede romper tu código. Los otros dos solo añaden cosas o arreglan fallos, así que Cargo los acepta sin preguntar:

#versiones

La versión exacta que se usa queda anotada en `Cargo.lock`. `cargo update` la sube a la más nueva que entra en la franja.

=== Piezas opcionales: _features_

Muchas librerías traen partes que no se compilan si no las pides, para que tu proyecto compile más rápido. Se llaman #termino("feature")[_features_] (características). `serde`, la librería más usada para guardar datos en JSON y otros formatos, trae aparte la pieza que escribe el código por ti. Se pide al añadirla:

```bash
cargo add serde --features derive
cargo add serde_json
```

En `Cargo.toml`, una dependencia con opciones se escribe entre llaves (tus números de versión serán otros, más nuevos):

#en-archivo("Cargo.toml")[```toml
[dependencies]
serde = { version = "1.0.230", features = ["derive"] }
serde_json = "1.0.157"
```]

Con la _feature_ `derive`, un struct aprende a convertirse en JSON con una línea, igual que aprende a imprimirse con `Debug`:

```rust
use serde::Serialize;

#[derive(Serialize)]
struct Libro {
    titulo: String,
    año: u32,
}

let libro = Libro { titulo: String::from("Domina Rust"), año: 2025 };
println!("{}", serde_json::to_string(&libro).unwrap());
```

#salida("{\"titulo\":\"Domina Rust\",\"año\":2025}")

=== Tus propias _features_

Tu proyecto también puede tener piezas opcionales. Se declaran en la sección `[features]`. Entre los corchetes van las librerías u otras _features_ que enciende; esta no enciende nada más:

#en-archivo("Cargo.toml")[```toml
[features]
emojis = []
```]

En el código, `#[cfg(feature = "emojis")]` quiere decir «compila esto solo si la _feature_ está encendida», y `not(…)` dice lo contrario:

```rust
#[cfg(feature = "emojis")]
fn saludar() {
    println!("¡Hola! 🦀");
}

#[cfg(not(feature = "emojis"))]
fn saludar() {
    println!("¡Hola!");
}
```

`cargo run` imprime `¡Hola!`, y `cargo run --features emojis` imprime `¡Hola! 🦀`. Lo que no se enciende ni siquiera se compila, así que no ocupa sitio en tu programa.

=== Solo para los tests: `[dev-dependencies]`

Algunas librerías solo sirven para probar tu código. `cargo add --dev proptest` la pone en la sección `[dev-dependencies]`: se descarga y se compila para los tests, pero nunca va dentro de tu programa.

=== Compilar para publicar: `[profile.release]`

`cargo build` usa el perfil `dev`, que compila rápido, y `cargo build --release` usa el perfil `release`, que optimiza. Los dos se pueden ajustar:

#en-archivo("Cargo.toml")[```toml
[profile.release]
lto = true
codegen-units = 1
```]

`lto` (_link-time optimization_, optimizar al enlazar) optimiza todo el programa junto, librerías incluidas. `codegen-units = 1` compila el código en una sola pieza, y así el compilador lo ve entero. El programa sale más pequeño y a veces más rápido; a cambio, tarda más en compilar.

== Varios _packages_ juntos: _workspaces_

Cuando un proyecto crece, conviene partirlo: una librería con la lógica, un programa de terminal, quizá una web. Un #termino("workspace")[_workspace_] (espacio de trabajo) reúne varios _packages_ en una carpeta:

#grid(columns: (auto, 1fr), column-gutter: 18pt, align: horizon,
  arbol((0, "taller/"), (1, "Cargo.toml"), (1, "Cargo.lock"), (1, "target/"), (1, "precios/"), (2, "Cargo.toml"), (2, "src/lib.rs"), (1, "caja/"), (2, "Cargo.toml"), (2, "src/main.rs")),
  [
    El `Cargo.toml` de fuera no tiene `[package]`, solo la lista de los que forman el _workspace_:

    #en-archivo("taller/Cargo.toml")[```toml
    [workspace]
    members = ["caja", "precios"]
    resolver = "3"
    ```]

    `resolver = "3"` es la forma moderna de elegir versiones. Si creas un _package_ con `cargo new` dentro de la carpeta, Cargo lo añade a `members` solo.
  ],
)

`caja` usa la librería `precios` por su carpeta. Dentro de `caja`, `cargo add --path ../precios` escribe:

#en-archivo("caja/Cargo.toml")[```toml
[dependencies]
precios = { version = "0.1.0", path = "../precios" }
```]

Todo el _workspace_ comparte un solo `Cargo.lock` y una sola carpeta `target/`: cada librería se compila una vez para todos. Los comandos se lanzan desde la carpeta de fuera:

#figure(
  table(
    columns: (auto, 1fr),
    [Comando], [Qué hace],
    [`cargo build`], [Compila todos los _packages_],
    [`cargo run -p caja`], [Ejecuta solo `caja` (`-p` de _package_)],
    [`cargo test`], [Pasa los tests de todos],
  ),
  caption: [Comandos en un _workspace_.],
  supplement: [Tabla],
)

Hay más campos de `Cargo.toml` (licencia, versión mínima de Rust, dependencias compartidas del _workspace_…) y comandos (`cargo tree`, `cargo install`, `cargo publish`) en la #ver-referencia(<ref-cargo>).
