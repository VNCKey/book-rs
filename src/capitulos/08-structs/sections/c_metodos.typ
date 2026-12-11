#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_11.typ": metodo, mirar-self, piezas-impl, tres-self

== Métodos: lo que sabe hacer un struct

Hasta aquí el libro solo guarda datos. También puede *hacer* cosas.

Un _method_ (método) es una *función que pertenece a un tipo*. Para usarlo, escribes el valor, un punto y el nombre del método. Por ejemplo, `libro.es_reciente()` pregunta al libro si es reciente.

Para darle métodos a un struct se usa `impl` (de _implementation_, implementación). Es un bloque aparte, con el nombre del struct y unas llaves `{ }`. El `struct` dice *qué datos tiene* el libro; el `impl`, *qué sabe hacer*:

#piezas-impl

#resaltado(```rust
struct Libro {
}

impl Libro {
    fn es_reciente(&self) -> bool {
        self.año >= 2020
    }
}

fn main() {
    let libro = Libro {
    };
    println!("{}", libro.es_reciente());   // true
}
```.text, (
  (line: 8, start: 20, end: 24, fill: rgb("#3d8ed9")),
  (line: 9, start: 9, end: 17, fill: rgb("#d742f5")),
  (line: 19, start: 20, end: 24, fill: rgb("#3d8ed9")),
), ..oculto(2, 3, none), skips: ((2, 3), (12, 3)), skip-line: (
  oculto(2, 3, [los mismos campos]).named().skip-line,
  oculto(2, 3, [Domina Rust, Alex Villanueva, 2025], sangria: 4em).named().skip-line,
))

El método `es_reciente` se escribe como cualquier función. Lo nuevo es `self`:

#leyenda(
  (rgb("#3d8ed9"), "&self", [*El libro* con el que llamas al método: aquí, `libro`. El `&` indica que lo toma prestado: lo mira y no se lo queda.]),
  (rgb("#d742f5"), "self.año", [*El año* de ese libro. Igual podrías usar `self.titulo` o `self.autor`.]),
)

=== Qué es `self`

`self` (en inglés, «uno mismo») es el *primer parámetro* de un método: *la instancia con la que lo llamas*, la que pones antes del punto.

#mirar-self

Gracias a `self`, el método se escribe una sola vez y sirve para todos los libros. Por ejemplo, para estos dos:

#resaltado(```rust
fn main() {
    let libro1 = Libro {
        año: 2025,
    };
    let libro2 = Libro {
        año: 1605,
    };
    println!("{}", libro1.es_reciente());   // true
    println!("{}", libro2.es_reciente());   // false
}
```.text, (), ..oculto(3, 2, [título y autor], sangria: 4em), skips: ((3, 2), (6, 2)))

#metodo

Al llamar a `libro1.es_reciente()`, `self` es `libro1`, así que `self.año` es 2025. Los paréntesis van vacíos, porque el valor de `self` ya está antes del punto.

=== Tres formas de recibir `self`

Un método puede mirar el libro, cambiarlo o quedárselo. Con `&self` se lo prestas para mirar; con `&mut self`, para cambiarlo; y con `self` se lo das.

#tres-self

La primera ya la conoces: `es_reciente` usa `&self`. Estas son las otras dos:

#resaltado(```rust
impl Libro {
    fn cambiar_año(&mut self, nuevo: u32) {   // lo cambia
        self.año = nuevo;
    }

    fn vender(self) {                         // se lo queda
        println!("Vendido: {}", self.titulo);
    }
}

fn main() {
    let mut libro = Libro {
    };
    libro.cambiar_año(2026);
    println!("{}", libro.año);   // 2026
    libro.vender();              // Vendido: Domina Rust
    // aquí ya no puedes usar libro
}
```.text, (
  (line: 2, start: 21, end: 29, fill: rgb("#3d8ed9")),
  (line: 6, start: 15, end: 18, fill: rgb("#d742f5")),
), ..oculto(13, 3, [Domina Rust, Alex Villanueva, 2025], sangria: 4em))

- *`cambiar_año` cambia el libro*, así que el libro tiene que ser `mut`.
- *`vender` se queda el libro*: después, la variable `libro` ya no se puede usar.

Casi siempre usarás `&self`: si solo necesitas leer, no pidas más.

=== Crear libros con `new`

Escribir todos los campos cada vez que creas un libro cansa. Lo normal es tener una función que lo haga:

#resaltado(```rust
impl Libro {
    fn new(titulo: &str, autor: &str, año: u32) -> Self {
        Self {
            titulo: String::from(titulo),
            autor: String::from(autor),
            año,
        }
    }
}

fn main() {
    let libro = Libro::new("Domina Rust", "Alex Villanueva", 2025);
    println!("{}", libro.titulo);   // Domina Rust
}
```.text, (
  (line: 2, start: 53, end: 56, fill: rgb("#3d8ed9")),
  (line: 3, start: 9, end: 14, fill: rgb("#d742f5")),
))

Dos detalles:

- *No lleva `self`*, porque todavía no hay ningún libro. Por eso se llama con `::` y no con un punto. Es una _associated function_ (función asociada).
- *`año,` a secas es un atajo* de `año: año`. Sirve cuando el campo y la variable se llaman igual.

=== `Self`, con mayúscula

`Self` es *otro nombre para el struct*. Dentro de `impl Libro`, escribir `Self` es lo mismo que escribir `Libro`. En `new` aparece dos veces:

#leyenda(
  (rgb("#3d8ed9"), "-> Self", [*Lo que devuelve*: un `Libro`. Es igual que `-> Libro`.]),
  (rgb("#d742f5"), "Self { … }", [*Crea el libro*, campo por campo. Es igual que `Libro { … }`.]),
)

No lo confundas con `self`, en minúscula:

- *`Self` es el struct*: el molde, `Libro`.
- *`self` es un libro concreto*: el que pones antes del punto.
