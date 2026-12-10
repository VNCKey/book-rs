#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_07.typ": bifurcacion

== Decidir con `if`

`if` hace una pregunta con un `bool`, como las comparaciones del capítulo anterior. Esa pregunta se llama _condición_. Si da `true`, se ejecuta el primer bloque; si da `false`, el del `else`:

#grid(columns: (1fr, 6.7cm), column-gutter: 14pt, align: horizon)[
```rust
let edad = 20;

if edad >= 18 {
    println!("Puedes votar");
} else {
    println!("Todavía no");
}
```
][
#bifurcacion
]

El `else` es opcional: sin él, si la respuesta es `false`, simplemente no pasa nada y el programa sigue.

#error-comun[
  `expected bool, found integer`: la condición tiene que dar `true` o `false`. Un número solo no vale: en vez de `if edad { … }`, escribe `if edad > 0 { … }`.
]

=== Más de dos caminos: `else if`

Para encadenar preguntas, usa `else if`. Rust se queda con *la primera* que dé `true`:

```rust
let nota = 7;

if nota >= 9 {
    println!("Excelente");
} else if nota >= 5 {
    println!("Aprobado");  // la primera que se cumple
} else {
    println!("Suspenso");
}
```

#salida("Aprobado")

Con `nota = 7`, la primera pregunta (`7 >= 9`) da `false`, la segunda (`7 >= 5`) da `true` y ahí se para: el resto ni se mira.

=== `if` también da un valor

Recuerda que casi todo en Rust es una expresión, algo que produce un valor. `if` también: puedes guardar su resultado en una variable.

```rust
let edad = 20;
let precio = if edad < 12 { 5 } else { 10 };

println!("Entrada: {} euros", precio);  // Entrada: 10 euros
```

Las dos ramas tienen que dar un valor *del mismo tipo*: Rust necesita saber de qué tipo es `precio` sin esperar a ver qué camino se toma.

#error-comun[
  #raw("`if` and `else` have incompatible types"): una rama da, por ejemplo, un número y la otra una letra (`if x > 0 { 1 } else { 'A' }`). Haz que las dos den el mismo tipo.
]

Para juntar varias condiciones en una sola pregunta se usan `&&`, `||` y `!`, que ya viste con los booleanos: `if edad >= 18 && tiene_licencia { … }`.
