#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_16.typ": puerta

== Funciones que aceptan cualquier tipo con el trait

Esta función imprime el área de *cualquier* tipo que cumpla `Area`:

```rust
fn informe(figura: &impl Area) {
    println!("Área: {}", figura.area());
}
```

`&impl Area` se lee «una referencia a algo que cumple `Area`». Dentro, la función solo sabe eso de `figura`, y por eso solo puede usar `area`. Sirve para los dos:

```rust
informe(&circulo);
informe(&rectangulo);
```

#salida("Área: 12.56\nÁrea: 12")

Si le pasas un tipo que no cumple `Area`, como un struct `Triangulo` sin su `impl`, no compila. El compilador lo comprueba *antes* de que el programa funcione:

#puerta

#error-comun[
  #raw("the trait bound `Triangulo: Area` is not satisfied"): `Triangulo` no tiene `impl Area`. Rust te dice qué tipos sí lo cumplen: #raw("the trait `Area` is implemented for `Circulo`").
]

=== Es un genérico con condición

`&impl Area` es un atajo. Esta es la forma larga, la de los genéricos, y hace lo mismo:

```rust
fn informe<T: Area>(figura: &T) {
    println!("Área: {}", figura.area());
}
```

`T: Area` es una condición sobre el hueco: «`T` puede ser cualquier tipo que cumpla `Area`». Es lo mismo que `T: PartialOrd` en `mayor`. Usa la forma corta cuando puedas; la larga sirve, por ejemplo, para pedir que dos parámetros sean del *mismo* tipo (`a: &T, b: &T`).

Para pedir varios _traits_ a la vez, se unen con `+`: `T: Area + Debug` es «cumple `Area` y también `Debug`».

== Funciones que reciben un _closure_: `Fn` <pat-strategy>

A `map` y `filter` les das un _closure_. Tus funciones también pueden recibir uno. Hace falta decir qué tipo tiene, y ese tipo es un _trait_: `Fn`.

```rust
fn cambiar(notas: &[i32], regla: impl Fn(i32) -> i32) -> Vec<i32> {
    let mut nuevas = Vec::new();
    for nota in notas {
        nuevas.push(regla(*nota));
    }
    nuevas
}
```

`impl Fn(i32) -> i32` se lee «cualquier cosa que se pueda llamar con un `i32` y devuelva otro `i32`». Dentro, `regla` se usa como una función más. `cambiar` recorre las notas; *qué hacer con cada una* lo decides al llamarla:

```rust
let notas = [7, 4, 9];
let extra = 1;

println!("{:?}", cambiar(&notas, |n| n + extra));
println!("{:?}", cambiar(&notas, |n| if n < 5 { 5 } else { n }));
```

#salida("[8, 5, 10]\n[7, 5, 9]")

La primera regla suma un punto a todos; la segunda sube a 5 a quien no llegó. También vale una función con nombre: si tienes `fn doble(nota: i32) -> i32`, escribe `cambiar(&notas, doble)`, sin paréntesis, porque no la llamas tú: se la das.

Dejar que quien llama elija una parte del trabajo es un patrón de diseño, _Strategy_ (estrategia). `map`, `filter` y `cambiar` lo siguen.

Hay tres _traits_ de esta familia, según lo que el _closure_ hace con las variables que tiene alrededor:

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Trait], [Qué hace con lo de alrededor], [Se llama],
    [`Fn`], [Solo lo lee], [las veces que quieras],
    [`FnMut`], [Lo cambia, por ejemplo una cuenta], [las veces que quieras],
    [`FnOnce`], [Se lo puede quedar], [una sola vez],
  ),
  caption: [Los tres _traits_ de los _closures_.],
  supplement: [Tabla],
)

Empieza por `Fn`. Si tu _closure_ necesita cambiar algo, el compilador te lo dice: #raw("change this to accept `FnMut` instead of `Fn`").
