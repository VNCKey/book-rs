#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris
#import "/src/figuras/capitulo_05.typ": inmutable-mutable, sombreado, alcance, quien-avisa

= Variables y alcances

Un programa necesita recordar cosas: tu nombre, un puntaje, una temperatura. ¿Dónde las guarda, y cómo las encuentra después?

En los casilleros de la memoria. Una *variable* es un casillero con un nombre: tú usas el nombre y Rust sabe en qué casillero está el valor.

En Rust hay una regla que sorprende al principio: *por defecto, una variable no puede cambiar*. Se dice que es _inmutable_. No es una limitación, es una decisión de diseño: si un dato no debe cambiar y lo cambias por error, el inspector (el compilador) te avisa antes de que el programa funcione.

== Variables con `let`

`let` crea una variable y le da un valor. Rust deduce solo qué tipo de dato es; también puedes escribirlo tú, como en `puntos: i32` (`i32` es un número entero; enseguida verás cómo leer estos nombres).

```rust
let edad = 25;
let puntos: i32 = 100;
```

== Variables que cambian: `mut`

Si quieres que el valor pueda cambiar, añade `mut` (de _mutable_). No te obliga a cambiarla: solo avisa que _puede_ cambiar, para que quien lea tu código sepa dónde fijarse.

#comparar(
  "let mut edad = 25;\nedad = 26; // permitido",
  "let edad = 25;\nedad = 26; // no es mutable",
)

#inmutable-mutable

#error-comun[
  `cannot assign twice to immutable variable`: no puedes asignar dos veces a una variable inmutable. Lo bueno: el compilador te sugiere la solución, que es `let mut`.
]

== Cómo leer un error <leer-error>

Vas a ver muchos errores, y es normal: a quien lleva años con Rust también le salen. El mensaje parece largo, pero siempre tiene las mismas partes. Si sabes leer uno, sabes leerlos todos.

Este programa cambia `edad` sin `mut` (`{edad}` imprime su valor):

#en-archivo("src/main.rs")[```rust
fn main() {
    let edad = 25;
    println!("{edad}");
    edad = 26;
    println!("{edad}");
}
```]

Con `cargo run`, el compilador responde:

#salida("error[E0384]: cannot assign twice to immutable variable `edad`\n --> src/main.rs:4:5\n  |\n2 |     let edad = 25;\n  |         ---- first assignment to `edad`\n3 |     println!(\"{edad}\");\n4 |     edad = 26;\n  |     ^^^^^^^^^ cannot assign twice to immutable variable\n  |\nhelp: consider making this binding mutable\n  |\n2 |     let mut edad = 25;\n  |         +++\n\nFor more information about this error, try `rustc --explain E0384`.",
  colores: ("1": rgb("#e05353"), "2": rgb("#5ba4e6"), "5": rgb("#e0c053"), "8": rgb("#e2623f"), "10": rgb("#53e055"), "13": rgb("#53e055"), "15": rgb("#c792ea")))

#block(sticky: true)[Arriba, el resumen:]

#leyenda(lang: none,
  (rgb("#c83c3c"), "error[E0384]:", [*Qué pasa*, en una frase: «no se puede asignar dos veces a la variable inmutable `edad`». `E0384` es el código de este error.]),
  (rgb("#3d85c6"), "-->", [*Dónde:* el archivo, la línea 4 y la columna 5.]),
)

#block(sticky: true)[Después, tu código, con dos subrayados:]

#leyenda(lang: none,
  (rgb("#e2623f"), "^^^^^^^^^", [*El problema:* el trozo exacto que Rust no acepta.]),
  (rgb("#c9a227"), "----", [*De dónde viene:* otro sitio que ayuda a entenderlo. Aquí, donde `edad` recibió su primer valor.]),
)

Esos dos son la clave: `^^^^` marca *dónde está* el problema, y `----`, *de dónde viene*. Muchas veces el arreglo está en el segundo.

#block(sticky: true)[Y al final, la ayuda:]

#leyenda(lang: none,
  (rgb("#2e9e4f"), "help:  +++", [*Cómo arreglarlo.* Los `+` señalan lo que hay que añadir: `mut`.]),
  (rgb("#9b59b6"), "--explain", [*Para saber más:* el comando que explica este error a fondo.]),
)

=== ¿Quién escribe ese mensaje?

Lo escribe `rustc`, el compilador: encuentra el error, señala el sitio y propone el arreglo. Cargo solo lo llama y te enseña lo que dice. En el editor, `rust-analyzer` lo pide por ti y subraya el código; algunos errores los encuentra él mismo, mientras escribes.

#quien-avisa

=== Cuando salen muchos

+ *Empieza por el primero.* A veces, los demás son consecuencia de él.
+ Lee la línea de `error`: qué pasa.
+ Busca `^^^^` y `----` en tu código.
+ Lee `help`, si lo hay. Es una sugerencia: piensa si es lo que querías.
+ Arregla uno y vuelve a compilar.

¿No lo entiendes? Escribe el código en la terminal, como en `rustc --explain E0384`, o búscalo en la lista oficial: #link("https://doc.rust-lang.org/error_codes/")[`doc.rust-lang.org/error_codes`]. Tiene unos 500 códigos, y no hay que aprenderse ninguno. Los que más salen están explicados en español en la #ver-referencia(<ref-compilador>).

#pruebalo[
  Quita el `;` de `let edad = 25;` y ejecuta `cargo run`. Busca las partes: qué pasa, dónde, `^` y `help`. Verás que este error no tiene código: los de escritura, como un `;` que falta, no lo llevan, porque el mensaje ya lo dice todo.
]

== Tipos: dejar que Rust deduzca

Cada valor tiene un _tipo_: qué clase de dato es. Rust lo deduce a partir del valor, pero no adivina; puedes escribirlo tú cuando quieras más claridad:

```rust
let cantidad = 42;       // Rust deduce un entero (i32)
let precio = 3.14;       // un decimal (f64)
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

El número dice cuántos bits ocupa: `u8` usa 8 bits, es decir, un byte. Por eso llega hasta 255. Los detalles, en el próximo capítulo.

== Constantes y estáticos

Los dos guardan un valor que vive durante todo el programa y no cambia, pero no son lo mismo:

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    [], [`const`], [`static`],
    [Qué es], [Un valor fijo que se copia en cada sitio donde se usa], [Un valor fijo guardado en un solo casillero de la memoria, con su dirección],
    [Se calcula], [Al compilar], [Al compilar],
    [Puede cambiar], [Nunca], [Nunca],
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
  "let vidas = 5;\nlet vidas = vidas + 1; // vale 6",
  "let vidas = 5;\nvidas = vidas + 1; // ERROR",
)

Sirve para transformar un dato paso a paso sin usar `mut`:

```rust
let puntos = 10;
let puntos = puntos * 2;   // 20
let puntos = puntos + 5;   // 25
```

#sombreado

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
let edad = 10;
println!("edad vale {}", edad);   // edad vale 10
```

Puedes poner varios huecos, que se llenan en orden, o escribir el nombre de la variable dentro del hueco:

```rust
println!("{} + {} = {}", 3, 4, 3 + 4);   // 3 + 4 = 7
println!("Tienes {edad} años");          // Tienes 10 años
```

Hay un segundo hueco que verás mucho: `{:?}`, el formato _debug_ (para depurar). `{}` muestra el valor bonito, para quien usa tu programa; `{:?}` lo muestra tal cual, para ti, cuando buscas un error. Con un texto se nota en las comillas: `{}` imprime `Hola` y `{:?}` imprime `"Hola"`.

Los huecos también alinean, rellenan y redondean decimales (`{:.2}` deja dos). Todos los formatos están en la #ver-referencia(<ref-imprimir>).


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

Hay dos más que verás más adelante: `format!`, que en lugar de mostrar el texto lo guarda (cuando conozcas los textos), y `panic!`, que detiene el programa a propósito (con los errores). Todas están en la #ver-referencia(<ref-imprimir>).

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
let edad = 10; // también puede ir al final de una línea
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

Dentro del bloque hay otro `numero` que vale 20. Al cerrar la llave, ese desaparece y vuelve a verse el original. Así puedes reutilizar nombres sin conflictos y Rust libera la memoria en el momento justo.

#alcance

Al ejecutarlo verás esos mismos tres números:

#salida("Principal: numero = 5\nDentro del bloque: numero = 20\nFuera del bloque: numero = 5")

#block(breakable: false)[
== Declaraciones y expresiones

Todo lo que escribes en Rust es una de estas dos cosas:

- Una *expresión* da un resultado, como una cuenta en la calculadora: `5 + 2` da `7`.
- Una *declaración* hace algo, pero no da ningún resultado: `let edad = 5;` crea una variable, y ya.
]

#block(breakable: false)[
En este código, cada color marca una de las dos:

#resaltado("let total = 5 + 2;\nlet suma = {\n    let manzanas = 2;\n    let peras = 3;\n    manzanas + peras\n};", (
  (line: 1, start: 1, end: 18, fill: rust-orange),
  (line: 1, start: 13, end: 17, fill: azul),
  (line: 2, start: 1, end: 12, fill: rust-orange),
  (line: 3, start: 5, end: 21, fill: rust-orange),
  (line: 4, start: 5, end: 18, fill: rust-orange),
  (line: 5, start: 5, end: 20, fill: azul),
  (line: 6, start: 1, end: 2, fill: rust-orange),
))

#leyenda(
  (rust-orange, "let peras = 3;", [*Declaración*: hace algo y no da resultado. Termina en `;`.]),
  (azul, "manzanas + peras", [*Expresión*: da un resultado.]),
)
]

Fíjate en la primera línea: es una declaración, pero lleva dentro una expresión. `5 + 2` da `7`, y ese resultado se guarda en `total`.

Lo curioso es que un bloque `{ }` también da un resultado: el de su última línea, si no lleva `;`. Aquí esa línea es `manzanas + peras`, así que el bloque da `5` y `suma` vale `5`. El `;` es como decir «haz esto y no me devuelvas nada».

#pruebalo[
  Escribe ese código dentro de `main` y añade al final `println!("{}", suma);`. Verás un `5`. Después pon un `;` al final de `manzanas + peras` y mira el error: el bloque ya no da ningún resultado.
]

#ya-sabes[
  Las variables se crean con `let` y son inmutables salvo que uses `mut`. Un error te dice qué pasa, dónde (`^^^^`), de dónde viene (`----`) y cómo arreglarlo (`help`). Con `let` otra vez puedes _taparlas_. `const` y `static` guardan valores fijos. Los bloques `{ }` limitan hasta dónde vive cada variable, y casi todo lo que escribes es una expresión que produce un valor.
]

#v(1fr)

#camino-ferris([let y mut], [Leer un error], [_Shadowing_], [println!], [Alcances], [Expresiones])
