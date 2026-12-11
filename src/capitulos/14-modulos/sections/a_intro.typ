#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_17.typ": niveles, privado

= Módulos

Un programa pequeño cabe en `src/main.rs`. Pero cuando crece, un solo archivo con cientos de funciones se vuelve difícil de leer y de cambiar. ¿Cómo se ordena?

Rust lo organiza en tres niveles, uno dentro de otro:

- *_Package_* (paquete): el proyecto que crea `cargo new`, con su `Cargo.toml`.
- *_Crate_*: lo que el compilador convierte en una pieza. Puede ser un *programa*, con `src/main.rs`, o una *librería*, con `src/lib.rs`: código para que lo usen otros programas.
- *#termino("modulo")[Módulo]*: un cajón con nombre dentro de un _crate_, que agrupa funciones, structs y enums que van juntos. Un módulo puede tener otros dentro.

#niveles

== Crear un módulo: `mod`

Un módulo se crea con `mod`, su nombre y un bloque. Esta tienda guarda en el módulo `precios` todo lo que tiene que ver con calcular precios:

```rust
mod precios {
    pub fn con_iva(precio: f64) -> f64 {
        precio * (1.0 + iva())
    }

    fn iva() -> f64 {
        0.21
    }
}

fn main() {
    println!("{}", precios::con_iva(100.0));
}
```

#salida("121")

Desde fuera, las cosas del módulo se nombran con su _path_ (ruta): el módulo, `::` y el nombre, como en `precios::con_iva`. Es el mismo `::` de `String::from`.

== Privado por defecto: `pub`

Todo lo que hay en un módulo es *privado*: solo se puede usar dentro de él. Para que se pueda usar desde fuera, se pone `pub` (de _public_, público) delante. Aquí `con_iva` es pública e `iva` no:

#privado

#error-comun[
  #raw("function `iva` is private"): llamaste a `precios::iva()` desde fuera del módulo. Si de verdad hace falta fuera, ponle `pub`.
]

¿Para qué ocultar `iva`? Quien usa el módulo solo necesita `con_iva`. Si mañana el IVA se calcula de otra forma, cambias `iva` por dentro, y nada de fuera se rompe. Lo público es la promesa; lo privado, cómo se cumple.

En un struct, `pub struct` lo hace público, pero *cada campo* sigue siendo privado si no lleva su propio `pub`. Así el módulo decide qué datos se pueden tocar desde fuera:

```rust
mod tienda {
    pub struct Producto {
        pub nombre: String,   // se puede leer y cambiar desde fuera
        precio: f64,          // solo desde dentro del módulo
    }
}
```

Por eso, desde fuera, `Producto { … }` no compila: \
#raw("field `precio` of struct `Producto` is private") \
Hace falta un `pub fn new` dentro del módulo. En un enum basta con `pub enum`: sus variantes son públicas.

== Rutas largas y `use`

Un módulo puede tener otros dentro. `ofertas` está dentro de `precios`, así que su ruta es `precios::ofertas`:

```rust
mod precios {
    // … con_iva e iva, como antes
    pub mod ofertas {
        pub fn rebajado(precio: f64) -> f64 {
            super::con_iva(precio) * 0.9
        }
    }
}
```

`super::` sube un nivel, al módulo que lo contiene: desde `ofertas`, `super::con_iva` es la `con_iva` de `precios`. Y `crate::` empieza siempre desde arriba, la raíz del _crate_: `crate::precios::con_iva` vale desde cualquier sitio.

Escribir la ruta entera cada vez cansa. `use` crea un atajo: después de esta línea, `rebajado` basta.

```rust
use precios::ofertas::rebajado;
fn main() {
    println!("{}", rebajado(100.0));   // 108.9
}
```
