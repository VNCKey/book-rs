#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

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
  Escribe una función que reciba tu nombre prestado (`&str`) y devuelva su `len()`, y otra que le añada tu apellido (`&mut String`). Después, quita un `&` y lee el error que te da Rust.
]

#ya-sabes[
  La memoria tiene un stack (rápido, tamaño fijo) y un heap (para datos que crecen, como `String`). Cada valor tiene un único dueño y se borra cuando el dueño termina. Los `String` se *mueven* al asignarlos o pasarlos a una función; los tipos simples se *copian*; `.clone()` copia a propósito. Con `&` prestas para leer y con `&mut` para cambiar: muchos `&` o un solo `&mut`, nunca las dos cosas. `&str` es un texto prestado.
]

#v(1fr)

#camino-ferris([Stack y heap], [Dueño], [Mover], [Clonar], [Prestar], [&mut])
