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
