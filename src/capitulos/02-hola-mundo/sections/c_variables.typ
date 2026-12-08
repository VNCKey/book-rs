#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

= Variables y alcances

Un programa necesita recordar cosas: tu nombre, un puntaje, una temperatura. Para eso existen las *variables*: nombres que apuntan a un valor.

En Rust hay una regla que sorprende al principio: *por defecto, una variable no puede cambiar*. Se dice que es _inmutable_. No es una limitación, es una decisión de diseño: si un dato no debe cambiar y lo cambias por error, el inspector (el compilador) te avisa antes de que el programa funcione.

== Variables con `let`

`let` crea una variable y le da un valor. Rust deduce solo qué tipo de dato es; también puedes escribirlo tú, como en `puntos: i32` (`i32` es un número entero; enseguida verás cómo leer estos nombres).

#comparar(
  "let edad = 25;\nlet puntos: i32 = 100;",
  "let edad = 25;\nedad = 26; // ERROR",
)

#error-comun[
  `cannot assign twice to immutable variable`: no puedes asignar dos veces a una variable inmutable. Lo bueno: el compilador te sugiere la solución, que es `let mut`.
]

== Variables que cambian: `mut`

Si quieres que el valor pueda cambiar, añade `mut` (de _mutable_).

#comparar(
  "let mut edad = 25;\nedad = 26; // permitido",
  "let edad = 25;\nedad = 26; // no es mutable",
)

#en-simple[
  `mut` no te obliga a cambiar la variable: solo avisa que _puede_ cambiar. Así, quien lea tu código sabe dónde fijarse.
]

== Tipos: dejar que Rust deduzca

Cada valor tiene un _tipo_: qué clase de dato es. Rust lo deduce a partir del valor, pero no adivina; puedes escribirlo tú cuando quieras más claridad:

```rust
let n = 42;              // Rust deduce un entero (i32)
let f = 3.14;            // un decimal (f64)
let edad: u8 = 24;       // tú lo indicas
let temperatura: f32 = 24.5;
```

Esos nombres raros se leen fácil: una letra y un número.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    [Letra], [Qué significa], [Ejemplo],
    [`i`], [Entero, puede ser negativo], [`i32`: -5, 0, 100],
    [`u`], [Entero, solo positivo], [`u8`: del 0 al 255],
    [`f`], [Número con decimales], [`f64`: 3.14],
  ),
  caption: [Cómo leer el nombre de un tipo numérico.],
  supplement: [Tabla],
)

El número dice cuántos bits ocupa: `u8` usa 8 bits, es decir, un byte, el mismo del capítulo 1. Por eso llega hasta 255. Los detalles, en el próximo capítulo.

== Constantes y estáticos

Los dos guardan un valor que vive durante todo el programa y no cambia, pero no son lo mismo:

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    [], [`const`], [`static`],
    [Qué es], [Un valor fijo que se copia en cada sitio donde se usa], [Un valor fijo guardado en un solo casillero de la memoria, con su dirección],
    [Se calcula], [Al compilar], [Al compilar],
    [Puede cambiar], [Nunca], [No (hay una excepción avanzada que verás más adelante)],
    [Tipo], [Siempre escrito], [Siempre escrito],
    [Nombre], [`MAYUSCULAS_CON_GUIONES`], [`MAYUSCULAS_CON_GUIONES`],
  ),
  caption: [`const` frente a `static`.],
  supplement: [Tabla],
)

```rust
const MAX_PUNTAJE: u32 = 100;  // se copia donde lo uses
static NIVELES: u32 = 10;      // vive en un solo lugar de la memoria
```

Para empezar, usa `const`. Los `static` aparecen cuando necesitas que un valor esté en un lugar fijo de la memoria.

== Sombreado: _shadowing_

Puedes volver a usar `let` con el mismo nombre. No cambia la variable anterior: crea una nueva que la _tapa_.

#comparar(
  "let x = 5;\nlet x = x + 1; // x vale 6",
  "let x = 5;\nx = x + 1; // x no es mutable",
)

Sirve para transformar un dato paso a paso sin usar `mut`:

```rust
let puntos = 10;
let puntos = puntos * 2;   // 20
let puntos = puntos + 5;   // 25
```

Cada `let` crea una variable nueva, así que hasta puede ser de otro tipo; lo verás cuando conozcas los tipos.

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
    [Varios valores, en orden], [```rs println!("{} + {} = {}", 3, 4, 3 + 4)```], [`3 + 4 = 7`],
    [Repetir por posición], [```rs println!("{0} ama a {1}, y {1} ama a {0}", "Juan", "Ana")```], [`Juan ama a Ana, y Ana ama a Juan`],
    [Usar nombres], [```rs println!("{nombre} tiene {edad} años", nombre = "Luis", edad = 25)```], [`Luis tiene 25 años`],
    [Alinear a la derecha], [```rs println!("[{:>6}]", 42)```], [`[    42]`],
    [Alinear a la izquierda], [```rs println!("[{:<6}]", 42)```], [`[42    ]`],
    [Centrar con relleno], [```rs println!("[{:*^6}]", 42)```], [`[**42**]`],
    [Dos decimales], [```rs println!("{:.2}", 3.141592)```], [`3.14`],
    [Ancho y decimales], [```rs println!("[{:>8.3}]", 3.141592)```], [`[   3.142]`],
    [Recortar un texto], [```rs println!("{:.5}", "RustLang")```], [`RustL`],
    [Ver el valor tal cual (_debug_)], [```rs println!("{:?}", "Hola")```], [`"Hola"`],
  ),
  caption: [Formatos más usados de `println!`.],
  supplement: [Tabla],
)

`println!` tiene hermanos que funcionan igual, con los mismos `{}`:

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Escribo], [Qué hace], [Ejemplo],
    [`println!`], [Imprime y salta a la línea siguiente], [```rs println!("Hola")```],
    [`print!`], [Imprime sin saltar de línea: lo siguiente sale a continuación], [```rs print!("Cargando...")```],
    [`eprintln!`], [Imprime un mensaje de error. Se ve igual en la terminal, pero va por otro canal, para que los errores no se mezclen con los resultados], [```rs eprintln!("Falta el archivo")```],
  ),
  caption: [La familia de `println!`.],
  supplement: [Tabla],
)

Hay dos más que verás más adelante: `format!`, que en lugar de mostrar el texto lo guarda (capítulo de colecciones, con los textos), y `panic!`, que detiene el programa a propósito (capítulo de errores). Todas están en la #ver-referencia(<ref-imprimir>).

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

Todo lo que escribes en Rust es una de estas dos cosas:

- Una *expresión* da un resultado, como una cuenta en la calculadora: `5 + 2` da `7`.
- Una *declaración* hace algo, pero no da ningún resultado: `let x = 5;` crea una variable, y ya.

#block(breakable: false)[
En este código, cada color marca una de las dos:

#resaltado("let a = 5 + 2;\nlet b = {\n    let c = 2;\n    let d = 3;\n    c + d\n};", (
  (line: 1, start: 1, end: 14, fill: rust-orange),
  (line: 1, start: 9, end: 13, fill: azul),
  (line: 3, start: 5, end: 14, fill: rust-orange),
  (line: 4, start: 5, end: 14, fill: rust-orange),
  (line: 5, start: 5, end: 9, fill: azul),
))

#leyenda(
  (rust-orange, "let c = 2;", [*Declaración*: hace algo y no da resultado. Termina en `;`.]),
  (azul, "c + d", [*Expresión*: da un resultado.]),
)
]

Fíjate en la primera línea: es una declaración, pero lleva dentro una expresión. `5 + 2` da `7`, y ese resultado se guarda en `a`.

Lo curioso es que un bloque `{ }` también da un resultado: el de su última línea, si no lleva `;`. Aquí esa línea es `c + d`, así que el bloque da `5` y `b` vale `5`. El `;` es como decir «haz esto y no me devuelvas nada».

En cambio, `let` es una declaración: no da resultado, así que no se puede guardar:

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
