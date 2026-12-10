#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_08.typ": ida-y-vuelta, salir-antes
#import "/src/figuras/capitulo_01.typ": camino-ferris

== Recibir un resultado: devolver un valor

Una función también puede *devolver* algo, como la cocina devuelve el plato. Después de los paréntesis se escribe `->` y el tipo de lo que devuelve. El valor que sale es la última línea del bloque, *sin punto y coma*:

```rust
fn cuadrado(x: i32) -> i32 {
    x * x
}

fn main() {
    let resultado = cuadrado(4);
    println!("{}", resultado);                  // 16
    println!("{}", cuadrado(3) + cuadrado(4));  // 25
}
```

#ida-y-vuelta

Es la misma idea de antes: una línea sin `;` es una expresión, que produce un valor. Con `;` se convierte en una declaración, que no produce nada.

#error-comun[
  #raw("expected `i32`, found `()`"): pusiste `;` al final de la última línea (`x * x;`), así que la función no devuelve nada. Rust incluso te lo dice: `remove this semicolon to return this value` (quita este punto y coma para devolver este valor).
]

=== Salir antes: `return`

A veces sabes la respuesta antes de llegar al final. `return` devuelve un valor y sale de la función en ese momento:

#grid(columns: (1fr, 6.7cm), column-gutter: 14pt, align: horizon)[
```rust
fn limitar(nota: i32) -> i32 {
    if nota > 10 {
        return 10;  // sale aquí
    }
    nota
}
```
][
#salir-antes
]

`limitar(12)` da `10` y `limitar(7)` da `7`. Para la última línea no hace falta `return`: lo normal en Rust es dejarla sin `;`.

=== Devolver varios valores: una tupla

#block(breakable: false)[
Una función devuelve un solo valor, pero ese valor puede ser una tupla. Y se desestructura igual:

```rust
fn calcular(a: i32, b: i32) -> (i32, i32) {
    (a + b, a * b)
}

fn main() {
    let (suma, producto) = calcular(4, 5);
    println!("Suma: {}, producto: {}", suma, producto);
}
```

#salida("Suma: 9, producto: 20")
]

=== Las funciones que no devuelven nada

`saludar` no tiene `->`. En realidad sí devuelve algo: `()`, que se llama _unit_ (la tupla vacía) y significa «nada». Lo puedes comprobar:

```rust
let nada = saludar();
println!("{:?}", nada);     // ()
```

No lo usarás casi nunca, pero así entenderás el `()` cuando aparezca en un mensaje de error, como el del punto y coma de más.

#pruebalo[
  Escribe una función `es_par(n: i32) -> bool` que devuelva `true` si `n` es par (pista: `n % 2 == 0`). Llámala desde `main` con varios números dentro de un `for`.
]

#ya-sabes[
  Una función se define con `fn` y se llama con su nombre y paréntesis. Sus parámetros siempre llevan tipo. Con `-> Tipo` devuelve un valor: la última línea sin `;`, o antes con `return`. Para devolver varios, una tupla. Sin `->`, devuelve `()`.
]

#v(1fr)

#camino-ferris([fn], [Parámetros], [Devolver], [return], [Varios valores])
