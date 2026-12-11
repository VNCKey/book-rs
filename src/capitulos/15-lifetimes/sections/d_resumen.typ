#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

== ¿Y en otros lenguajes?

- En *C* y *C++*, nadie lo comprueba: puedes usar un puntero a memoria ya borrada, y el programa lee basura o se cuelga. Es un fallo de seguridad muy común (_use after free_).
- *Java*, *Python* o *Go* lo evitan con un _garbage collector_, que no borra nada mientras alguien lo use. Funciona, pero gasta memoria y tiempo mientras el programa funciona.
- *Rust* lo comprueba al compilar, con los _lifetimes_. No necesita _garbage collector_, y el programa no paga nada por ello.

#pruebalo[
  Escribe `fn mas_corto<'a>(a: &'a str, b: &'a str) -> &'a str`, que devuelva el texto más corto. Llámala con dos `String` creados en el mismo bloque e imprime el resultado. Después crea uno dentro de unas llaves `{ }`, usa el resultado fuera y lee el error.
]

#ya-sabes[
  El _lifetime_ de una variable va de donde se crea a la `}` donde se borra. Un préstamo no puede vivir más que su dueño, y el _borrow checker_ lo comprueba al compilar. Cuando una función devuelve un préstamo y no está claro de quién, se escribe `'a`: `&'a str` vive, al menos, `'a`. Casi siempre Rust lo deduce solo. Un struct que guarda un préstamo lleva `<'a>`, y `'static` vive todo el programa.
]

#v(1fr)

#camino-ferris([Vida], [Préstamo], [\'a], [Struct \<'a>], [\'static])
