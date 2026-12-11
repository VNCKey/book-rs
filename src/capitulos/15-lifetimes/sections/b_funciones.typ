#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_18.typ": vida-a

== Cuando Rust no puede adivinar: `'a`

Esta función recibe dos textos prestados y devuelve el más largo. Parece correcta, pero no compila:

```rust
fn mas_largo(a: &str, b: &str) -> &str {
    if a.len() > b.len() { a } else { b }
}
```

#error-comun[
  #raw("missing lifetime specifier"). La ayuda de Rust lo explica: \
  #raw("the signature does not say whether it is borrowed from `a` or `b`") \
  La firma no dice si el resultado se presta de `a` o de `b`.
]

Rust comprueba cada función mirando solo su firma, la primera línea. El resultado es un préstamo, pero ¿de quién? De `a` o de `b`, según la longitud, y eso no se sabe hasta que el programa funciona. Sin saberlo, Rust no puede comprobar que el resultado no viva más que su dueño.

Se lo dices tú, con un _lifetime_ con nombre:

```rust
fn mas_largo<'a>(a: &'a str, b: &'a str) -> &'a str {
    if a.len() > b.len() { a } else { b }
}
```

- `<'a>` anuncia un nombre de vida, como `<T>` anunciaba un tipo. Empieza con `'` y suele ser una letra: `'a`, `'b`…
- `&'a str` es un texto prestado que vive, al menos, `'a`.

Juntos dicen: «`a` y `b` viven, al menos, `'a`, y el resultado también». Así que `'a` es lo que viven *los dos a la vez*: la vida del más corto. El resultado solo vale mientras vivan los dos.

`'a` no cambia cuánto vive nada. Solo *describe* la relación, para que Rust pueda comprobar cada llamada. Por ejemplo, esta:

#vida-a

#error-comun[
  #raw("`corto` does not live long enough"): `resultado` puede ser un préstamo de `corto`, y se usa después de que `corto` se borre. Rust no sabe cuál de los dos devolverá, así que exige que valgan los dos.
]

Con el `println!` dentro de las llaves, compila e imprime `ferrocarril`.
