#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_06.typ": reglas-enteros, desborde

== Números enteros

Un _entero_ es un número sin decimales: `7`, `0`, `-15`. Ya sabes leer su nombre: `i` si puede ser negativo, `u` si solo es positivo, y el número de bits que ocupa.

#reglas-enteros

¿Cuál usar? Si no dices nada, Rust elige `i32`, que sirve para casi todo. Elige otro solo cuando tengas un motivo, como `u8` para una edad, que nunca es negativa ni pasa de 255.

```rust
let temperatura = -15;            // i32: el que Rust elige solo
let edad: u8 = 25;                // nunca negativa, nunca más de 255
let habitantes: u32 = 8_000_000;  // los _ separan los miles
```

Los `_` solo sirven para leer mejor: `8_000_000` es ocho millones, y Rust los ignora.

=== Formas de escribir un entero

En el código de otras personas verás el mismo número escrito de varias maneras. No te asustes: todas valen lo mismo, 5689 de tipo `i32`:

```rust
let a: i32 = 5689;    // el tipo después del nombre (lo más común)
let b = 5689i32;      // el tipo pegado al número: un «sufijo»
let c = 5_689i32;     // con separador de miles y sufijo
let d = 5_689_i32;    // el _ también puede separar el sufijo
```

Y si ves cosas como `0xFF` o `0b1010`, también son enteros, escritos en otra base (hexadecimal o binario). Los verás en la #ver-referencia(<ref-enteros>), junto con otros detalles de los enteros.

#figure(
  table(
    columns: (auto, auto, 1fr, 1fr),
    [Tipo], [Bytes], [Desde], [Hasta],
    [`i8` · `u8`], [1], [−128 · 0], [127 · 255],
    [`i16` · `u16`], [2], [−32 768 · 0], [32 767 · 65 535],
    [`i32` · `u32`], [4], [unos −2 mil millones · 0], [unos 2 mil millones · 4 mil millones],
    [`i64` · `u64`], [8], [un número de 19 cifras · 0], [19 cifras · 20 cifras],
    [`i128` · `u128`], [16], [gigante · 0], [gigante],
  ),
  caption: [Los enteros de Rust. No hace falta memorizarla: vuelve aquí cuando dudes.],
  supplement: [Tabla],
)

Verás también `usize`: un entero sin signo del tamaño que usa tu computadora (8 bytes en casi todas). Rust lo usa para contar cosas y numerar posiciones, como en los arrays que verás al final del capítulo.

=== Hacer cuentas

Los enteros se suman, restan, multiplican y dividen como en la escuela:

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    [Operador], [Hace], [Ejemplo], [Resultado],
    [`+`], [Suma], [```rs 15 + 5```], [`20`],
    [`-`], [Resta], [```rs 15 - 5```], [`10`],
    [`*`], [Multiplica], [```rs 15 * 5```], [`75`],
    [`/`], [Divide], [```rs 7 / 2```], [`3` (sin decimales)],
    [`%`], [Lo que sobra al dividir], [```rs 7 % 2```], [`1`],
  ),
  caption: [Operaciones con enteros.],
  supplement: [Tabla],
)

Ojo con la división: entre enteros no hay decimales, así que `7 / 2` da `3`. Lo que sobra, el `1`, te lo da `%`.

Con una variable `mut` hay un atajo: `x += 2` es lo mismo que `x = x + 2`. Funciona igual con `-=`, `*=`, `/=` y `%=`.

=== Cuando el número no cabe

Un `u8` puede guardar hasta 255. Si una variable `u8` ya vale 255, el máximo, y le sumas 1, no queda sitio: el resultado no cabe en su casillero. Es un _desbordamiento_, primo del desbordamiento de búfer del capítulo 1.

#desborde

Lo que pasa depende de cuándo ocurre:

- *Si se ve en el código*, el inspector no te deja compilar.
- *Si pasa mientras el programa funciona*, con `cargo run` el programa se detiene y te avisa. A eso se le llama #termino("panico")[_pánico_].
- *En la versión final* (`cargo build --release`), Rust no lo revisa, para ir más rápido, y el número vuelve a 0, como un cuentakilómetros.

```rust
let x: u8 = 255;
let y = x + 1;  // el inspector lo ve: no compila
```

#error-comun[
  `this arithmetic operation will overflow`: esa cuenta se sale del tipo. Usa un tipo más grande o revisa el cálculo. Si dudas, `i32`.
]

Hay formas de controlar el desbordamiento a mano; las verás en el capítulo de errores.
