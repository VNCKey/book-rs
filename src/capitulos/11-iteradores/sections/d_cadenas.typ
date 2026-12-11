#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_14.typ": cadena

== Transformar y filtrar: `map` y `filter`

`map` cambia cada valor con un _closure_, y `collect` junta los resultados en un vector nuevo. Por ejemplo, para subir un punto cada nota:

```rust
let notas = vec![7, 4, 9, 5, 10];
let subidas: Vec<i32> = notas.iter().map(|n| n + 1).collect();
// subidas: [8, 5, 10, 6, 11]
```

`collect` puede juntar los valores en distintas colecciones, así que tienes que decirle cuál quieres: por eso `subidas` lleva su tipo, `Vec<i32>`.

`filter` se queda solo con los valores que cumplen una condición: su _closure_ devuelve `true` para quedarse con el valor y `false` para dejarlo fuera.

Los métodos se pueden encadenar, uno detrás de otro. Este código se queda con los aprobados y les sube un punto:

```rust
let notas = vec![7, 4, 9, 5, 10];
let resultado: Vec<i32> = notas
    .into_iter()
    .filter(|n| *n >= 5)
    .map(|n| n + 1)
    .collect();
```

Como ya no necesitamos `notas` después, el iterador se la queda con `into_iter()`. `filter` solo *mira* cada nota para decidir, así que la recibe prestada: `*n` es «el número al que apunta `n`».

#cadena

#salida("[8, 10, 6, 11]")

=== Un iterador no hace nada hasta que lo usas

`map` y `filter` no recorren nada: solo preparan el camino. El trabajo empieza cuando algo pide los valores, como `collect`, `for` o `sum`. Se dice que los iteradores son _lazy_ (perezosos).

Por eso cada nota pasa por toda la cadena antes de que empiece la siguiente, y no se crea ningún vector por el camino: solo el del final.

#error-comun[
  Si escribes `notas.iter().map(|n| n + 1);` y no usas el resultado, el `map` no hace nada y Rust te avisa: \
  #raw("unused `Map` that must be used") \
  #raw("note: iterators are lazy and do nothing unless consumed") \
  Añade `collect` (o un `for`) al final.
]

== Sacar un resultado

Otros métodos recorren el iterador y dan *un solo valor*:

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Escribes], [Qué da], [Con `[7, 4, 9, 5, 10]`],
    [```rs notas.iter().sum::<i32>()```], [La suma de todos], [`35`],
    [```rs notas.iter().count()```], [Cuántos hay], [`5`],
    [```rs notas.iter().max()```], [El mayor, en un `Option` (el vector puede estar vacío)], [`Some(10)`],
    [```rs notas.iter().min()```], [El menor, también en un `Option`], [`Some(4)`],
  ),
  caption: [Métodos que dan un solo valor.],
  supplement: [Tabla],
)

`sum` puede dar números de distintos tipos: `::<i32>` le dice cuál, como el tipo de `subidas` a `collect`.

#block(breakable: false)[
`find` busca el *primer* valor que cumple una condición. Como puede que no haya ninguno, devuelve un `Option`, que abres con `match` o `if let`:

```rust
let notas = vec![7, 4, 9, 5, 10];
if let Some(nota) = notas.into_iter().find(|n| *n > 8) {
    println!("La primera nota mayor que 8: {}", nota);
}
```

#salida("La primera nota mayor que 8: 9")
]

`find` deja de buscar en cuanto encuentra una: el 10 ni lo mira.
