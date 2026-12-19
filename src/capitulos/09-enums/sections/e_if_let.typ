#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

== El atajo `if let`

Si solo te importa *una* variante, un `match` entero es mucho escribir. `if let` hace lo mismo en menos líneas. Si ```rs let pan = precio("pan");```, estos dos códigos son iguales:

#block(breakable: false)[
#grid(columns: (1fr, 1fr), column-gutter: 12pt, align: top,
```rust
match pan {
    Some(euros) => {
        println!("{} €", euros);
    }
    None => {}
}
```,
```rust
if let Some(euros) = pan {
    println!("{} €", euros);
}
```)
]

Se lee: «*si* `pan` es un `Some`, llama `euros` a lo de dentro y haz esto». Si no lo es, no hace nada. También puede llevar un `else`.

Vale para cualquier enum: `if let Pedido::Enviado(numero) = pedido1 { … }`.

== Métodos en un enum <pat-state>

Un enum también puede tener un `impl` con sus métodos, igual que un struct:

```rust
impl Pedido {
    fn ha_llegado(&self) -> bool {
        match self {
            Pedido::Entregado { .. } => true,
            _ => false,
        }
    }
}
```

Lo nuevo es `{ .. }`: «lleva datos, pero aquí no me importan».

```rust
println!("{}", pedido2.ha_llegado());   // true
```

Un valor que se comporta distinto según su estado también es un patrón de diseño conocido, _State_ (estado). En otros lenguajes hace falta una clase para cada estado; en Rust, un enum y un `match`.

También puedes ponerle `#[derive(Debug)]` encima para imprimirlo con `{:?}`. Hay más patrones y métodos de `Option` en la #ver-referencia(<ref-enums>).

#pruebalo[
  Crea un enum `Semaforo` con `Rojo`, `Amarillo` y `Verde`. Dale un método `segundos` que diga con un `match` cuánto dura cada luz. Después añade `Intermitente` y mira qué te pide Rust.
]

#ya-sabes[
  Un `enum` es una lista de variantes, y cada valor es una sola: `Pedido::Enviado`. Las variantes pueden guardar datos, y los sacas con `match`, que no te deja olvidar ninguna. Para un valor que puede faltar, Rust usa `Option`: `Some(valor)` o `None`. Y si solo te importa una variante, `if let`.
]

#v(1fr)

#camino-ferris([enum], [match], [Datos], [Option], [if let])
