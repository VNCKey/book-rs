#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Tests que inventan los datos: _proptest_

Los tests de antes prueban los casos que se te ocurren: 1000 céntimos con un 20~%, un descuento de 150~%. Pero los fallos suelen esconderse justo en los casos que no se te ocurrieron.

Un #termino("proptest")[test de propiedades] (_property-based test_) no comprueba un resultado concreto, sino una regla que tiene que cumplirse *siempre*. Para `con_descuento`, una regla obvia: el precio con descuento nunca es mayor que el precio. La librería _proptest_ inventa cientos de casos al azar y busca uno que rompa la regla. Como solo sirve para los tests, se añade con `--dev`:

```bash
cargo add --dev proptest
```

El test va dentro de `proptest!`. En vez de valores, se escribe de dónde salen: `precio` puede ser cualquier `u32`, y `porcentaje`, cualquiera del 0 al 100:

```rust
use proptest::prelude::*;

proptest! {
    #[test]
    fn nunca_sube(precio: u32, porcentaje in 0..=100u32) {
        prop_assert!(con_descuento(precio, porcentaje) <= precio);
    }
}
```

`prop_assert!` es el `assert!` de _proptest_. Ejecutas `cargo test` y… falla:

#salida("attempt to multiply with overflow\nminimal failing input: precio = 79536432, porcentaje = 54", colores: ("1": rgb("#e05353"), "2": oro-oscuro))

`precio * porcentaje` no cabe en un `u32` cuando el precio es muy grande (con un 54~%, desde unos 795~000 €). En modo `dev`, Rust se detiene en vez de dar un resultado falso. Ningún test escrito a mano lo había visto.

Cuando encuentra un fallo, _proptest_ busca el caso más sencillo que sigue fallando, para que sea fácil de entender (_shrinking_, encoger). Los números cambian en cada ejecución porque son al azar, y _proptest_ guarda los que fallaron en la carpeta `proptest-regressions/` para volver a probarlos la próxima vez.

El arreglo: hacer la multiplicación con `u64`, que tiene sitio de sobra. `u64::from` convierte sin perder nada, y `as u32` vuelve a `u32` al final; ahí la rebaja siempre cabe, porque nunca es mayor que el precio:

#en-archivo("src/lib.rs")[```rust
let rebaja = u64::from(precio) * u64::from(porcentaje) / 100;
precio - rebaja as u32
```]

Ahora `nunca_sube` pasa con todos los casos que invente.

=== _Fuzzing_: datos basura a propósito

El _fuzzing_ (de _fuzz_, pelusa, ruido) lleva la idea más lejos: un programa le da a tu función millones de entradas casi al azar, durante minutos u horas, y va guardando las que la hacen caer. Aprende de lo que pasa dentro: si una entrada llega a una parte nueva del código, la usa para fabricar las siguientes. Así encuentra entradas rarísimas que ningún humano escribiría.

Se usa sobre todo con código que lee datos de fuera: archivos, mensajes de la red, textos que escribe la gente. En Rust se hace con la herramienta `cargo-fuzz`, que necesita la versión _nightly_ (la de cada noche) de Rust. Muchos fallos de seguridad en programas famosos se han encontrado así.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    [Tipo de test], [Quién elige los datos], [Para qué],
    [Unitario (`#[test]`)], [Tú, unos pocos], [Comprobar casos concretos],
    [De propiedades (_proptest_)], [La librería, cientos al azar], [Comprobar una regla que vale siempre],
    [_Fuzzing_ (`cargo-fuzz`)], [La herramienta, millones, aprendiendo], [Encontrar entradas que hacen caer el programa],
  ),
  caption: [Tres formas de probar, de menos a más datos.],
  supplement: [Tabla],
)
