#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Cómo lo hacen otros lenguajes

Todos los lenguajes tienen que liberar la memoria. Cambia *quién* lo hace:

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    [Lenguaje], [Quién libera la memoria], [El riesgo],
    [C, C++], [Tú, a mano], [Olvidarlo (la memoria se llena) o liberar dos veces (el programa se rompe)],
    [Java, Python, Go], [Un #termino("recolector")[recolector de basura] que limpia de vez en cuando], [Gasta tiempo y memoria mientras el programa funciona],
    [Rust], [El dueño, al terminar], [Al principio, el compilador te rechaza código hasta que aprendes las reglas],
  ),
  caption: [Quién libera la memoria en cada lenguaje.],
  supplement: [Tabla],
)

== Resumen: cinco formas de pasar un valor

#figure(
  table(
    columns: (auto, auto, 1fr),
    [Escribes], [Qué pasa], [En la cocina],
    [```rs let copia = edad;``` (con `i32`)], [*Copia*: los dos sirven], [Fotocopias la receta],
    [```rs let otro = nombre;``` (con `String`)], [*Mueve*: solo sirve `otro`], [Le das tu plato a otro],
    [```rs let otro = nombre.clone();```], [*Clona*: dos textos independientes], [Cocinas otro plato igual],
    [```rs longitud(&nombre)```], [*Presta* para leer], [Dejas que miren tu plato],
    [```rs exclamar(&mut saludo)```], [*Presta* para cambiar], [Dejas que le echen sal],
  ),
  caption: [Copiar, mover, clonar y prestar.],
  supplement: [Tabla],
)

#pruebalo[
  Crea un `String` con tu nombre. Escribe una función que lo reciba prestado (`&String`) y devuelva cuántas letras tiene, y otra que lo reciba con `&mut String` y le añada tu apellido. Después, quita un `&` y lee con calma el error que te da Rust.
]

#ya-sabes[
  La memoria tiene un stack (rápido, tamaño fijo) y un heap (para datos que crecen, como `String`). Cada valor tiene un único dueño y se borra cuando el dueño termina. Los `String` se *mueven* al asignarlos o pasarlos a una función; los tipos simples se *copian*; `.clone()` copia a propósito. Con `&` prestas para leer y con `&mut` para cambiar: muchos `&` o un solo `&mut`, nunca las dos cosas. `&str` es un texto prestado.
]
