#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_11.typ": mover-campos
#import "/src/figuras/capitulo_01.typ": camino-ferris

== Dos atajos con los campos

=== Completar con los campos de otro: `..`

Para crear un libro parecido a otro, escribe lo que cambia y pide el resto con `..`:

```rust
let segundo = Libro {
    titulo: String::from("Domina Rust II"),
    ..libro
};
```

`..libro` significa «los demás campos, sácalos de `libro`». Aquí son dos: `año`, que es un número y se *copia*, y `autor`, que es un `String` y se *mueve*.

#mover-campos

Por eso, después, `libro.titulo` y `libro.año` aún sirven, pero `libro.autor` ya no, ni tampoco `libro` entero. Si lo quieres intacto, clónalo: `..libro.clone()`.

=== Sacar los campos a variables

Puedes sacar todos los campos de una vez, cada uno a una variable con su nombre. Se llama _destructuring_ (desestructurar):

```rust
let Libro { titulo, autor, año } = segundo;
println!("{} - {} ({})", titulo, autor, año);
```

#salida("Domina Rust II - Alex Villanueva (2025)")

Hay más clases de structs (con campos sin nombre, sin campos…) en la #ver-referencia(<ref-structs>).

#pruebalo[
  Crea un struct `Cancion` con su título y sus segundos. Dale un `new`, un método `minutos` que divida los segundos entre 60 (solo mira: `&self`) y otro, `alargar`, que le sume segundos (lo cambia: `&mut self`).
]

#ya-sabes[
  Un `struct` junta varios datos con nombre en un tipo nuevo. Sus campos se leen con un punto y cambian con `mut`. En `impl` van los métodos: `&self` mira, `&mut self` cambia y `self` se lo queda. Sin `self`, se llaman con `::`, como `Libro::new`. Y con `#[derive(…)]`, Rust escribe código por ti, como el de imprimir.
]

#v(1fr)

#camino-ferris([struct], [Campos], [impl], [self], [new], [derive])
