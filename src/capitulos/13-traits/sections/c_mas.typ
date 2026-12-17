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
