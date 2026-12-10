#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_09.typ": prestamo, prestar-a-funcion, reglas-prestamo, desreferencia

== Prestar: las referencias

Un préstamo deja usar un valor *sin dárselo a nadie*. Se escribe con `&` delante: `&nombre` significa «te presto `nombre`». Lo que recibes se llama #termino("referencia")[_referencia_], y su tipo lleva también `&`: si `nombre` es un `String`, `&nombre` es un `&String`.

```rust
let nombre = String::from("Ana");
let texto = &nombre;                  // texto toma prestado nombre
println!("{} y {}", nombre, texto);   // los dos sirven
```

#salida("Ana y Ana")

Al mover, `nombre` dejaba de servir. Al prestar, *los dos sirven*, porque `nombre` no ha dado nada: solo lo ha prestado.

#prestamo

Una referencia también es una dirección: `texto` guarda `0x7f20`, el sitio donde está la ficha de `nombre`, y la sigue para leer las letras. Las letras siguen siendo de `nombre`, que nunca dejó de ser el dueño.

=== Prestar a una función

Lo más común es prestar un valor a una función. El parámetro lleva `&` en su tipo, y al llamar a la función pones `&` delante del valor:

```rust
fn longitud(texto: &String) -> usize {
    texto.len()
}

fn main() {
    let nombre = String::from("Ana");
    let largo = longitud(&nombre);   // presta nombre; no lo mueve
    println!("{} tiene {} letras", nombre, largo);  // sigue siendo tuyo
}
```

#salida("Ana tiene 3 letras")

#prestar-a-funcion

La función solo *mira* el texto. Cuando termina, el préstamo se acaba y `nombre` sigue intacto. Un aviso: `len()` cuenta _bytes_, y las letras con tilde o la `ñ` ocupan dos, así que «José» daría 5.

=== `&str`: un texto prestado

Los textos entre comillas que usas desde tu primer programa, como `"¡Hola, mundo!"`, también tienen un tipo: `&str`. Ahora puedes leerlo: `&` es «prestado» y `str` es «texto». Ese texto va guardado dentro del propio programa, y lo que usas es un préstamo de él.

```rust
fn saludar(nombre: &str) {
    println!("Hola, {}", nombre);
}

fn main() {
    saludar("Luis");                      // un texto entre comillas
    let nombre = String::from("Ana");
    saludar(&nombre);                     // un String prestado también vale
}
```

#salida("Hola, Luis\nHola, Ana")

Una función que solo necesita *leer* un texto suele pedir `&str`: así acepta tanto textos entre comillas como `String` prestados.

=== Prestar para cambiar: `&mut`

Un préstamo normal es de solo lectura. Si intentas cambiar algo a través de él, Rust no te deja (`cannot borrow as mutable`). Para prestar *con permiso para cambiar*, usa `&mut`:

```rust
fn exclamar(texto: &mut String) {
    texto.push_str("!");
}

fn main() {
    let mut saludo = String::from("Hola");
    exclamar(&mut saludo);
    println!("{}", saludo);    // Hola!
}
```

Fíjate en los tres sitios: la variable es `mut`, el préstamo es `&mut saludo` y el parámetro es `&mut String`. Rust quiere que se vea a simple vista quién puede cambiar qué.

Con un número pasa lo mismo, con un detalle: para cambiar *el valor prestado* (y no la flecha), se pone `*` delante:

```rust
fn sumar_uno(n: &mut i32) {
    *n += 1;              // *n es «el número al que apunta n»
}

fn main() {
    let mut puntos = 10;
    sumar_uno(&mut puntos);
    println!("{}", puntos);   // 11
}
```

#desreferencia

=== Las reglas del préstamo

Piensa en un documento compartido: muchas personas pueden *leerlo* a la vez sin problema, pero si alguien lo está *editando*, nadie más debería tocarlo, ni siquiera para leer, porque leería algo a medio cambiar. Rust aplica exactamente eso:

#reglas-prestamo

- Puedes tener *muchos* préstamos `&` a la vez.
- O *uno solo* `&mut`.
- Nunca las dos cosas al mismo tiempo.

Un préstamo dura hasta la última línea en la que se usa. Por eso esto sí funciona: cuando empieza el `&mut` (en morado), los dos `&` (en azul) ya no se usan más.

#resaltado("let mut doc = String::from(\"Hola\");\nlet lector1 = &doc;\nlet lector2 = &doc;\nprintln!(\"{} {}\", lector1, lector2);   // última vez que se usan\nlet editor = &mut doc;   // ahora sí: no queda ningún & activo\neditor.push_str(\"?\");", (
  (line: 2, start: 5, end: 18, fill: rgb("#3d8ed9")),
  (line: 3, start: 5, end: 18, fill: rgb("#3d8ed9")),
  (line: 4, start: 19, end: 34, fill: rgb("#3d8ed9")),
  (line: 5, start: 5, end: 21, fill: rgb("#d742f5")),
  (line: 6, start: 1, end: 6, fill: rgb("#d742f5")),
))

#error-comun[
  #raw("cannot borrow `doc` as mutable"): hay otro préstamo que todavía se usa. Termina de usar el primero antes de crear el segundo.
]

Y una última regla: un préstamo no puede durar más que su dueño, porque apuntaría a la nada. El error es `does not live long enough`, y tiene su propio capítulo, el de los _lifetimes_.
