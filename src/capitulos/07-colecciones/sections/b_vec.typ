#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_10.typ": vec-por-dentro, vec-crece, push-y-pop, match-option, slice-vec

== `Vec`: una lista que crece

Un `Vec` (de _vector_) es una lista de valores del mismo tipo, en orden. Empieza vacía y le vas añadiendo valores con `push`:

#resaltado("let mut tareas = Vec::new();\ntareas.push(\"estudiar\");\ntareas.push(\"cocinar\");\nprintln!(\"{:?}\", tareas);", (
  (line: 1, start: 18, end: 27, fill: rgb("#3d8ed9")),
  (line: 2, start: 7, end: 11, fill: rgb("#64d93d")),
  (line: 3, start: 7, end: 11, fill: rgb("#64d93d")),
))

#leyenda(
  (rgb("#3d8ed9"), "Vec::new()", [Crea un `Vec` vacío. Los `::` llaman a una función que pertenece al tipo `Vec`, igual que en `String::from`.]),
  (rgb("#64d93d"), ".push(…)", [Añade un valor al final. El punto llama a un _método_: una función que trabaja sobre ese valor, como `.len()`.]),
)

#salida("[\"estudiar\", \"cocinar\"]")

#block(breakable: false)[
Si ya sabes qué valores va a tener, escríbelos con `vec!`, que se parece a un array:

#resaltado("let notas = vec![7, 9, 5];", (
  (line: 1, start: 13, end: 16, fill: rgb("#3d8ed9")),
))
]

Su tipo se escribe `Vec<i32>` y se lee «vector de `i32`»: entre `< >` va el tipo de lo que guarda. `tareas` es un `Vec<&str>`, un vector de textos.

=== Por dentro

Un `Vec` es como un `String`, pero de cualquier tipo: en el stack, la misma ficha con `ptr`, `len` y `cap`; en el heap, los valores, uno detrás de otro.

#vec-por-dentro

=== Leer y cambiar

Cada valor tiene su posición, empezando en 0, como en los arrays. `len()` dice cuántos hay:

#resaltado("let mut notas = vec![7, 9, 5];\nprintln!(\"{} de {}\", notas[0], notas.len());   // 7 de 3\nnotas[1] = 10;                                 // cambia el 9 por un 10", (
  (line: 2, start: 27, end: 29, fill: rgb("#d742f5")),
  (line: 2, start: 37, end: 42, fill: rgb("#64d93d")),
  (line: 3, start: 6, end: 8, fill: rgb("#d742f5")),
))

Para añadir al final se usa `push`, y para quitar el último, `pop`. Las dos cambian el vector, así que necesita `mut`:

#push-y-pop

#error-comun[
  `index out of bounds: the len is 3 but the index is 10`: pediste `notas[10]` y solo hay 3 valores. Con un `Vec`, Rust no lo puede saber al compilar, porque el tamaño cambia: el programa se detiene con un #termino("panico")[pánico] al llegar a esa línea.
]

=== Leer sin riesgo: `get` y `Option`

Si no sabes si una posición existe, usa `get`. En lugar de detener el programa, te devuelve un #termino("option")[`Option`]: una caja que puede venir *llena* (`Some`, con el valor dentro) o *vacía* (`None`).

Para usar el valor, abres la caja con `match`:

```rust
let notas = vec![7, 9, 5];
match notas.get(10) {
    Some(nota) => println!("La nota es {}", nota),
    None => println!("No hay nota en esa posición"),
}
```

#match-option

#salida("No hay nota en esa posición")

`Some(nota)` abre la caja y le pone nombre a lo que hay dentro. Rust te obliga a escribir también el caso `None`: no puedes olvidarte de que el valor puede faltar. `pop` también devuelve un `Option`, porque el vector puede estar vacío. `Option` tiene mucho más, y lo verás a fondo con los enums.

=== Recorrer un vector

Con `for` recorres todos los valores. Pon `&` delante del vector para *prestarlo*:

```rust
let notas = vec![7, 9, 5];
let mut total = 0;
for nota in &notas {
    total += nota;
}
println!("Total: {}", total);   // Total: 21
```

Para cambiar cada valor mientras lo recorres, préstalo con `&mut` y usa `*`, como con cualquier préstamo para cambiar:

```rust
let mut notas = vec![7, 9, 5];
for nota in &mut notas {
    *nota += 1;                 // sube un punto cada nota
}
println!("{:?}", notas);        // [8, 10, 6]
```

#error-comun[
  #raw("borrow of moved value: `notas`"): escribiste `for nota in notas`, sin `&`. El `for` se queda con el vector (lo *mueve*), y después ya no puedes usarlo. Con `&notas`, solo lo toma prestado.
]

=== Pasar un vector a una función

Igual que con un `String`: `&Vec<i32>` para leerlo, `&mut Vec<i32>` para cambiarlo.

```rust
fn sumar(notas: &Vec<i32>) -> i32 {
    let mut total = 0;
    for nota in notas {
        total += nota;
    }
    total
}

fn agregar(notas: &mut Vec<i32>, nota: i32) {
    notas.push(nota);
}

fn main() {
    let mut notas = vec![7, 9, 5];
    agregar(&mut notas, 8);          // la presta para cambiarla
    println!("{}", sumar(&notas));   // la presta para leerla: 29
}
```

=== Trozos de un vector: _slices_

A veces solo necesitas una parte del vector. Con un rango puedes tomar prestado un trozo, sin copiar nada. Ese trozo se llama #termino("slice")[_slice_] (rebanada) y su tipo es `&[i32]`: «unos cuantos `i32` seguidos, prestados».

```rust
let notas = vec![7, 9, 5, 8];
let trozo = &notas[1..3];       // las posiciones 1 y 2
println!("{:?}", trozo);        // [9, 5]
```

Por dentro, un _slice_ es una ficha más pequeña que la del vector: solo guarda dónde empieza el trozo (`ptr`) y cuántos elementos tiene (`len`). No lleva `cap`, porque no puede crecer: los números siguen siendo del vector.

#slice-vec

Por eso, cuando una función solo va a leer, se escribe `&[i32]` en lugar de `&Vec<i32>`. Así sirve para un vector entero, para un trozo y también para un array:

```rust
fn sumar(notas: &[i32]) -> i32 {
    let mut total = 0;
    for nota in notas {
        total += nota;
    }
    total
}

fn main() {
    let notas = vec![7, 9, 5, 8];
    println!("{}", sumar(&notas));        // todo el vector: 29
    println!("{}", sumar(&notas[1..3]));  // solo el 9 y el 5: 14
    println!("{}", sumar(&[10, 20]));     // un array: 30
}
```

Si escribes `&Vec<i32>`, `cargo clippy` te lo recuerda: «writing `&Vec` instead of `&[_]`…», y te propone cambiarlo por `&[i32]`.

#error-comun[
  #raw("range end index 9 out of range for slice of length 4"): pediste `&notas[1..9]` y el vector solo tiene 4 números. Como con los corchetes, Rust no te deja salirte: el programa se detiene antes de leer memoria que no es suya.
]

=== Cuando no queda sitio

`cap` es cuánto cabe en el sitio reservado. Mientras `len` sea menor que `cap`, `push` usa el hueco libre. Cuando se llena, Rust busca un sitio más grande:

#vec-crece

Por eso `ptr` puede cambiar al crecer, y por eso Rust no te deja hacer `push` mientras alguien tiene prestado el vector: su préstamo apuntaría al sitio viejo, que ya no existe.

Más cosas que puedes hacer con un `Vec` (insertar en medio, ordenar, buscar, quitar repetidos…) están en la #ver-referencia(<ref-vec>).
