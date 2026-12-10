#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_06.typ": desestructurar

== Tuplas: tipos distintos

Una tupla se escribe entre paréntesis, con los valores separados por comas. Cada uno puede ser de un tipo distinto:

```rust
let jugador = (25, 'A', true);
let jugador: (i32, char, bool) = (25, 'A', true);  // con el tipo
```

=== Leer un valor

Cada valor se lee con un punto y su posición. Se empieza a contar desde 0:

```rust
println!("{}", jugador.0);  // 25
println!("{}", jugador.1);  // A
println!("{}", jugador.2);  // true
```

#block(breakable: false)[
Para ver la tupla entera, usa `{:?}` en lugar de `{}`:

```rust
println!("{:?}", jugador);  // (25, 'A', true)
```
]

`{:?}` muestra el valor tal cual, con paréntesis y comillas. Con los arrays también se usa.

#error-comun[
  `(i32, char, bool) doesn't implement std::fmt::Display`: usaste `{}` con una tupla o un array. Cambia `{}` por `{:?}`.
]

=== Sacar los valores a variables

También puedes repartir la tupla en variables de una vez. A esto se le llama _desestructurar_:

```rust
let (edad, letra, activo) = jugador;
```

#desestructurar

Si un valor no te interesa, pon `_` en su lugar:

```rust
let (_, letra, _) = jugador;  // solo letra = 'A'
```

=== Cambiar un valor

Como cualquier variable, la tupla necesita `mut` para cambiar:

```rust
let mut punto = (3, 7);
punto.0 = 10;
println!("{:?}", punto);  // (10, 7)
```

Puedes cambiar sus valores, pero no su forma: no puedes añadirle un cuarto valor ni cambiar un `i32` por un `char`.
