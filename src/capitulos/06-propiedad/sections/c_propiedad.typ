#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_09.typ": copiar, mover, clonar, mover-a-funcion

== El dueño: las reglas de la propiedad

Rust sigue tres reglas, siempre:

+ Cada valor tiene un *dueño*: la variable que lo guarda.
+ Solo hay *un dueño a la vez*.
+ Cuando el dueño termina, el valor *se borra*.

¿Cuándo «termina» un dueño? Al acabar el bloque `{ }` donde se creó:

```rust
{
    let mensaje = String::from("temporal");   // mensaje es el dueño
    println!("{}", mensaje);
}   // aquí mensaje termina: Rust borra sus letras del heap
```

Esa es la limpieza automática: no escribiste nada para liberar la memoria. Rust vio, al compilar, que `mensaje` termina en esa `}`, y puso ahí la limpieza.

== Mover: cambiar de dueño

¿Qué pasa al hacer `let otro = nombre;` con un `String`? Por la regla 2, no puede haber dos dueños. Así que Rust *mueve* el valor: `otro` pasa a ser el dueño y `nombre` deja de servir.

```rust
let nombre = String::from("Ana");
let otro = nombre;          // el texto pasa a otro
println!("{}", nombre);     // error: nombre ya no tiene nada
```

¿Por qué tanta exigencia? Si `nombre` y `otro` fueran dueños de las mismas letras, al terminar los dos Rust las borraría *dos veces*. Ese error, borrar dos veces, tumba programas enteros en otros lenguajes. Rust lo hace imposible.

#mover

#error-comun[
  #raw("borrow of moved value: `nombre`"): usaste una variable después de mover su valor. Rust te dice dónde se movió (`value moved here`) y te sugiere una salida: `.clone()`.
]

=== Copiar: lo que viste hasta ahora

Con un `i32` no pasa nada de esto:

```rust
let edad = 25;
let copia = edad;
println!("{} {}", edad, copia);   // 25 25
```

Los tipos que viven enteros en el stack se *copian*: copiar 4 bytes es tan barato que Rust lo hace sin preguntar, y cada variable tiene su propio valor. Son los tipos simples: enteros, decimales, `bool`, `char`, y tuplas y arrays hechos de ellos. Por eso hasta ahora nunca habías visto un «valor movido».

#copiar

=== Clonar: copiar a propósito

Si de verdad quieres dos textos independientes, pídelo con `.clone()`. Rust copia las letras en otro sitio del heap y cada variable tiene su propio dueño:

```rust
let nombre = String::from("Ana");
let otro = nombre.clone();
println!("{} {}", nombre, otro);   // Ana Ana
```

#clonar

Clonar cuesta: hay que copiar cada letra. Por eso Rust nunca lo hace solo; tienes que escribirlo.

=== Pasar un valor a una función también lo mueve

Los parámetros de una función son variables nuevas. Pasarle un `String` a una función es como hacer `let texto = nombre;`: el valor se mueve a la función, y cuando la función termina, se borra.

```rust
fn mostrar(texto: String) {
    println!("{}", texto);
}   // aquí termina texto: se borra

fn main() {
    let nombre = String::from("Ana");
    mostrar(nombre);            // nombre se mueve a la función
    println!("{}", nombre);     // error: borrow of moved value
}
```

#mover-a-funcion

Clonar cada vez sería caro, y devolver el texto al final de cada función, incómodo. Para esto existen los préstamos.
