#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Probar que algo falla: `should_panic`

Un descuento de más del 100~% no tiene sentido: el precio saldría negativo. Lo mejor es que la función se niegue, con un `panic!`:

#en-archivo("src/lib.rs")[```rust
pub fn con_descuento(precio: u32, porcentaje: u32) -> u32 {
    if porcentaje > 100 {
        panic!("descuento imposible: {}%", porcentaje);
    }
    precio - precio * porcentaje / 100
}
```]

Ese pánico también hay que probarlo. Con `#[should_panic]` (_debería entrar en pánico_), el test pasa si la función se detiene, y falla si no:

```rust
#[test]
#[should_panic(expected = "descuento imposible")]
fn mas_de_cien() {
    con_descuento(1000, 150);
}
```

`expected` es un trozo del mensaje que esperas. Así compruebas que se detuvo *por ese motivo*, y no por otro fallo cualquiera. En la salida, el test aparece como `mas_de_cien - should panic ... ok`.

== Tests de integración: la carpeta `tests/`

Los tests de `mod tests` están dentro de la librería, así que pueden probar también sus funciones privadas. Hay otra clase de tests que la miran desde fuera, como la usaría otra persona: los _integration tests_ (tests de integración), porque prueban cómo encajan las piezas.

#grid(columns: (auto, 1fr), column-gutter: 16pt, align: horizon,
  arbol((0, "descuentos/"), (1, "Cargo.toml"), (1, "src/"), (2, "lib.rs"), (1, "tests/"), (2, "tienda.rs")),
  [
    - `src/lib.rs`: la función y sus tests, en `mod tests`.
    - `tests/tienda.rs`: tests de integración. La carpeta `tests/` va junto a `src/`, y cada archivo es un _crate_ aparte.
  ],
)

#en-archivo("tests/tienda.rs")[```rust
use descuentos::con_descuento;

#[test]
fn rebajas_de_enero() {
    let precio = con_descuento(2000, 50);
    assert_eq!(precio, 1000);
}
```]

Usa la librería por su nombre, igual que un `main.rs`, y solo ve lo que lleva `pub`. Aquí no hace falta `#[cfg(test)]`: Cargo solo compila la carpeta `tests/` al probar.

== Ejemplos que se prueban solos

Los comentarios de documentación (`///`) explican qué hace una función, y `cargo doc` los convierte en una página web. Si dentro pones un ejemplo entre tres comillas invertidas, `cargo test` también lo ejecuta:

#en-archivo("src/lib.rs")[````rust
/// Aplica un descuento a un precio en céntimos.
///
/// ```
/// let precio = descuentos::con_descuento(1000, 20);
/// assert_eq!(precio, 800);
/// ```
pub fn con_descuento(precio: u32, porcentaje: u32) -> u32 {
````]

Se llaman _doc tests_ (tests de documentación), y tienen una ventaja: el ejemplo de la documentación nunca se queda viejo. Si cambias la función y el ejemplo deja de valer, `cargo test` te avisa.

== Elegir qué tests ejecutar

`cargo test` ejecuta los tres tipos, uno detrás de otro: los de `mod tests`, los de `tests/` y los de la documentación. Con un nombre detrás, solo los que lo contienen:

```bash
cargo test veinte
```

#salida("running 1 test\ntest tests::veinte_por_ciento ... ok\n\ntest result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 2 filtered out", colores: ("5": oro-oscuro))

`2 filtered out`: los otros dos se saltaron. Ver lo que imprime un test, ejecutarlos de uno en uno o dejar alguno apartado está en la #ver-referencia(<ref-tests>).
