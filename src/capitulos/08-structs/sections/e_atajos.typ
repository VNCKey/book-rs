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

== Structs con campos sin nombre: _newtype_ <pat-newtype>

En 1999, la sonda Mars Climate Orbiter se perdió al llegar a Marte. Un programa daba el empuje de los motores en unidades inglesas y otro la leía como si fueran del sistema métrico. Los dos eran solo números, y nadie notó la diferencia.

Un struct puede tener campos sin nombre: se escriben entre paréntesis, como una tupla, y se leen con `.0`, `.1`… Con un solo campo sirven para darle a un número un tipo propio. Se llama _newtype_ (tipo nuevo), y es un #termino("patron-diseno")[_design pattern_ (patrón de diseño)]: una solución conocida, con nombre propio, a un problema que se repite.

```rust
struct Metros(f64);
struct Pies(f64);

fn subir_a(altura: Metros) {
    println!("Subiendo a {} metros", altura.0);
}
```

Por dentro, `Metros` y `Pies` son un `f64`, pero para Rust son tipos distintos. `subir_a` solo acepta metros:

#comparar(
  "subir_a(Metros(1200.0));\n// Subiendo a 1200 metros",
  "subir_a(Pies(3900.0));\n// error: no son Metros",
)

El error que costó una sonda aquí no compila: Rust avisa #raw("expected `Metros`, found `Pies`"). Y no cuesta nada: al compilar, `Metros` ocupa lo mismo y va igual de rápido que un `f64` suelto.

Hay más clases de structs (sin campos…) en la #ver-referencia(<ref-structs>).

#pruebalo[
  Crea un struct `Cancion` con su título y sus segundos. Dale un `new`, un método `minutos` que divida los segundos entre 60 (solo mira: `&self`) y otro, `alargar`, que le sume segundos (lo cambia: `&mut self`).
]

#ya-sabes[
  Un `struct` junta varios datos con nombre en un tipo nuevo. Sus campos se leen con un punto y cambian con `mut`. En `impl` van los métodos: `&self` mira, `&mut self` cambia y `self` se lo queda. Sin `self`, se llaman con `::`, como `Libro::new`. Con `#[derive(…)]`, Rust escribe código por ti, como el de imprimir. Y un struct de un solo campo sin nombre, como `Metros(f64)`, da a un número un tipo propio que no se puede confundir.
]

#v(1fr)

#camino-ferris([struct], [Campos], [impl], [self], [derive], [newtype])
