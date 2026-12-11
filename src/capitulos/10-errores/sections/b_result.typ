#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_13.typ": cajas-result, convertir

== Errores con solución: `Result`

Cuando una función puede fallar, no devuelve el valor directamente: devuelve un #termino("result")[`Result`] (resultado). Es un enum que ya viene hecho, con dos variantes:

#block(breakable: false)[
#resaltado(```rust
enum Result<T, E> {
    Ok(T),
    Err(E),
}
```.text, (
  (line: 2, start: 5, end: 9, fill: rgb("#3d8ed9")),
  (line: 3, start: 5, end: 10, fill: rgb("#d742f5")),
))

#leyenda(
  (rgb("#3d8ed9"), "Ok(T)", [*Salió bien*: lleva dentro el resultado.]),
  (rgb("#d742f5"), "Err(E)", [*Salió mal*: lleva dentro el error.]),
)
]

`T` y `E` son *huecos para un tipo*: `T`, el del resultado, y `E`, el del error. Por ejemplo, un `Result<u32, String>` lleva un `u32` si sale bien y un `String` si sale mal:

#cajas-result

=== Usar un `Result`

El método `parse` convierte un texto en otro tipo. Puede fallar, porque no todos los textos son números, así que devuelve un `Result`. Con `match` decides qué hacer en cada caso:

```rust
let texto = "hola";

match texto.parse::<u32>() {
    Ok(edad) => println!("Tienes {} años", edad),
    Err(error) => println!("Eso no es un número: {}", error),
}
```

Entre `::<` y `>` va el tipo que quieres: aquí, un `u32`. Como `"hola"` no es un número, sale por `Err`:

#convertir

#salida("Eso no es un número: invalid digit found in string")

El programa no se detiene: avisa y sigue. Dentro de `error` está el motivo, que Rust da en inglés: «hay un carácter que no es un dígito».

#error-comun[
  #raw("expected `u32`, found `Result<u32, ParseIntError>`"): usaste lo que devuelve `parse` como si ya fuera un número. Antes tienes que sacarlo del `Result`.
]

=== Devolver un `Result`

Tus funciones también pueden avisar de que algo salió mal. Esta reparte una cuenta entre varias personas:

```rust
fn repartir(total: u32, personas: u32) -> Result<u32, String> {
    if personas == 0 {
        return Err(String::from("no hay nadie para pagar"));
    }
    Ok(total / personas)
}
```

Si no hay nadie, devuelve un `Err` con el motivo. Si hay alguien, un `Ok` con lo que paga cada uno. Quien la llama decide qué hacer:

```rust
match repartir(30, 0) {
    Ok(parte) => println!("Cada persona paga {} €", parte),
    Err(error) => println!("Error: {}", error),
}
```

#salida("Error: no hay nadie para pagar")
