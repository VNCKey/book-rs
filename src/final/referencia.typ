#import "/src/config/global.typ": *

#pagebreak(weak: true)
#heading(numbering: none)[Referencia rápida]

Los métodos y detalles de cada tipo, para buscar cuando los necesites. No hace falta leerla de corrido.

#set heading(numbering: none, outlined: false)

== Enteros <ref-enteros>

#figure(
  table(
    columns: (auto, 1fr, auto, auto),
    [Escribes], [Qué hace], [Ejemplo], [Resultado],
    [`MIN`, `MAX`], [El menor y el mayor valor del tipo], [```rs u8::MAX```], [`255`],
    [`abs()`], [Quita el signo], [```rs (-7_i32).abs()```], [`7`],
    [`pow(n)`], [Eleva a una potencia], [```rs 2_i32.pow(3)```], [`8`],
    [`0b`], [Escribe en binario], [```rs 0b1010```], [`10`],
    [`0x`], [Escribe en hexadecimal], [```rs 0xFF```], [`255`],
    [`0o`], [Escribe en octal], [```rs 0o17```], [`15`],
    [`b'A'`], [El número de una letra (su código ASCII)], [```rs b'A'```], [`65` de tipo `u8`],
  ),
  caption: [Detalles de los enteros.],
  supplement: [Tabla],
)

== Decimales <ref-decimales>

#figure(
  table(
    columns: (auto, 1fr, auto, auto),
    [Escribes], [Qué hace], [Ejemplo], [Resultado],
    [`round()`], [Redondea al más cercano], [```rs 3.7_f64.round()```], [`4.0`],
    [`floor()`], [Redondea hacia abajo], [```rs 3.7_f64.floor()```], [`3.0`],
    [`ceil()`], [Redondea hacia arriba], [```rs 3.2_f64.ceil()```], [`4.0`],
    [`trunc()`], [Quita los decimales], [```rs 3.7_f64.trunc()```], [`3.0`],
    [`fract()`], [Se queda solo con los decimales], [```rs 42.75_f64.fract()```], [`0.75`],
    [`abs()`], [Quita el signo], [```rs (-15.8_f64).abs()```], [`15.8`],
    [`sqrt()`], [Raíz cuadrada], [```rs 4.0_f64.sqrt()```], [`2.0`],
    [`cbrt()`], [Raíz cúbica], [```rs 27.0_f64.cbrt()```], [`3.0`],
    [`powi(n)`], [Potencia con exponente entero], [```rs 4.0_f64.powi(3)```], [`64.0`],
    [`powf(x)`], [Potencia con exponente decimal], [```rs 4.0_f64.powf(1.5)```], [`8.0`],
    [`{:.2}`], [Muestra solo 2 decimales], [```rs println!("{:.2}", 3.14159)```], [`3.14`],
    [`{:e}`], [Notación científica], [```rs println!("{:e}", 123.45)```], [`1.2345e2`],
  ),
  caption: [Métodos de los decimales. Al imprimir, `println!` muestra `4.0` como `4`.],
  supplement: [Tabla],
)

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Valor], [Qué es], [Cómo sale],
    [`f64::INFINITY`], [Infinito: por ejemplo, `1.0 / 0.0`. Dividir decimales entre cero no detiene el programa], [`inf`],
    [`f64::NAN`], [«No es un número»: por ejemplo, la raíz de un negativo], [`NaN`],
    [`is_nan()`, `is_infinite()`], [Preguntan si un valor es `NaN` o infinito], [`true` o `false`],
    [`f64::MIN`, `f64::MAX`], [El menor y el mayor decimal posible], [números de 309 cifras],
  ),
  caption: [Valores especiales de los decimales.],
  supplement: [Tabla],
)

== Booleanos <ref-booleanos>

#figure(
  table(
    columns: (auto, 1fr, auto, auto),
    [Escribes], [Qué hace], [Ejemplo], [Resultado],
    [`^`], [«O uno o el otro, pero no los dos» (XOR)], [```rs true ^ false```], [`true`],
    [`as u8`], [Convierte en número: `false` es 0 y `true` es 1], [```rs true as u8```], [`1`],
  ),
  caption: [Más operaciones con booleanos.],
  supplement: [Tabla],
)

Orden en que Rust resuelve los operadores, del primero al último (como la multiplicación antes que la suma):

+ `!` (negar)
+ `*`, `/`, `%`
+ `+`, `-`
+ `^`
+ Comparaciones: `==`, `!=`, `<`, `>`, `<=`, `>=`
+ `&&`
+ `||`

Así, ```rs !false && true || false``` se resuelve como ```rs ((!false) && true) || false```, que da `true`.

== Caracteres <ref-caracteres>

#figure(
  table(
    columns: (auto, 1fr, auto, auto),
    [Escribes], [Qué hace], [Ejemplo], [Resultado],
    [`is_alphabetic()`], [¿Es una letra?], [```rs 'A'.is_alphabetic()```], [`true`],
    [`is_numeric()`], [¿Es una cifra?], [```rs '7'.is_numeric()```], [`true`],
    [`is_uppercase()`], [¿Es mayúscula?], [```rs 'A'.is_uppercase()```], [`true`],
    [`is_lowercase()`], [¿Es minúscula?], [```rs 'a'.is_lowercase()```], [`true`],
    [`is_whitespace()`], [¿Es un espacio?], [```rs ' '.is_whitespace()```], [`true`],
    [`to_ascii_uppercase()`], [La pasa a mayúscula], [```rs 'a'.to_ascii_uppercase()```], [`'A'`],
    [`as u32`], [Su número (código Unicode)], [```rs 'A' as u32```], [`65`],
  ),
  caption: [Métodos de los caracteres.],
  supplement: [Tabla],
)

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Significa],
    [`\n`], [Salto de línea],
    [`\t`], [Tabulador],
    [`\\`], [Una barra invertida `\`],
    [`\'`], [Una comilla simple dentro de un `char`: `'\''`],
    [`\"`], [Una comilla doble dentro de un texto],
    [`\r`], [Retorno de carro (vuelve al principio de la línea)],
    [`\0`], [El carácter nulo (el número 0)],
    [`\u{1F980}`], [Un carácter por su código Unicode: 🦀],
  ),
  caption: [Caracteres que se escriben con barra invertida.],
  supplement: [Tabla],
)

== Tuplas y arrays <ref-compuestos>

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Escribes], [Qué hace], [Resultado],
    [```rs let (a, .., z) = (1, 2, 3, 4);```], [Toma el primero y el último; `..` salta los de en medio], [`a = 1`, `z = 4`],
    [```rs let [x, y, resto @ ..] = [1, 2, 3, 4];```], [Toma los dos primeros y guarda el resto], [`resto = [3, 4]`],
    [```rs (1, 2) < (1, 3)```], [Compara valor a valor, de izquierda a derecha], [`true`],
    [```rs [1, 2, 3] == [1, 2, 3]```], [¿Son iguales?], [`true`],
    [```rs (5,)```], [Tupla de un solo valor: lleva coma. `(5)` es solo un 5], [`(5,)`],
    [```rs ((1, 2), (3, 4)).1.0```], [Tupla dentro de tupla], [`3`],
    [```rs [[1, 2, 3], [4, 5, 6]][1][2]```], [Array de arrays (filas y columnas)], [`6`],
    [```rs [1, 2, 3].contains(&3)```], [¿Está el 3?], [`true`],
    [```rs [1, 2, 3].is_empty()```], [¿Está vacío?], [`false`],
    [```rs let a: [u32; 3] = (1, 2, 3).into();```], [De tupla a array (si todos son del mismo tipo)], [`[1, 2, 3]`],
    [```rs println!("{:#?}", notas)```], [Imprime en varias líneas, un valor en cada una], [`[`#linebreak()`  7,`#linebreak()`  9,` …],
  ),
  caption: [Más cosas con tuplas y arrays.],
  supplement: [Tabla],
)

== Imprimir <ref-imprimir>

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Escribes], [Qué hace], [Ejemplo],
    [`println!`], [Imprime y salta de línea], [```rs println!("x = {}", x)```],
    [`print!`], [Imprime sin saltar de línea], [```rs print!("{} ", x)```],
    [`eprintln!`], [Imprime un error (salida de errores)], [```rs eprintln!("Error: {}", e)```],
    [`eprint!`], [Como `eprintln!`, sin saltar de línea], [```rs eprint!("Aviso: ")```],
    [`format!`], [Crea un `String` en lugar de imprimir], [```rs let s = format!("{}-{}", a, b);```],
    [`panic!`], [Detiene el programa con un mensaje], [```rs panic!("no puede pasar")```],
    [`dbg!`], [Muestra el valor, el archivo y la línea (para depurar)], [```rs dbg!(x * 2)```],
  ),
  caption: [Macros para imprimir y formatear.],
  supplement: [Tabla],
)

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Escribes], [Qué hace], [Resultado],
    [`{}`], [Para personas (_Display_)], [`5`],
    [`{:?}`], [Para programadores (_Debug_)], [`(1, 'A')`],
    [`{:#?}`], [_Debug_ en varias líneas], [—],
    [`{:>6}`, `{:<6}`, `{:^6}`], [Alinear a la derecha, izquierda o centro en 6 espacios], [`[     5]`],
    [`{:06}`], [Rellenar con ceros], [`000005`],
    [`{:.2}`], [Dos decimales], [`3.14`],
    [`{:+}`], [Mostrar siempre el signo], [`+5`],
    [`{:b}`, `{:x}`, `{:o}`], [En binario, hexadecimal u octal], [`101`, `ff`, `7`],
    [`{:e}`], [Notación científica], [`1.5e3`],
    [`{nombre}`], [Usar una variable por su nombre], [`Luis`],
    [`{{` y `}}`], [Escribir las llaves `{` y `}` de verdad], [`{}`],
  ),
  caption: [Formatos dentro de `{}`.],
  supplement: [Tabla],
)

== Control de flujo <ref-control>

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Escribes], [Qué hace], [Resultado],
    [```rs for i in (1..=3).rev()```], [Recorre al revés], [`3 2 1`],
    [```rs for i in (0..10).step_by(2)```], [De dos en dos], [`0 2 4 6 8`],
    [```rs for (i, x) in notas.iter().enumerate()```], [Posición y valor en cada vuelta], [`(0, 7)`, `(1, 9)`…],
    [```rs for x in notas.iter().rev()```], [Un array al revés], [`8 10 9 7`],
    [```rs 'fuera: loop { … break 'fuera; }```], [Sale del bucle con ese nombre], [],
    [```rs continue 'fuera;```], [Pasa a la siguiente vuelta del bucle con ese nombre], [],
    [```rs let x = loop { break 5; };```], [El bucle devuelve un valor], [`x = 5`],
  ),
  caption: [Más formas de recorrer y de salir de un bucle.],
  supplement: [Tabla],
)

#figure(
  table(
    columns: (auto, 1fr),
    [Brazo de `match`], [Encaja con…],
    [```rs 5 => …```], [El valor 5],
    [```rs 1 | 2 | 3 => …```], [El 1, el 2 o el 3],
    [```rs 0..=12 => …```], [Cualquier valor del 0 al 12],
    [```rs 'a'..='z' => …```], [Cualquier letra minúscula (sin la ñ)],
    [```rs n if n % 2 == 0 => …```], [Cualquier valor, si además se cumple la condición; lo guarda en `n`],
    [```rs (0, y) => …```], [Una tupla cuyo primer valor es 0; el segundo se guarda en `y`],
    [```rs otro => …```], [Cualquier valor, y lo guarda en `otro`],
    [```rs _ => …```], [Cualquier valor (sin guardarlo)],
  ),
  caption: [Patrones de `match`.],
  supplement: [Tabla],
)

== Funciones <ref-funciones>

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [```rs fn doble(x: i32) -> i32 { x * 2 }```], [Función de una línea],
    [```rs fn main() { fn ayuda() { … } ayuda(); }```], [Función dentro de otra: solo se puede usar ahí dentro],
    [```rs /// Suma dos números.```], [Comentario de documentación: `cargo doc` lo muestra como ayuda de la función],
    [```rs fn nada() -> () { }```], [Lo mismo que no escribir `->`: devuelve `()`],
  ),
  caption: [Más sobre funciones.],
  supplement: [Tabla],
)
