#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_24.typ": tabla-patrones

== Patrones clásicos, adaptados a Rust

Por el libro han ido apareciendo patrones de diseño con su nombre. No son los patrones de un `match`: comparten la palabra, nada más. Los clásicos nacieron en otros lenguajes, casi siempre con clases y herencia. Rust no tiene herencia, y muchos se quedan en un enum o un _closure_:

#tabla-patrones(
  ([_Iterator_], [Recorrer algo sin saber cómo está guardado], [`next()` y `for`], <pat-iterator>),
  ([_State_], [Comportarse distinto según el estado], [Un enum y un `match`], <pat-state>),
  ([_Strategy_], [Que quien llama elija una parte del trabajo], [Un _closure_], <pat-strategy>),
  ([_Producer/Consumer_], [Unos producen y otros consumen], [Un canal], <pat-canales>),
  ([_Builder_], [Crear algo por partes], [Métodos encadenados], <pat-builder>),
  ([_Command_], [Guardar acciones como datos], [Un enum], <pat-command>),
)

Los dos últimos son nuevos.

=== _Builder_: construir por partes <pat-builder>

¿Cómo pides un café con leche y dos de azúcar? Con una función, `Cafe::new(true, 2)`, nadie sabe qué es `true`. Un #termino("builder")[_builder_ (constructor)] lo dice con métodos que se encadenan:

```rust
let cafe = Cafe::new().con_leche().azucar(2);
```

Cada método recibe el café, cambia una cosa y lo devuelve:

```rust
impl Cafe {
    fn new() -> Cafe {
        Cafe { leche: false, azucar: 0 }
    }
    fn con_leche(mut self) -> Cafe {
        self.leche = true;
        self
    }
    fn azucar(mut self, cucharadas: u32) -> Cafe {
        self.azucar = cucharadas;
        self
    }
}
```

`mut self` se queda el café para poder cambiarlo, y al final lo entrega otra vez. Lo que no pides se queda como en `new`. Muchas librerías funcionan así.

=== _Command_: guardar lo que se hace <pat-command>

¿Cómo funciona el botón de deshacer? Cada acción se guarda como un valor. En Rust, es un enum:

```rust
enum Accion {
    Sumar(i32),
    Restar(i32),
}
```

Una función mira la acción y la hace:

```rust
fn hacer(total: i32, accion: &Accion) -> i32 {
    match accion {
        Accion::Sumar(n) => total + n,
        Accion::Restar(n) => total - n,
    }
}
```

Deshacer es hacer lo contrario:

```rust
fn deshacer(total: i32, accion: &Accion) -> i32 {
    match accion {
        Accion::Sumar(n) => total - n,
        Accion::Restar(n) => total + n,
    }
}
```

Las acciones hechas van a un vector. Para deshacer, se saca la última:

```rust
let mut total = 0;
let mut hechas = Vec::new();

for accion in [Accion::Sumar(10), Accion::Restar(3)] {
    total = hacer(total, &accion);
    hechas.push(accion);
}
println!("Total: {total}");

if let Some(ultima) = hechas.pop() {
    total = deshacer(total, &ultima);
}
println!("Después de deshacer: {total}");
```

#salida("Total: 7\nDespués de deshacer: 10")

Si un día añades `Multiplicar`, el compilador te señala los dos `match` que hay que completar.
