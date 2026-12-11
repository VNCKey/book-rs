#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

== ¿Y en otros lenguajes?

- *Java* y *C\#* también tienen genéricos. Java los borra al compilar (_type erasure_): queda una sola versión que trabaja con objetos, y algunos fallos solo se ven con el programa en marcha.
- *C++* tiene _templates_ (plantillas), que hacen copias como Rust. Pero comprueba cada copia al usarla, y sus errores pueden ser muy largos. Rust comprueba la función genérica una vez, con sus condiciones: si compila, sirve para todos los tipos que las cumplen.
- *Python* y *JavaScript* no los necesitan: no comprueban tipos antes de ejecutar. Un fallo de tipo aparece con el programa en marcha.

#pruebalo[
  Escribe un struct `Caja<T>` con un campo `valor: T` y un método `abrir(self) -> T` que devuelva el valor. Crea una `Caja` con un número y otra con un texto, y ábrelas. Después añade, solo para `Caja<i32>`, un método `doble` que devuelva el valor por dos.
]

#ya-sabes[
  Un genérico es código con un hueco para un tipo: `<T>` lo anuncia y `T` va donde iría el tipo. Sirve en funciones, structs (`Punto<T>`), métodos (`impl<T>`) y enums (`Option<T>`, `Result<T, E>`). Al compilar, Rust hace una copia para cada tipo que usas, así que no cuesta nada al ejecutar. Para hacer algo con un `T` (como compararlo) hay que ponerle una condición: `T: PartialOrd`.
]

#v(1fr)

#camino-ferris([\<T>], [Punto\<T>], [impl\<T>], [Option\<T>], [Copias])
