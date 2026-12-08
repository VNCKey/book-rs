#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_08.typ": anatomia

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

#anatomia

Es la misma idea del capítulo 5: una línea sin `;` es una expresión, que produce un valor. Con `;` se convierte en una declaración, que no produce nada.

#error-comun[
  `` mismatched types: expected `i32`, found `()` ``: pusiste `;` al final de la última línea (`x * x;`), así que la función no devuelve nada. Rust incluso te lo dice: `remove this semicolon`.
]

=== Salir antes: `return`

A veces sabes la respuesta antes de llegar al final. `return` devuelve un valor y sale de la función en ese momento:

```rust
fn limitar(nota: i32) -> i32 {
    if nota > 10 {
        return 10;      // sale aquí; el resto no se ejecuta
    }
    nota
}
```

`limitar(12)` da `10` y `limitar(7)` da `7`. Para la última línea no hace falta `return`: lo normal en Rust es dejarla sin `;`.

=== Devolver varios valores: una tupla

Una función devuelve un solo valor, pero ese valor puede ser una tupla, como las del capítulo 6. Y se desestructura igual:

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

=== Las funciones que no devuelven nada

`saludar` no tiene `->`. En realidad sí devuelve algo: `()`, la _tupla vacía_, que significa «nada». Lo puedes comprobar:

```rust
let nada = saludar();
println!("{:?}", nada);     // ()
```

No lo usarás casi nunca, pero así entenderás el `()` cuando aparezca en un mensaje de error, como el de la caja de arriba.

#pruebalo[
  Escribe una función `es_par(n: i32) -> bool` que devuelva `true` si `n` es par (pista: `n % 2 == 0`). Llámala desde `main` con varios números dentro de un `for`.
]

#ya-sabes[
  Una función se define con `fn` y se llama con su nombre y paréntesis. Sus parámetros siempre llevan tipo. Con `-> Tipo` devuelve un valor: la última línea sin `;`, o antes con `return`. Para devolver varios, una tupla. Sin `->`, devuelve `()`.
]
