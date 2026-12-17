#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_19.typ": comprobar

== Tu primer test

Los tests se escriben casi siempre en una librería. Crea una con Cargo:

```bash
cargo new --lib descuentos
```

Cargo ya deja un test de ejemplo en `src/lib.rs`. Bórralo y escribe esta función, que aplica un descuento a un precio en céntimos (así no hay decimales que redondear):

#en-archivo("src/lib.rs")[```rust
pub fn con_descuento(precio: u32, porcentaje: u32) -> u32 {
    precio - precio * porcentaje / 100
}
```]

Un 20 % de 1000 céntimos son 200, así que `con_descuento(1000, 20)` tiene que dar `800`. Este test lo comprueba. Va en el mismo archivo, debajo:

#resaltado(```rust
#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn veinte_por_ciento() {
        assert_eq!(con_descuento(1000, 20), 800);
    }
}
```.text, (
  (line: 1, start: 1, end: 12, fill: rgb("#3d8ed9")),
  (line: 3, start: 5, end: 17, fill: oro-oscuro),
  (line: 5, start: 5, end: 11, fill: rgb("#d742f5")),
  (line: 7, start: 9, end: 18, fill: rust-orange),
))

#leyenda(
  (rgb("#3d8ed9"), "#[cfg(test)]", [Un atributo, como `#[derive]`: «compila el módulo de abajo *solo al probar*». Con `cargo build` no entra en tu programa.]),
  (oro-oscuro, "use super::*;", [Trae *todo* (`*`) lo del módulo de arriba (`super`), para usar `con_descuento` sin escribir su ruta.]),
  (rgb("#d742f5"), "#[test]", [Marca la función como test: `cargo test` la ejecutará.]),
  (rust-orange, "assert_eq!", [Compara dos valores. Si son iguales, sigue; si no, el test falla.]),
)

Un test es una función normal, sin parámetros ni resultado. Su nombre dice qué comprueba: `veinte_por_ciento`. Ahora ejecútalo:

```bash
cargo test
```

#salida("running 1 test\ntest tests::veinte_por_ciento ... ok\n\ntest result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out", colores: ("2": rgb("#53e055"), "4": rgb("#53e055")))

`ok`: la función dio `800`, como esperabas. Cargo escribe más líneas (lo que compila y otras pruebas que verás enseguida); estas son las que importan.

#error-comun[
  #raw("warning: function `veinte_por_ciento` is never used"): te faltó `#[test]` encima. Sin él es una función más, y `cargo test` no la ejecuta.
]

== Cuando un test falla

Supón que un día alguien «simplifica» la función y escribe `precio - porcentaje`. Compila sin problema, porque los tipos encajan. Pero el test lo pilla:

#salida("test tests::veinte_por_ciento ... FAILED\n\nthread 'tests::veinte_por_ciento' panicked at src/lib.rs:11:9:\nassertion `left == right` failed\n  left: 980\n right: 800", colores: ("1": rgb("#e05353"), "5": azul, "6": oro-oscuro))

Un test que falla es un #termino("panico")[pánico] dentro del test: el mensaje dice dónde (`src/lib.rs`, línea 11) y qué no cuadró. `left` es el primer valor de `assert_eq!`, lo que dio la función, y `right` el segundo, lo que esperabas:

#comprobar

Con eso ya sabes por dónde buscar: 1000 menos 20 da 980. Un test que falla no es una mala noticia: es un error que encontraste tú, antes que quien usa tu programa.

=== Otras formas de comprobar

`assert_eq!` es la que más usarás, pero hay dos más:

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [El test falla si…],
    [```rs assert_eq!(a, b)```], [`a` y `b` no son iguales],
    [```rs assert_ne!(a, b)```], [`a` y `b` son iguales (_not equal_: tienen que ser distintos)],
    [```rs assert!(condicion)```], [la condición da `false`],
  ),
  caption: [Las tres comprobaciones.],
  supplement: [Tabla],
)

```rust
#[test]
fn nunca_sube_el_precio() {
    let precio = con_descuento(1000, 5);
    assert!(precio <= 1000, "el precio subió: {}", precio);
}
```

Después de la condición puedes añadir un mensaje, con los mismos `{}` de `println!`. Si el test falla, lo verás en la salida y sabrás qué pasó sin abrir el código.
