#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_06.typ": fuera-de-rango

== Arrays: una fila de valores iguales

Un array se escribe entre corchetes. Todos sus valores son del mismo tipo:

```rust
let notas = [7, 9, 10, 8];
let notas: [i32; 4] = [7, 9, 10, 8];  // con el tipo
let ceros = [0; 5];                   // [0, 0, 0, 0, 0]: cinco veces 0
```

El tipo `[i32; 4]` se lee «cuatro `i32`»: primero qué hay dentro y después cuántos. Y `[0; 5]` es el atajo para repetir un valor.

=== Leer un valor

Cada valor se lee con su posición entre corchetes, también desde 0. Y `len()` te dice cuántos hay:

```rust
println!("{}", notas[0]);      // 7
println!("{}", notas[3]);      // 8
println!("{}", notas.len());   // 4
println!("{:?}", notas);       // [7, 9, 10, 8]
```

=== Cambiar un valor

Con `mut` puedes cambiar los valores, pero no el tamaño:

```rust
let mut puntos = [1, 2, 3, 4];
puntos[2] = 99;
println!("{:?}", puntos);  // [1, 2, 99, 4]
```

=== Salirse del array

#fuera-de-rango

Si Rust ve el error al compilar, no te deja seguir. Si solo se descubre mientras el programa corre (por ejemplo, porque la posición sale de una cuenta), el programa se detiene con un #termino("panico")[pánico] en lugar de leer memoria que no es suya. Es una de las formas en que Rust te protege.

#error-comun[
  `index out of bounds: the len is 4 but the index is 5`: pediste la posición 5 y el array solo tiene 4 valores (de 0 a 3). Recuerda que el último es `len() - 1`.
]

Mezclar tipos tampoco se puede: `[1, 'A', true]` no compila, porque un array es una fila de valores *iguales*. Para eso está la tupla.

Hay más cosas que se pueden hacer con tuplas y arrays (tomar solo el primero y el último, compararlos, arrays dentro de arrays…). Están en la #ver-referencia(<ref-compuestos>).

#pruebalo[
  Crea un array con las notas de tu última semana, imprime la primera y la última, y luego pide una posición que no existe para ver el error.
]

#ya-sabes[
  Rust tiene tipos para enteros (`i32`, `u8`…), decimales (`f64`), verdadero o falso (`bool`) y caracteres (`char`). Para guardar varios valores juntos, una tupla `( )` si son de tipos distintos y un array `[ ]` si son del mismo tipo. Los dos se leen desde la posición 0.
]
