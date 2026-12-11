#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_15.typ": copias

== Qué hace el compilador

Un genérico no existe tal cual en tu programa compilado. Al compilar, Rust mira con qué tipos lo usas y escribe una *copia* para cada uno, con el hueco ya relleno. Se llama _monomorphization_ (monomorfización: «hacer de una sola forma»).

#copias

Por eso un genérico es *igual de rápido* que la función escrita a mano: cuando el programa funciona, ya no hay huecos que rellenar. El precio se paga antes: el compilador tarda un poco más, y el ejecutable crece un poco con cada copia.

== El límite: ¿qué se puede hacer con un `T`?

Esta función debería devolver el mayor de dos valores, pero no compila:

```rust
fn mayor<T>(a: T, b: T) -> T {
    if a > b { a } else { b }
}
```

#error-comun[
  #raw("binary operation `>` cannot be applied to type `T`"): `T` puede ser *cualquier* tipo, también uno que no se puede comparar (un `Punto`, por ejemplo). Rust no deja usar `>` sin saber que funciona para todos.
]

El propio error da la solución: \
#raw("help: consider restricting type parameter `T` with trait `PartialOrd`") \
Es decir, poner una condición al hueco: «`T` puede ser cualquier tipo *que se pueda comparar*».

```rust
fn mayor<T: PartialOrd>(a: T, b: T) -> T {
    if a > b { a } else { b }
}
```

Ahora `mayor(3, 8)` da `8`, y `mayor("ana", "luis")` da `"luis"`. `PartialOrd` es un _trait_: una lista de cosas que un tipo sabe hacer. Los _traits_ son el tema del capítulo siguiente.
