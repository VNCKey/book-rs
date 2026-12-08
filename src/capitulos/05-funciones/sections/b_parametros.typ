#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_08.typ": parametros

== Darle datos: parámetros

Una receta sin ingredientes sirve de poco. Los _parámetros_ son los datos que recibe una función. Se escriben dentro de los paréntesis, cada uno con su nombre y *su tipo*:

```rust
fn sumar(a: i32, b: i32) {
    println!("{} + {} = {}", a, b, a + b);
}

fn main() {
    sumar(5, 3);
    sumar(10, 20);
}
```

#salida("5 + 3 = 8\n10 + 20 = 30")

#parametros

Con las variables, Rust adivina el tipo; con los parámetros, no: hay que escribirlo siempre. Así, cualquiera que lea `fn sumar(a: i32, b: i32)` sabe qué tiene que darle, sin mirar el resto del código.

#error-comun[
  `this function takes 2 arguments but 1 argument was supplied`: la función pide dos valores y le diste uno (`sumar(5)`). Dale tantos como parámetros tiene, en el mismo orden.
]
