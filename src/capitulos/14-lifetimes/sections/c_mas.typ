#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Por qué casi nunca lo escribes

Esta función también devuelve un préstamo, y compila sin `'a`:

```rust
fn primera_palabra(texto: &str) -> &str {
    texto.split(' ').next().unwrap_or("")
}
```

Recibe un solo préstamo, así que el resultado solo puede venir de `texto`: no hay duda. En casos así, Rust pone los _lifetimes_ por ti. Lo mismo pasa con los métodos que reciben `&self`: lo que devuelven se presta de `self`.

Solo hace falta escribirlos cuando hay dudas, como en `mas_largo`, con dos préstamos de entrada. Las reglas exactas están en la #ver-referencia(<ref-lifetimes>).

== Structs que guardan un préstamo

Un struct puede guardar un texto prestado en vez de tener su propio `String`. Entonces necesita un `'a`:

```rust
struct Extracto<'a> {
    frase: &'a str,
}
```

Se lee: «un `Extracto` no puede vivir más que el texto que guarda en `frase`». Sin `'a`, Rust da el mismo error, #raw("missing lifetime specifier").

```rust
let libro = String::from("Érase una vez. Había un cangrejo.");
let primera = libro.split('.').next().unwrap();
let extracto = Extracto { frase: primera };   // Érase una vez
```

`extracto` no copia el texto, lo toma prestado de `libro`, así que `libro` tiene que vivir más. Si no necesitas ahorrar esa copia, guarda un `String`: el struct es su dueño, y no hay `'a`.

== `'static`: vive todo el programa

Hay un _lifetime_ con nombre propio: `'static`. Un texto entre comillas lo tiene, porque va guardado dentro del propio ejecutable y existe mientras el programa funcione:

```rust
let saludo: &'static str = "vivo siempre";
```

#error-comun[
  A veces un error sugiere poner `'static`. No lo pongas para callar al compilador: casi siempre el problema es que un dueño se borra demasiado pronto. Haz que viva más, o usa un `String`.
]
