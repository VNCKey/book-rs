#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

= Variables y alcances

Un programa necesita recordar cosas: tu nombre, un puntaje, una temperatura. Para eso existen las *variables*: nombres que apuntan a un valor.

En Rust hay una regla que sorprende al principio: *por defecto, una variable no puede cambiar*. Se dice que es _inmutable_. No es una limitación, es una decisión de diseño.

#a-fondo[
  Esa disciplina ayuda a tener seguridad de memoria sin recolector de basura, evita _data races_ (choques entre hilos que tocan el mismo dato) y permite que el compilador optimice con más confianza.
]

== Variables con `let`

`let` crea una variable y le da un valor. Rust suele deducir el tipo por sí solo; también puedes escribirlo para dar claridad.

#comparar(
  "let saludo: &str = \"¡Hola, Rust!\";",
  "let saludo = \"Hola\";\nsaludo = \"Adiós\"; // ERROR",
)

#error-comun[
  `cannot assign twice to immutable variable`: no puedes asignar dos veces a una variable inmutable. Lo bueno: el compilador te sugiere la solución, que es `let mut`.
]

== Variables que cambian: `mut`

Si quieres que el valor pueda cambiar, añade `mut` (de _mutable_).

#comparar(
  "let mut y = 5;\ny = 20; // permitido",
  "let y = 5;\ny = 20; // no es mutable",
)

#en-simple[
  `mut` no te obliga a cambiar la variable: solo avisa que _puede_ cambiar. Así, quien lea tu código sabe dónde fijarse.
]

== Constantes y estáticos

Los dos guardan un valor que vive durante todo el programa y no cambia, pero no son lo mismo:

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    [], [`const`], [`static`],
    [Qué es], [Un valor fijo que se copia donde se usa], [Un valor con una dirección fija en memoria],
    [Se calcula], [Al compilar], [Al compilar],
    [Puede cambiar], [Nunca], [Solo con `static mut` y `unsafe`],
    [Tipo], [Siempre explícito], [Siempre explícito],
    [Nombre], [`MAYUSCULAS_CON_GUIONES`], [`MAYUSCULAS_CON_GUIONES`],
  ),
  caption: [`const` frente a `static`.],
  supplement: [Tabla],
)

```rust
const MAX_PUNTAJE: u32 = 100;
static MENSAJE: &str = "Hola desde memoria estática";
```

Para empezar, usa `const`. Los `static` aparecen cuando necesitas una dirección fija en memoria.

== Sombreado: _shadowing_

Puedes volver a usar `let` con el mismo nombre. No cambia la variable anterior: crea una nueva que la _tapa_.

#comparar(
  "let x = 5;\nlet x = x + 1; // x vale 6",
  "let x = 5;\nx = x + 1; // x no es mutable",
)

Sirve para transformar un dato paso a paso, incluso cambiando su tipo, sin perder la inmutabilidad:

```rust
let s = "   ";     // un texto (&str)
let s = s.len();   // ahora es un número (usize): 3
```

== Tipos: dejar que Rust deduzca

Rust deduce el tipo a partir del valor, pero no adivina. Puedes anotarlo cuando quieras más claridad:

```rust
let n = 42;              // Rust deduce un entero (i32)
let f = 3.14;            // un decimal (f64)
let edad: u8 = 24;       // tú lo indicas
let temperatura: f32 = 24.5;
```

== Cómo nombrar las cosas

Rust distingue mayúsculas de minúsculas y tiene convenciones que casi todos siguen:

#figure(
  table(
    columns: (1fr, 1fr, 1fr),
    [Qué es], [Estilo], [Ejemplo],
    [Variables y funciones], [`snake_case`], [`numero_entero`],
    [Constantes], [`SCREAMING_SNAKE_CASE`], [`MAX_PUNTAJE`],
    [Tipos y estructuras], [`PascalCase`], [`MiEstructura`],
  ),
  caption: [Convenciones oficiales de nombres.],
  supplement: [Tabla],
)

`numeroEntero` también funciona, pero no es el estilo habitual y el compilador te lo advertirá.

== Mostrar datos con `println!`

`println!` imprime una línea en la terminal. Los `{}` son huecos donde Rust inserta valores:

```rust
let x = 10;
println!("x vale {}", x);   // x vale 10
```

Con ese mismo mecanismo se puede dar formato a casi todo:

#figure(
  table(
    columns: (auto, auto, auto),
    [Quiero…], [Escribo], [Resultado],
    [Varios valores, en orden], [`println!("{} + {} = {}", 3, 4, 3 + 4)`], [`3 + 4 = 7`],
    [Repetir por posición], [`println!("{0} ama a {1}, y {1} ama a {0}", "Juan", "Ana")`], [`Juan ama a Ana, y Ana ama a Juan`],
    [Usar nombres], [`println!("{nombre} tiene {edad} años", nombre = "Luis", edad = 25)`], [`Luis tiene 25 años`],
    [Alinear a la derecha], [`println!("[{:>6}]", 42)`], [`[    42]`],
    [Alinear a la izquierda], [`println!("[{:<6}]", 42)`], [`[42    ]`],
    [Centrar con relleno], [`println!("[{:*^6}]", 42)`], [`[**42**]`],
    [Dos decimales], [`println!("{:.2}", 3.141592)`], [`3.14`],
    [Ancho y decimales], [`println!("[{:>8.3}]", 3.141592)`], [`[   3.142]`],
    [Recortar un texto], [`println!("{:.5}", "RustLang")`], [`RustL`],
    [Ver el valor tal cual (_debug_)], [`println!("{:?}", "Hola")`], [`"Hola"`],
  ),
  caption: [Formatos más usados de `println!`.],
  supplement: [Tabla],
)

== Comentarios

Un comentario es texto que el compilador ignora: sirve para explicar el código a quien lo lea (o a ti dentro de un mes).

#figure(
  table(
    columns: (auto, auto, 1fr),
    [Tipo], [Se escribe], [Para qué],
    [De línea], [`// texto`], [Notas cortas o desactivar una línea],
    [De bloque], [`/* texto */`], [Varias líneas seguidas],
    [De documentación], [`/// texto`], [Describir una función; `cargo doc` los convierte en una página web],
    [De módulo], [`//! texto`], [Describir un archivo o módulo entero],
  ),
  caption: [Los cuatro comentarios de Rust.],
  supplement: [Tabla],
)

```rust
// Esto es un comentario
let x = 10; // también puede ir al final de una línea
```

== Bloques y alcances

Un *bloque* es lo que va entre llaves `{ }`. El *alcance* (_scope_) es hasta dónde vive una variable: al salir del bloque donde nació, desaparece sola.

#en-archivo("src/main.rs")[```rust
fn main() {
    let numero = 5;
    println!("Principal: numero = {}", numero);

    {
        let numero = 20; // tapa al anterior, solo aquí dentro
        println!("Dentro del bloque: numero = {}", numero);
    }

    println!("Fuera del bloque: numero = {}", numero);
}
```]

Al ejecutarlo verás:

#salida("Principal: numero = 5\nDentro del bloque: numero = 20\nFuera del bloque: numero = 5")

Dentro del bloque hay otro `numero` que vale 20. Al cerrar la llave, ese desaparece y vuelve a verse el original. Así puedes reutilizar nombres sin conflictos y Rust libera la memoria en el momento justo.

== Declaraciones y expresiones

Rust distingue dos cosas:

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    [], [Declaración], [Expresión],
    [Qué hace], [Ejecuta una acción], [Produce un valor],
    [`;` al final], [Sí], [No: si lo pones, deja de dar valor],
    [Ejemplo], [`let x = 5;`], [`5 + 2`, o un bloque `{ ... }`],
  ),
  caption: [Declaraciones frente a expresiones.],
  supplement: [Tabla],
)

Casi todo en Rust es una expresión, y eso tiene un efecto curioso: un bloque también devuelve un valor, el de su última línea sin `;`.

```rust
let a = 5 + 2;     // una expresión: vale 7
let b = {          // un bloque también lo es
    let c = 2;
    let d = 3;
    c + d          // sin ";": es el valor del bloque (5)
};
```

En cambio, `let` no devuelve valor, así que esto no se puede:

```rust
let y = (let x = 5); // ERROR
```

#error-comun[
  `expected expression, found let statement`: el compilador esperaba un valor y encontró una declaración.
]

#pruebalo[
  Crea con `cargo new` un proyecto nuevo. Declara `let mut contador = 0;`, súmale 1 con `contador = contador + 1;` e imprímelo con `println!("{}", contador);`. Después quita el `mut` y mira el error.
]

#ya-sabes[
  Las variables se crean con `let` y son inmutables salvo que uses `mut`. Con `let` otra vez puedes _taparlas_. `const` y `static` guardan valores fijos. Los bloques `{ }` limitan hasta dónde vive cada variable, y casi todo lo que escribes es una expresión que produce un valor.
]
