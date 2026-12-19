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
    [`u128`, `i128`], [Enteros de 16 bytes, para números gigantes], [```rs u128::MAX```], [39 cifras],
    [`b'A'`], [El número de una letra (su código ASCII)], [```rs b'A'```], [`65` de tipo `u8`],
    [`checked_add(n)`], [Suma, o `None` si no cabe (con un `Option`)], [```rs 255_u8.checked_add(1)```], [`None`],
    [`saturating_add(n)`], [Suma y se queda en el máximo si no cabe], [```rs 250_u8.saturating_add(10)```], [`255`],
    [`wrapping_add(n)`], [Suma y vuelve a empezar desde 0], [```rs 255_u8.wrapping_add(1)```], [`0`],
  ),
  caption: [Detalles de los enteros. Para restar y multiplicar: `checked_sub`, `checked_mul`, etc.],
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
    [`{0}`, `{1}`], [Usar los valores por su posición; se pueden repetir], [`Ana y Juan, Juan y Ana`],
    [`{:*^6}`], [Centrar y rellenar con `*` (vale cualquier carácter)], [`**42**`],
    [`{:>8.3}`], [Ancho y decimales a la vez], [`   3.142`],
    [`{:.5}` con un texto], [Recortar el texto a 5 caracteres], [`RustL`],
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

== Vectores (`Vec`) <ref-vec>

#block(sticky: true)[En los ejemplos, `v` es `vec![3, 1, 2]`. Los que cambian el vector necesitan `let mut v`.]

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Escribes], [Qué hace], [Resultado],
    [```rs vec![0; 3]```], [Tres ceros], [`[0, 0, 0]`],
    [```rs [1, 2].to_vec()```], [De array a `Vec`], [`[1, 2]`],
    [```rs Vec::with_capacity(10)```], [Vacío, pero con sitio para 10 (`len` 0, `cap` 10)], [`[]`],
    [```rs vec![vec![0; 3]; 2]```], [Vector de vectores (filas y columnas)], [`[[0, 0, 0], [0, 0, 0]]`],
    [```rs v.insert(1, 9)```], [Mete un valor en la posición 1], [`[3, 9, 1, 2]`],
    [```rs v.remove(0)```], [Quita el de la posición 0 y lo devuelve], [`3`; queda `[1, 2]`],
    [```rs v.swap_remove(0)```], [Quita y pone el último en su sitio (rápido, cambia el orden)], [`[2, 1]`],
    [```rs v.truncate(1)```], [Deja solo los primeros], [`[3]`],
    [```rs v.drain(0..2)```], [Quita un rango], [`[2]`],
    [```rs v.clear()```], [Lo vacía], [`[]`],
    [```rs v.is_empty()```], [¿Está vacío?], [`false`],
    [```rs v.contains(&2)```], [¿Está el 2?], [`true`],
    [```rs v.first()```, ```rs v.last()```], [El primero y el último (un `Option`)], [`Some(3)`, `Some(2)`],
    [```rs v.get_mut(0)```], [Préstamo `&mut` a una posición (un `Option`)], [`Some(&mut 3)`],
    [```rs v.starts_with(&[3, 1])```], [¿Empieza así?], [`true`],
    [```rs v.sort()```], [Ordena de menor a mayor], [`[1, 2, 3]`],
    [```rs v.reverse()```], [Le da la vuelta], [`[2, 1, 3]`],
    [```rs v.swap(0, 2)```], [Intercambia dos posiciones], [`[2, 1, 3]`],
    [```rs v.rotate_left(1)```], [Gira: el primero pasa al final], [`[1, 2, 3]`],
    [```rs v.resize(5, 0)```], [Cambia el largo, rellenando con 0], [`[3, 1, 2, 0, 0]`],
    [```rs vec![1, 1, 2, 1].dedup()```], [Quita repetidos *seguidos*], [`[1, 2, 1]`],
    [```rs v.extend([4, 5])```], [Añade varios al final], [`[3, 1, 2, 4, 5]`],
    [```rs a.append(&mut b)```], [Pasa todo `b` al final de `a`; `b` queda vacío], [—],
    [```rs v.split_off(1)```], [Corta en dos: devuelve desde la posición 1], [`[1, 2]`; queda `[3]`],
    [```rs [[1, 2], [3]].concat()```], [Junta varias listas en una], [`[1, 2, 3]`],
    [```rs ["a", "b"].join("-")```], [Junta textos con un separador], [`"a-b"`],
    [```rs v.capacity()```], [Cuánto cabe sin buscar otro sitio], [`3`],
    [```rs v.reserve(10)```], [Reserva sitio para 10 más], [—],
    [```rs v.shrink_to_fit()```], [Devuelve el sitio que sobra], [—],
  ),
  caption: [Métodos de `Vec`.],
  supplement: [Tabla],
)

Con una condición (quedarse con los mayores de 1, buscar la posición del primero que cumpla algo, ordenar por un criterio) se usan `retain`, `position`, `sort_by_key`…: necesitan _closures_, y están en el capítulo de iteradores. `binary_search` (buscar en un vector ordenado) devuelve un `Result`: capítulo de errores.

== Textos (`String` y `&str`) <ref-textos>

// tabla larga: puede seguir en la página siguiente, con la cabecera repetida
#show figure: set block(breakable: true)
#figure(
  table(
    columns: (auto, 1fr, auto),
    table.header([Escribes], [Qué hace], [Resultado]),
    [```rs String::new()```], [Un texto vacío], [`""`],
    [```rs "hola".to_string()```], [Lo mismo que `String::from("hola")`], [`"hola"`],
    [```rs saludo.as_str()```], [De `String` a `&str`], [`"hola"`],
    [```rs a + &b```], [Junta dos textos; `a` se mueve (mejor `format!`)], [`"Hola Ana"`],
    [```rs t.insert(0, '¡')```], [Mete un `char` en una posición (en bytes)], [`"¡hola"`],
    [```rs t.insert_str(4, " mundo")```], [Mete un texto en una posición], [`"hola mundo"`],
    [```rs t.pop()```], [Quita el último `char` (un `Option`)], [`Some('a')`],
    [```rs t.remove(0)```], [Quita el `char` de esa posición], [`'h'`],
    [```rs t.truncate(2)```], [Deja solo los primeros bytes], [`"ho"`],
    [```rs t.replace_range(0..1, "J")```], [Cambia un rango por otro texto], [`"Jepa"`],
    [```rs t.clear()```], [Lo vacía], [`""`],
    [```rs "  hi ".trim_start()```, ```rs .trim_end()```], [Quita espacios de un solo lado], [`"hi "`, `"  hi"`],
    [```rs "--hi--".trim_matches('-')```], [Quita ese símbolo de los lados], [`"hi"`],
    [```rs "HOLA".to_lowercase()```], [A minúsculas], [`"hola"`],
    [```rs "hola".starts_with("ho")```], [¿Empieza así? (también `ends_with`)], [`true`],
    [```rs "hola".find("la")```], [Dónde está, en bytes (un `Option`); `rfind` busca desde el final], [`Some(2)`],
    [```rs "banana".matches("a").count()```], [Cuántas veces aparece], [`3`],
    [```rs "banana".replacen("a", "o", 1)```], [Reemplaza solo las primeras veces], [`"bonana"`],
    [```rs "a,b,c".split(',')```], [Separa por un símbolo (recorrer con `for`)], [`a`, `b`, `c`],
    [```rs "a,b,c".splitn(2, ',')```], [Separa en 2 trozos como mucho], [`a`, `b,c`],
    [```rs texto.lines()```], [Separa por líneas], [—],
    [```rs "ab".repeat(3)```], [Repite], [`"ababab"`],
    [```rs "Ana".eq_ignore_ascii_case("ANA")```], [¿Iguales, sin mirar mayúsculas?], [`true`],
    [```rs "Año".is_char_boundary(2)```], [¿Empieza una letra en ese byte?], [`false`],
    [```rs texto.bytes()```], [Recorre los bytes, no las letras], [`65`, `195`, …],
    [```rs r"C:\ruta"```], [Texto crudo: `\` no es especial], [`C:\ruta`],
    [```rs r#"dice "hola""#```], [Texto crudo con comillas dentro], [`dice "hola"`],
    [Texto en varias líneas], [Un texto entre comillas puede ocupar varias líneas. Si una línea termina en `\`, se une con la siguiente sin salto], [—],
  ),
  caption: [Métodos de texto.],
  supplement: [Tabla],
)
#show figure: set block(breakable: false)

Convertir un texto en número (```rs "42".parse::<i32>()```) devuelve un `Result`: está en el capítulo de errores. Darle la vuelta a un texto o filtrar sus letras usa iteradores.

== `HashMap` y otras colecciones <ref-hashmap>

#block(sticky: true)[En los ejemplos, `m` es `HashMap::from([("Ana", 30), ("Luis", 25)])`.]

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Escribes], [Qué hace], [Resultado],
    [```rs HashMap::from([("Ana", 30)])```], [Crea un mapa con pares ya puestos], [—],
    [```rs m.insert("Ana", 31)```], [Guarda; devuelve el valor viejo (un `Option`)], [`Some(30)`],
    [```rs m.get_mut("Luis")```], [Préstamo `&mut` al valor (un `Option`)], [`Some(&mut 25)`],
    [```rs m.remove("Luis")```], [Quita el par y devuelve el valor], [`Some(25)`],
    [```rs m.remove_entry("Ana")```], [Quita el par y lo devuelve entero], [`Some(("Ana", 30))`],
    [```rs m.contains_key("Eva")```], [¿Está esa clave?], [`false`],
    [```rs m.len()```, ```rs m.is_empty()```], [Cuántos pares hay; ¿está vacío?], [`2`, `false`],
    [```rs for k in m.keys()```], [Recorre solo las claves], [`Ana`, `Luis`],
    [```rs for v in m.values()```], [Recorre solo los valores (`values_mut` para cambiarlos)], [`30`, `25`],
    [```rs m.extend([("Eva", 41)])```], [Añade varios pares], [—],
    [```rs m.entry(k).or_insert(0)```], [El valor de `k`; si no está, lo crea con 0], [`&mut` al valor],
    [```rs m.entry(k).or_insert_with(Vec::new)```], [Igual, creando el valor solo si hace falta], [—],
    [```rs m.clear()```], [Lo vacía], [—],
  ),
  caption: [Métodos de `HashMap`.],
  supplement: [Tabla],
)

`retain` (quedarse con los pares que cumplen algo) y `and_modify` (cambiar un valor si existe) usan _closures_: capítulo de iteradores. Las claves deben poder compararse y «resumirse» (los _traits_ `Eq` y `Hash`): los números y los textos sirven; con tus propios tipos, lo verás en el capítulo de traits.

#figure(
  table(
    columns: (auto, 1fr),
    [Colección], [Para qué],
    [`BTreeMap`], [Como `HashMap`, pero recorre las claves *en orden*],
    [`HashSet`], [Valores sin repetir, sin orden: ```rs HashSet::from([1, 2, 2])``` guarda `1` y `2`],
    [`VecDeque`], [Una lista a la que se añade rápido por los dos lados (`push_front`, `push_back`)],
  ),
  caption: [Otras colecciones de `std::collections`.],
  supplement: [Tabla],
)

== Structs <ref-structs>

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [```rs struct Punto(i32, i32);```], [Struct con campos sin nombre (_tuple struct_): se crea con ```rs Punto(10, 20)``` y se lee con `p.0`],
    [```rs struct Vacio;```], [Struct sin campos (_unit struct_): se crea con `Vacio`],
    [```rs let Libro { titulo, .. } = libro;```], [Saca solo un campo],
    [```rs fn igual(&self, otro: &Self) -> bool```], [Método que recibe otro valor del mismo tipo],
    [```rs fn sumar(mut self, x: u32) -> Self```], [Devuelve el mismo valor, para encadenar: ```rs c.sumar(1).sumar(2)```],
    [```rs texto.trim().to_uppercase()```], [Encadenar: cada método trabaja sobre lo que devuelve el anterior],
  ),
  caption: [Más sobre structs y métodos.],
  supplement: [Tabla],
)

== Enums y patrones <ref-enums>

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [```rs n @ 1..=10 => …```], [Encaja con un valor del 1 al 10 y lo guarda en `n`],
    [```rs Pedido::Enviado(1..=99) => …```], [Encaja si el dato de dentro está entre 1 y 99],
    [```rs Pedido::Enviado(_) => …```], [Encaja con cualquier dato de dentro, sin guardarlo],
    [```rs matches!(p, Pedido::Pendiente)```], [`true` si el valor encaja con el patrón],
    [```rs while let Some(x) = pila.pop() { … }```], [Repite mientras el valor encaje],
    [```rs let Some(x) = dato else { return };```], [Saca el valor; si no encaja, sale de la función],
    [```rs match &pedido { … }```], [Mira los datos sin llevárselos: hace falta si dentro hay un `String`],
  ),
  caption: [Más patrones.],
  supplement: [Tabla],
)

#figure(
  table(
    columns: (auto, 1fr),
    [Método de `Option`], [Qué hace],
    [`is_some()`, `is_none()`], [Preguntan si hay valor o no],
    [`unwrap_or(0)`], [El valor, o `0` si no hay],
    [`unwrap()`], [El valor, o un pánico si no hay],
    [`expect("mensaje")`], [Como `unwrap`, pero con tu mensaje],
    [`map(|x| x * 2)`], [Cambia el valor de dentro; si es `None`, sigue siendo `None`],
    [`take()`], [Se lleva el valor y deja `None` en su lugar],
  ),
  caption: [Métodos de `Option`.],
  supplement: [Tabla],
)

== Errores <ref-errores>

#figure(
  table(
    columns: (auto, 1fr),
    [Método de `Result`], [Qué hace],
    [`is_ok()`, `is_err()`], [Preguntan si salió bien o mal],
    [`unwrap_or(0)`], [El valor, o `0` si hay error],
    [`unwrap_or_else(|e| …)`], [El valor, o lo que calcule esa función con el error],
    [`map(|x| x * 2)`], [Cambia el valor del `Ok`; un `Err` queda igual],
    [`map_err(|e| e.to_string())`], [Cambia el error; un `Ok` queda igual. Sirve para usar `?` cuando los errores son de tipos distintos],
    [`and_then(|x| …)`], [Encadena otra operación que también puede fallar],
    [`ok()`], [Convierte el `Result` en un `Option` y descarta el error],
  ),
  caption: [Métodos de `Result`. Casi todos existen también en `Option`.],
  supplement: [Tabla],
)

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [```rs std::fs::read_to_string("hola.txt")```], [Lee un archivo entero: `Ok` con su texto o `Err` si no se puede leer],
    [```rs std::io::stdin().read_line(&mut texto)```], [Lee lo que escribe la persona y lo añade a `texto`, un `String`],
    [```rs fn main() -> Result<(), String>```], [Deja usar `?` dentro de `main`],
    [```rs Result<u32, Box<dyn Error>>```], [Un error de cualquier tipo: el `?` mete en la caja el que llegue],
    [```rs anyhow::Result<u32>```], [Lo mismo, mejorado; con `.context("…")` explicas qué estabas haciendo. Para programas],
    [```rs #[derive(Debug, thiserror::Error)]```], [Tu propio error, con un `#[error("…")]` en cada variante. Para librerías],
    [```rs assert!(edad > 0);```], [Pánico si la condición no se cumple],
    [```rs todo!()```], [Pánico: marca lo que aún no has escrito],
    [`RUST_BACKTRACE=1 cargo run`], [Si hay un pánico, muestra qué funciones se llamaron hasta llegar a él (el _backtrace_). En Linux y macOS],
    [`$env:RUST_BACKTRACE=1; cargo run`], [Lo mismo, en Windows (PowerShell)],
  ),
  caption: [Más sobre errores.],
  supplement: [Tabla],
)

== Errores del compilador <ref-compilador>

#block(sticky: true)[Los que más salen. Lo que va entre comillas en el mensaje cambia según tu código. Para entender sus partes, mira #link(<leer-error>)[«Cómo leer un error», página #context counter(page).at(<leer-error>).first()].]

#figure(
  table(
    columns: (auto, 1fr, 1.25fr),
    [Código], [El mensaje], [Qué pasa y cómo se arregla],
    [(sin código)], [_expected `;`_], [Falta un `;`, casi siempre al final de la línea que señala],
    [`E0425`], [_cannot find value `edda` in this scope_], [Ese nombre no existe aquí: está mal escrito, o la variable vivía en otro bloque],
    [`E0433`], [_cannot find type `HashMap` in this scope_], [Falta traerlo con `use`. El `help` suele dar la línea exacta],
    [`E0432`], [_unresolved import `rand`_], [El `use` apunta a algo que no existe. Si es una librería, añádela con `cargo add`],
    [`E0308`], [_mismatched types_], [Esperaba un tipo y le diste otro. Lee _expected_ (lo que quería) y _found_ (lo que encontró)],
    [`E0277`], [_`Mascota` doesn't implement `Display`_], [A ese tipo le falta un _trait_. También sale al mezclar números, como `1 + 1.5`],
    [`E0599`], [_no method named `saludar` found_], [Ese tipo no tiene ese método: revisa el nombre, o si el valor está dentro de un `Option`],
    [`E0061`], [_this function takes 1 argument but 0 arguments were supplied_], [Diste más o menos argumentos de los que pide la función],
    [`E0063`], [_missing field `edad`_], [Al crear el struct faltó un campo],
    [`E0004`], [_non-exhaustive patterns_], [Al `match` le falta un caso. El mensaje dice cuál],
    [`E0046`], [_not all trait items implemented_], [Al `impl` le falta una función que el _trait_ pide],
    [`E0603`, `E0616`], [_function `abrir` is private_], [Es privado en su módulo. Hazlo público con `pub`, o usa otra función que sí lo sea],
  ),
  caption: [Errores de cada día.],
  supplement: [Tabla],
)

#figure(
  table(
    columns: (auto, 1fr, 1.25fr),
    [Código], [El mensaje], [Qué pasa y cómo se arregla],
    [`E0384`], [_cannot assign twice to immutable variable_], [Cambias una variable sin `mut`. Usa `let mut`],
    [`E0596`], [_cannot borrow `notas` as mutable_], [Lo mismo, con un método que la cambia, como `push`. Usa `let mut`, o `&mut` si es un préstamo],
    [`E0382`], [_borrow of moved value_], [El valor ya tiene otro dueño. Presta con `&` antes, o usa `clone()` si necesitas dos],
    [`E0502`], [_cannot borrow as mutable because it is also borrowed as immutable_], [Lo cambias mientras alguien aún lo lee. Termina de leer antes de cambiarlo],
    [`E0499`], [_cannot borrow as mutable more than once at a time_], [Hay dos `&mut` a la vez. Usa uno, termina, y después el otro],
    [`E0505`], [_cannot move out of `nombre` because it is borrowed_], [Entregas un valor que aún está prestado. Muévelo después del último uso del préstamo],
    [`E0507`], [_cannot move out of … behind a shared reference_], [Intentas quedarte con algo que solo te prestaron. Presta con `&`, o usa `clone()`],
    [`E0597`], [_does not live long enough_], [El préstamo dura más que el valor. Crea el valor en un bloque más afuera],
    [`E0515`], [_cannot return reference to local variable_], [Devuelves un préstamo de algo que se borra al salir. Devuelve el valor, no `&`],
    [`E0106`], [_missing lifetime specifier_], [Rust no sabe de qué dato viene el préstamo. Añade un _lifetime_, como `'a`],
    [`E0373`], [_closure may outlive the current function_], [El hilo puede durar más que la función. Pon `move` antes del _closure_],
  ),
  caption: [Errores de propiedad y préstamos.],
  supplement: [Tabla],
)

== Iteradores <ref-iteradores>

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Escribes], [Qué hace], [Con `[7, 4, 9, 5, 10]`],
    [```rs notas.iter().rev()```], [Al revés], [`10 5 9 4 7`],
    [```rs notas.iter().enumerate()```], [Posición y valor], [`(0, 7)`, `(1, 4)`…],
    [```rs nombres.iter().zip(notas.iter())```], [Une dos iteradores en pares; para en el más corto], [`("Ana", 7)`…],
    [```rs notas.iter().take(2)```], [Solo los primeros], [`7 4`],
    [```rs notas.iter().skip(3)```], [Se salta los primeros], [`5 10`],
    [```rs notas.iter().any(|n| *n == 10)```], [¿Alguno cumple?], [`true`],
    [```rs notas.iter().all(|n| *n >= 5)```], [¿Todos cumplen?], [`false`],
    [```rs notas.iter().position(|n| *n == 9)```], [Posición del primero que cumple (un `Option`)], [`Some(2)`],
    [```rs notas.iter().fold(0, |total, n| total + n)```], [Acumula: empieza en `0` y suma cada valor], [`35`],
  ),
  caption: [Más métodos de los iteradores.],
  supplement: [Tabla],
)

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Escribes], [Qué hace], [Resultado],
    [```rs notas.retain(|n| *n >= 5)```], [Deja en el vector solo los que cumplen], [`[7, 9, 5, 10]`],
    [```rs notas.sort_by_key(|n| Reverse(*n))```], [Ordena según lo que da el _closure_ (aquí, de mayor a menor; `Reverse` está en `std::cmp`)], [`[10, 9, 7, 5, 4]`],
    [```rs "hola".chars().rev()``` \ ```rs .collect::<String>()```], [Le da la vuelta a un texto], [`"aloh"`],
    [```rs "a1b2".chars()``` \ ```rs .filter(|c| c.is_alphabetic())``` \ ```rs .collect::<String>()```], [Se queda solo con las letras], [`"ab"`],
    [```rs mapa.entry("Ana")``` \ ```rs .and_modify(|n| *n += 1)```], [Cambia el valor de una clave, si existe], [],
  ),
  caption: [Vectores, textos y mapas con _closures_.],
  supplement: [Tabla],
)

== Traits <ref-traits>

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [```rs fn f<T: Area + Debug>(t: &T)```], [Pide dos _traits_ a la vez],
    [```rs fn f<T, U>(t: T, u: U)``` \ ```rs where T: Debug, U: Clone```], [Las condiciones van aparte, con `where`: se lee mejor cuando son muchas],
    [```rs fn crear() -> impl Area```], [Devuelve algún tipo que cumple `Area`, sin decir cuál],
    [```rs trait Crear { fn nuevo() -> Self; }```], [Un método sin `self`: se llama con `Punto::nuevo()`],
    [```rs trait Nombrar: Display { … }```], [Para cumplir `Nombrar`, el tipo debe cumplir también `Display`],
    [```rs impl<T: Display> Caja<T> { … }```], [Métodos solo para las `Caja` cuyo `T` cumple `Display`],
    [```rs impl Add for Punto {``` \ #h(1em)```rs type Output = Punto;``` \ #h(1em)```rs fn add(self, o: Punto) -> Punto``` \ ```rs }```], [Deja sumar dos `Punto` con `+`. `Sub`, `Mul` y `Neg` funcionan igual (en `std::ops`)],
    [```rs let v: Vec<Box<dyn Area>> =``` \ #h(1em)```rs vec![Box::new(circulo), Box::new(rect)];```], [Guarda tipos distintos que cumplen `Area` en un vector. `Box` se explica con los punteros],
    [```rs fn f(regla: impl Fn(i32) -> i32)```], [Recibe un _closure_ o una función. `FnMut` si cambia algo; `FnOnce` si se llama una sola vez],
    [```rs fn crear() -> impl Fn(i32) -> i32```], [Devuelve un _closure_],
    [```rs i64::from(5)```], [`From`: convierte de un tipo a otro sin perder nada],
    [```rs impl From<ParseIntError> for MiError```], [Con esto, el `?` convierte un `ParseIntError` en `MiError` solo],
    [```rs let m: Metros = pies.into();```], [`Into`: la misma conversión que `From`, escrita desde el valor; llega gratis al cumplir `From`],
    [```rs u8::try_from(300)```], [`TryFrom`: convierte si cabe; devuelve `Err` si no],
    [```rs let e: Result<Edad, _> = n.try_into();```], [`try_into`: llega gratis al cumplir `TryFrom`],
    [```rs n as u8```], [Convierte sin comprobar: si no cabe, corta el número sin avisar (`300 as u8` da 44)],
  ),
  caption: [Más sobre _traits_.],
  supplement: [Tabla],
)

== Módulos <ref-modulos>

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [```rs self::iva()```], [Ruta desde el módulo actual (casi nunca hace falta)],
    [```rs super::super::f()```], [Sube dos niveles],
    [```rs pub(crate) fn f()```], [Pública dentro del _crate_, pero no para otros _crates_],
    [```rs pub(super) fn f()```], [Pública solo para el módulo que contiene a este],
    [```rs use precios::ofertas as of;```], [Atajo con otro nombre: `of::rebajado`],
    [```rs use std::collections::*;```], [Trae todo lo público de esa ruta (mejor nombrar lo que usas)],
    [```rs pub use ofertas::rebajado;```], [Atajo que también pueden usar desde fuera: `precios::rebajado`],
    [```rs mod precios;``` → `src/precios/mod.rs`], [Estilo antiguo, aún válido: el módulo en `mod.rs` dentro de su carpeta],
    [```rs #[path = "otro.rs"] mod precios;```], [Busca el módulo en otro archivo],
  ),
  caption: [Más sobre módulos y rutas.],
  supplement: [Tabla],
)

== Cargo <ref-cargo>

#figure(
  table(
    columns: (auto, 1fr),
    [En `Cargo.toml`], [Qué hace],
    [```toml rand = "=0.10.1"```], [Exactamente esa versión, ninguna otra],
    [```toml rand = ">=0.9, <0.11"```], [Cualquier versión dentro del rango],
    [```toml description = "…"``` \ ```toml license = "MIT"``` \ ```toml repository = "https://…"```], [Ficha del _package_ en `[package]`: hace falta para publicarlo en crates.io],
    [```toml rust-version = "1.85"```], [Versión mínima de Rust que necesita tu proyecto],
    [```toml default = ["emojis"]```], [En `[features]`: las _features_ encendidas si no se pide nada. `--no-default-features` las apaga],
    [```toml rand = { version = "0.10", optional = true }```], [Una dependencia que solo se usa si una _feature_ la enciende: ```toml azar = ["dep:rand"]```],
    [```toml [workspace.dependencies]``` \ ```toml serde = "1.0"```], [Versiones compartidas por todo el _workspace_. Cada _package_ escribe ```toml serde = { workspace = true }```],
    [```toml [profile.dev]``` \ ```toml opt-level = 1```], [Optimiza un poco también al desarrollar: más rápido al ejecutar, algo más lento al compilar],
    [```toml [[bin]]``` \ ```toml name = "otro"``` \ ```toml path = "src/otro.rs"```], [Un segundo programa en el mismo _package_. También vale ponerlo en `src/bin/otro.rs`, sin escribir nada],
  ),
  caption: [Más de `Cargo.toml`.],
  supplement: [Tabla],
)

#figure(
  table(
    columns: (auto, 1fr),
    [Comando], [Qué hace],
    [`cargo add rand@0.9`], [Añade una versión concreta],
    [`cargo remove rand`], [Quita una dependencia],
    [`cargo update -p rand`], [Sube solo esa librería dentro de lo que permite `Cargo.toml`],
    [`cargo tree`], [Dibuja el árbol de dependencias: las tuyas y las de ellas],
    [`cargo doc --open`], [Crea la documentación de tu proyecto y de sus librerías, y la abre],
    [`cargo install ripgrep`], [Instala un programa escrito en Rust desde crates.io],
    [`cargo publish`], [Publica tu librería en crates.io (antes, `cargo login`)],
  ),
  caption: [Más comandos de Cargo.],
  supplement: [Tabla],
)

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [`cargo fmt --check`], [Dice si falta ordenar algo, sin cambiar los archivos],
    [`cargo clippy --fix`], [Aplica los arreglos que Clippy puede hacer solo. Guarda antes tus cambios en git: si no, se niega],
    [`cargo clippy -- -D warnings`], [Trata los avisos como errores: si hay uno, falla],
    [```rs #[allow(clippy::println_empty_string)]```], [Encima de una función: calla ese aviso, solo ahí],
    [`rustc --explain E0384`], [Explica a fondo un error del compilador],
  ),
  caption: [Formato, Clippy y errores.],
  supplement: [Tabla],
)

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [`rustc --version`], [Muestra la versión de Rust que tienes],
    [`rustup update`], [Sube tu Rust `stable` a la última versión],
    [`rustup toolchain list`], [Lista las versiones y canales que tienes instalados],
    [`rustup toolchain install nightly`], [Instala el canal `nightly`],
    [`cargo +nightly build`], [Usa ese canal solo para este comando],
    [`cargo fix --edition`], [Reescribe el código para la edición siguiente. Después cambia `edition` en `Cargo.toml`],
  ),
  caption: [Versiones, canales y ediciones. Para entenderlas, mira #link(<versiones>)[«Versión y edición», página #context counter(page).at(<versiones>).first()].],
  supplement: [Tabla],
)

== Lifetimes <ref-lifetimes>

#block(sticky: true)[Rust pone los _lifetimes_ por ti siguiendo tres reglas. Si después de aplicarlas el resultado sigue sin _lifetime_, hay que escribirlo.]

#figure(
  table(
    columns: (1fr, auto),
    [Regla], [Ejemplo: escribes → Rust entiende],
    [Cada préstamo de entrada recibe su propio _lifetime_], [```rs fn f(a: &str, b: &str)``` → ```rs fn f<'a, 'b>(a: &'a str, b: &'b str)```],
    [Si solo hay un préstamo de entrada, el resultado recibe el suyo], [```rs fn f(a: &str) -> &str``` → ```rs fn f<'a>(a: &'a str) -> &'a str```],
    [En un método con `&self`, el resultado recibe el de `self`], [```rs fn f(&self, b: &str) -> &str``` → el resultado vive como `self`],
  ),
  caption: [Cuándo no hace falta escribir los _lifetimes_ (_lifetime elision_).],
  supplement: [Tabla],
)

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué significa],
    [```rs fn f<'a, 'b>(a: &'a str, b: &'b str) -> &'b str```], [Dos vidas distintas: el resultado solo depende de `b`],
    [```rs impl<'a> Extracto<'a> { … }```], [Métodos de un struct con _lifetime_: se anuncia como `impl<T>`],
    [```rs enum Mensaje<'a> { Texto(&'a str), Numero(i32) }```], [Un enum que guarda un préstamo, igual que un struct],
    [```rs fn f<'a, T: Debug + 'a>(x: &'a T)```], [`T: 'a`: lo que haya dentro de `T` vive, al menos, `'a`],
    [```rs trait Registro<'a> { fn guardar(&self, m: &'a str); }```], [Un _trait_ con _lifetime_],
  ),
  caption: [Más formas de usar _lifetimes_.],
  supplement: [Tabla],
)

== Tests <ref-tests>

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [```rs cargo test nombre```], [Solo los tests cuyo nombre contiene `nombre`],
    [```rs cargo test -- --nocapture```], [Muestra lo que imprimen los tests con `println!` (si no, Cargo lo oculta cuando pasan)],
    [```rs cargo test -- --test-threads=1```], [Los tests de uno en uno. Por defecto van a la vez, en varios hilos, para acabar antes],
    [```rs #[ignore]```], [Encima de un `#[test]`: lo deja apartado (por ejemplo, uno muy lento). Se ejecuta con `cargo test -- --ignored`],
    [```rs cargo test --doc```], [Solo los ejemplos de la documentación],
    [```rs cargo test --test tienda```], [Solo el archivo `tests/tienda.rs`],
    [```rs fn t() -> Result<(), String>```], [Un test que devuelve `Result`: dentro puedes usar `?`, y falla si devuelve `Err`],
    [```rs texto in "[a-z]{1,10}"```], [En `proptest!`: textos al azar que cumplen ese patrón (de 1 a 10 letras)],
    [```rs lista in prop::collection::vec(0..100u32, 0..20)```], [En `proptest!`: vectores de hasta 20 números al azar],
    [`cargo install cargo-fuzz` \ `cargo fuzz init`], [Prepara el _fuzzing_: crea la carpeta `fuzz/`. Después, `cargo +nightly fuzz run nombre`],
    [`cargo install cargo-mutants` \ `cargo mutants`], [Cambia tu código a propósito (`+` por `-`, `<` por `<=`…) y mira si tus tests lo notan],
  ),
  caption: [Más opciones para los tests.],
  supplement: [Tabla],
)

== Punteros inteligentes <ref-punteros>

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [```rs Rc::strong_count(&r)```], [Cuántos dueños tiene un `Rc`],
    [```rs Rc::ptr_eq(&a, &b)```], [¿Apuntan `a` y `b` al mismo valor?],
    [```rs Rc::downgrade(&r)```], [Crea un `Weak`: apunta al valor sin ser dueño (no suma a la cuenta). Sirve para que dos valores se apunten sin quedar en círculo y no borrarse nunca],
    [```rs debil.upgrade()```], [De `Weak` a `Rc`, en un `Option`: `None` si el valor ya se borró],
    [```rs Cell::new(5)```], [Como `RefCell`, para valores que se copian (números, `bool`…): `get()` y `set(6)`, sin préstamos ni pánicos],
    [```rs celda.try_borrow_mut()```], [Como `borrow_mut()`, pero devuelve un `Result` en vez de entrar en pánico],
    [```rs impl Drop for Puerta { … }```], [Qué hacer justo antes de borrar el valor],
    [```rs drop(valor)```], [Borra el valor ya, sin esperar al final],
    [```rs Cow<str>```], [_Copy on write_: presta un texto y solo lo copia si hace falta cambiarlo],
    [```rs Box<dyn Area>```], [Un valor de cualquier tipo que cumple `Area` (ver _traits_)],
  ),
  caption: [Más sobre punteros inteligentes.],
  supplement: [Tabla],
)

== Concurrencia <ref-concurrencia>

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [```rs RwLock::new(datos)```], [Como `Mutex`, pero deja leer a muchos hilos a la vez (`read()`) o escribir a uno solo (`write()`)],
    [```rs AtomicUsize::new(0)```], [Un número que varios hilos cambian sin candado: `fetch_add(1, Ordering::SeqCst)`. En `std::sync::atomic`],
    [```rs thread::scope(|s| { s.spawn(|| …); })```], [Hilos que pueden usar préstamos: todos terminan antes de salir del `scope`],
    [```rs thread::sleep(Duration::from_secs(1))```], [Detiene el hilo un tiempo],
    [```rs lista.par_iter().map(…).sum()```], [Con Rayon: recorre la lista en paralelo, en todos los _cores_. También `par_iter_mut()`, `into_par_iter()` y `par_sort()`],
    [```rs recibir.recv()```], [Espera un mensaje: `Ok(valor)`, o `Err` si ya nadie puede enviar],
    [```rs recibir.try_recv()```], [Mira si hay mensaje, sin esperar],
    [```rs thread::available_parallelism()```], [Cuántos hilos pueden trabajar a la vez de verdad (los _cores_)],
  ),
  caption: [Más herramientas para hilos.],
  supplement: [Tabla],
)

== Async <ref-async>

Todo con Tokio (`cargo add tokio --features full`).

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [```rs tokio::select! { a = uno() => a, b = otro() => b }```], [Espera a la *primera* que termine y cancela las demás],
    [```rs timeout(Duration::from_secs(2), tarea()).await```], [Tiempo máximo: `Err` si tarda más (en `tokio::time`)],
    [```rs tokio::task::spawn_blocking(|| calcular())```], [Lanza un cálculo largo en un hilo aparte, sin parar a las tareas `async`],
    [```rs JoinSet::new()```], [Un grupo de tareas: `set.spawn(…)` y, al final, `set.join_all().await` (en `tokio::task`)],
    [```rs tokio::sync::mpsc::channel(10)```], [Un canal para tareas: `send(v).await` y `recv().await`. El 10 es cuántos mensajes caben esperando],
    [`Stream`], [Como un iterador, pero sus valores llegan poco a poco y se esperan con `.await` (librería `futures` o `tokio-stream`)],
    [```rs #[tokio::test]```], [Un test que puede ser `async`],
    [`Pin`], [Fija un _future_ en la memoria para que no se mueva. Solo aparece si escribes _futures_ a mano o los guardas en un `Box` (`Box::pin`)],
    [`reqwest`], [Librería para pedir páginas web y datos de internet con `async`],
  ),
  caption: [Más herramientas para _async_.],
  supplement: [Tabla],
)

== Unsafe <ref-unsafe>

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [```rs unsafe { … }```], [Permite dentro lo que el compilador no puede comprobar. Los préstamos se comprueban igual],
    [```rs let p = &raw const edad;```], [Crea un _raw pointer_. Es seguro; seguirlo, con `*p`, necesita `unsafe`],
    [```rs // SAFETY: …```], [Encima del bloque: explica por qué es correcto],
    [```rs #![forbid(unsafe_code)]```], [Al principio de `main.rs` o `lib.rs`: prohíbe `unsafe` en todo el _crate_],
  ),
  caption: [Lo básico de `unsafe`.],
  supplement: [Tabla],
)

== Programas de terminal <ref-terminal>

#figure(
  table(
    columns: (auto, 1fr),
    [Escribes], [Qué hace],
    [```rs env::args().skip(1)```], [Los argumentos del programa, sin su nombre],
    [```rs env::var("HOME")```], [Una variable del sistema: `Ok` con su texto o `Err` si no existe],
    [```rs env::home_dir()```], [La carpeta personal, si la encuentra (`Option<PathBuf>`)],
    [```rs ruta.join("gastos.txt")```], [Añade un nombre a una ruta, con el separador de tu sistema],
    [```rs ruta.exists()```], [¿Existe ese archivo o carpeta?],
    [```rs ruta.display()```], [Para imprimir una ruta con `{}`],
    [```rs fs::write(ruta, texto)?```], [Guarda el texto y borra lo que había],
    [```rs OpenOptions::new().append(true).open(ruta)?```], [Abre un archivo para escribir al final],
    [```rs fs::create_dir_all(ruta)?```], [Crea una carpeta, y las de encima si faltan],
    [```rs fs::remove_file(ruta)?```], [Borra un archivo],
    [```rs BufReader::new(archivo).lines()```], [Lee línea a línea, sin cargar entero un archivo enorme],
    [```rs BufWriter::new(archivo)```], [Junta muchas escrituras pequeñas y las hace de una vez: más rápido],
    [```rs std::process::exit(2)```], [Termina ya, con ese código de salida],
  ),
  caption: [Argumentos, archivos y salida.],
  supplement: [Tabla],
)

== Atributos y macros <ref-macros>

#block(sticky: true)[Un *atributo* es una nota para el compilador. Con ```rs #[…]``` habla de lo que viene justo debajo; con ```rs #![…]```, al principio de un archivo, habla del archivo entero.]

#figure(
  table(
    columns: (auto, 1fr),
    [Atributo], [Qué hace],
    [```rs #[derive(Debug)]```], [Escribe código para un struct o un enum],
    [```rs #[test]```], [Marca una función como prueba: la ejecuta `cargo test`],
    [```rs #[cfg(test)]```], [Lo de abajo solo se compila al probar],
    [```rs #[allow(dead_code)]```], [No avises si esto no se usa],
    [```rs #[must_use]```], [Avisa si alguien ignora el resultado de la función],
  ),
  caption: [Los atributos más usados.],
  supplement: [Tabla],
)

Dentro de `derive` puedes poner:

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Escribes], [Qué permite], [También necesita],
    [`Debug`], [Imprimir con `{:?}`, o con `{:#?}`, un campo por línea], [—],
    [`Clone`], [Copiar con `.clone()`], [—],
    [`Copy`], [Copiarse solo, en vez de moverse], [`Clone`],
    [`PartialEq`], [Comparar con `==` y `!=`], [—],
    [`Eq`], [Promete que todo valor es igual a sí mismo (los `f64` no pueden)], [`PartialEq`],
    [`PartialOrd`], [Comparar con `<` y `>`, campo por campo], [`PartialEq`],
    [`Ord`], [Ordenar una lista con `sort`], [`Eq`, `PartialOrd`],
    [`Hash`], [Usarlo como clave de un `HashMap`], [`Eq`],
    [`Default`], [Crear uno con valores por defecto: ```rs Libro::default()```], [—],
  ),
  caption: [Lo que se puede derivar.],
  supplement: [Tabla],
)

Todos los campos del struct deben saber hacer lo mismo: no puedes derivar `Copy` si hay un `String`, porque un `String` no se copia. Sin `derive`, tendrías que escribir el código tú: para `PartialEq`, un ```rs impl PartialEq for Punto``` con un método `eq` que compara campo a campo.

Una *macro* escribe código antes de que el programa se compile. Hay cuatro clases:

#figure(
  table(
    columns: (auto, auto, 1fr),
    [Clase], [Se usa así], [Cómo se crea],
    [Con reglas], [```rs println!("hola")```], [Con `macro_rules!`, en tu propio programa],
    [De función], [```rs sql!(…)```], [En un proyecto aparte: se usa igual que la anterior, pero hace cosas más complejas],
    [De `derive`], [```rs #[derive(Debug)]```], [En un proyecto aparte; las de las tablas ya vienen con Rust],
    [De atributo], [```rs #[tokio::main]```], [En un proyecto aparte: cambia el código de debajo],
  ),
  caption: [Las cuatro clases de macros.],
  supplement: [Tabla],
)

Las más sencillas se crean con `macro_rules!`. Por ejemplo, una macro `cuadrado!` que, al escribir ```rs cuadrado!(5)```, pone en su lugar ```rs 5 * 5```. Cómo escribirlas: #link("https://doc.rust-lang.org/book/ch20-05-macros.html")[el libro oficial, capítulo de macros].
