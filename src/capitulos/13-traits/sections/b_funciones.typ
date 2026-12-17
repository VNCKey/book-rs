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
