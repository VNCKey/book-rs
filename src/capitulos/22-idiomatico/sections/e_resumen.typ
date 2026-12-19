#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

== ¿Y cuándo no?

Un patrón es una herramienta, no una medalla. Un struct de dos campos no necesita un _builder_, y un programa de cincuenta líneas puede llevar algún `clone()` sin que pase nada. Empieza por lo más sencillo que funcione, y cambia cuando el código te lo pida: cuando repitas algo por tercera vez, o cuando el mismo error vuelva.

Para acostumbrarte, `cargo clippy` conoce muchas de estas costumbres y te las recuerda. Y en los #link(<recursos>)[recursos] del final están los catálogos que mantiene la comunidad, con muchos más patrones.

En otros lenguajes existe la misma idea. Al código que suena a Python se le llama _pythonic_. Lo que cambia en Rust es cuánto ayuda el compilador: muchas buenas costumbres no hay que recordarlas, porque la otra forma no compila.

#pruebalo[
  Escribe un semáforo con _typestate_: tres tipos, `Rojo`, `Verde` y `Ambar`, cada uno con un método `siguiente(self)` que devuelve el que toca. Pon `cruzar(&self)` solo en `Verde`. Después intenta cruzar en rojo y lee el error.
]

#ya-sabes[
  El código idiomático sigue las costumbres de los _rustaceans_: prestar antes que clonar, `?` antes que `unwrap()`, un dueño antes que `Rc<RefCell<T>>`. Las funciones piden `&str` y `&[T]`, y los nombres avisan (`as_`, `to_`, `into_`). `Default` rellena lo que no dices, y `mem::take` saca un valor sin clonarlo. Un _builder_ construye por partes, y un enum guarda acciones que se pueden deshacer. Y con buenos tipos, lo incorrecto no compila.
]

#v(1fr)

#camino-ferris([Menos clone], [Nombres], [Default], [Clásicos], [Idiomáticos])
