#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Métodos con cuerpo de serie

Un _trait_ también puede traer métodos *con cuerpo*. Quien lo cumple los recibe hechos, sin escribirlos:

```rust
trait Area {
    fn area(&self) -> f64;

    fn describir(&self) -> String {
        format!("Ocupa {} m²", self.area())
    }
}
```

`describir` usa `area`, que cada tipo sí escribe. Así, `circulo.describir()` da `Ocupa 12.56 m²` sin tocar `impl Area for Circulo`.

Un tipo puede cambiarlo por el suyo: si escribe su propio `describir` dentro del `impl`, se usa ese.

== Traits de la biblioteca: `Display`

`{:?}` imprime un valor para quien programa, con `Debug`. Para imprimirlo con `{}`, como lo leerá cualquiera, el tipo tiene que cumplir el _trait_ `Display`. Ese no se puede pedir con `derive`, porque solo tú sabes cómo quieres que se vea. Se escribe así:

```rust
use std::fmt;
impl fmt::Display for Circulo {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        write!(f, "círculo de radio {}", self.radio)
    }
}
```

La firma de `fmt` se copia tal cual, como viene en la documentación de `Display`. Lo único tuyo es la línea de dentro: `write!` funciona como `println!`, pero escribe en `f`, que es donde `println!` recoge el texto.

Sin ese `impl`, Rust avisa: #raw("`Circulo` doesn't implement `std::fmt::Display`"). Con él:

```rust
println!("Tengo un {}", circulo);   // Tengo un círculo de radio 2
```

Muchos _traits_ de la biblioteca funcionan así: cumples el _trait_, y tu tipo encaja en lo que Rust ya tiene. Si cumple `Iterator` puede ir en un `for`, y si cumple `Add`, se puede sumar con `+`.

== `From`: el `?` convierte errores solo

Una función que devuelve tu propio error a veces llama a otra que falla con un error distinto. Aquí, `leer_edad` devuelve `ErrorEdad`, pero `parse` falla con `ParseIntError`, el error de la biblioteca para «este texto no es un número». Este es tu error:

```rust
use std::num::ParseIntError;

#[derive(Debug)]
enum ErrorEdad {
    NoEsNumero,
    Imposible,
}
```

Y esta, la función:

```rust
fn leer_edad(texto: &str) -> Result<u32, ErrorEdad> {
    let edad = texto.parse::<u32>()?;
    if edad > 150 {
        return Err(ErrorEdad::Imposible);
    }
    Ok(edad)
}
```

Así no compila: #raw("`?` couldn't convert the error to `ErrorEdad`"). El `?` tiene que devolver un `ErrorEdad` y tiene en la mano un `ParseIntError`.

El _trait_ `From` es la receta para convertir un tipo en otro. Si `ErrorEdad` sabe convertirse desde `ParseIntError`, el `?` usa esa receta solo:

```rust
impl From<ParseIntError> for ErrorEdad {
    fn from(_error: ParseIntError) -> ErrorEdad {
        ErrorEdad::NoEsNumero
    }
}
```

`impl From<ParseIntError> for ErrorEdad` se lee «así se crea un `ErrorEdad` a partir de un `ParseIntError`». El `_` delante de `_error` le dice a Rust que no usamos ese valor, y así no avisa. Ahora `leer_edad` compila sin cambiar ni una letra:

```rust
println!("{:?}", leer_edad("30"));
println!("{:?}", leer_edad("treinta"));
println!("{:?}", leer_edad("200"));
```

#salida("Ok(30)\nErr(NoEsNumero)\nErr(Imposible)")

Cada error que viene de fuera se convierte en uno tuyo en un solo sitio, el `impl From`, y cada `?` del programa lo aprovecha. Es lo que hacen los programas grandes de Rust para tener un único tipo de error.

== Convertir valores: `From`, `Into` y `TryFrom`

`From` no es solo para errores. Ya lo usaste sin saberlo: `String::from("hola")` funciona porque `String` cumple `From<&str>`. Y sirve también para tus tipos. Con los `Metros` y los `Pies` que no se podían confundir, la conversión queda escrita en un solo sitio:

```rust
impl From<Pies> for Metros {
    fn from(pies: Pies) -> Metros {
        Metros(pies.0 * 0.3048)
    }
}
```

```rust
let altura = Metros::from(Pies(1000.0));
println!("{} metros", altura.0);   // 304.8 metros
```

=== `Into`: el mismo camino, escrito al revés

Cuando cumples `From`, Rust te regala `into`. Hace la misma conversión, pero se escribe desde el valor que tienes:

```rust
let altura: Metros = Pies(1000.0).into();
```

Se lee «convierte estos pies en lo que haga falta». Lo que hace falta lo dice el tipo de la izquierda, `Metros`: sin él, Rust no sabría a qué convertir. Escribe siempre `From`; `Into` llega solo.

=== `TryFrom`: cuando la conversión puede fallar <pat-parse>

No todo cabe en todas partes: un `u8` solo guarda números del 0 al 255. Para esos casos está `TryFrom`, que devuelve un `Result`:

```rust
let puntos: i32 = 300;
println!("{:?}", u8::try_from(200));      // Ok(200)
println!("{:?}", u8::try_from(puntos));   // Err: 300 no cabe
```

El segundo imprime `Err(TryFromIntError(PosOverflow))`: _overflow_ es «desbordarse», y _Pos_, que se pasa por arriba.

Rust también tiene un atajo, `as`, que convierte sin preguntar: `puntos as u8` da *44*. No avisa: corta el número y sigue. Si un valor puede no caber, usa `try_from` y decide tú qué hacer con el error.

Tus tipos también pueden cumplirlo. Una `Edad` que no acepta números imposibles:

```rust
struct Edad(u32);

impl TryFrom<u32> for Edad {
    type Error = String;
    fn try_from(numero: u32) -> Result<Edad, String> {
        if numero > 150 {
            Err(format!("{} años es imposible", numero))
        } else {
            Ok(Edad(numero))
        }
    }
}
```

`type Error = String` dice qué devuelve si falla. Ahora es imposible crear una `Edad` de 200 años sin enterarte:

```rust
if let Err(motivo) = Edad::try_from(200) {
    println!("{}", motivo);   // 200 años es imposible
}
```

Comprobar el dato una vez, al crearlo, y guardar el resultado en un tipo es una costumbre muy de Rust. Se llama _parse, don't validate_ (convierte, no solo compruebes).

Igual que `From` trae `into`, `TryFrom` trae `try_into`.

