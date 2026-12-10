#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

== Resumen: qué colección usar

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Si quieres…], [Usa], [Ejemplo],
    [Unos pocos valores que nunca cambian de número], [Un array `[i32; 3]`], [Los días de la semana],
    [Una lista que crece o encoge, en orden], [`Vec`], [Las tareas pendientes],
    [Un texto que se puede cambiar], [`String`], [Un mensaje que vas armando],
    [Buscar un valor por su nombre], [`HashMap`], [La nota de cada alumno],
  ),
  caption: [Cuándo usar cada colección.],
  supplement: [Tabla],
)

#pruebalo[
  Haz un `Vec` con tus cinco comidas favoritas y recórrelo con `for` para imprimirlas numeradas. Después, cuenta cuántas veces aparece cada letra en tu nombre con un `HashMap` (pista: `chars()` y `entry`). Prueba a pedir `comidas[10]` y lee el error.
]

#ya-sabes[
  Un `Vec` es una lista que crece: `vec![]`, `push`, `pop`, `v[i]` y `len()`. Por dentro es la misma ficha que un `String` (`ptr`, `len`, `cap`), y cuando se llena busca un sitio más grande. `get` devuelve un `Option`: `Some(valor)` o `None`, que se abre con `match`. Un `String` guarda bytes en UTF-8: `len()` cuenta bytes y `chars()` recorre símbolos. Un `HashMap` guarda pares clave → valor: `insert`, `get`, `entry` y `for (clave, valor) in &mapa`.
]

#v(1fr)

#camino-ferris([Vec], [get y Option], [String], [Bytes], [HashMap])
