#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

== Cuál usar

#figure(
  table(
    columns: (1fr, auto),
    [Si quieres…], [Usa],
    [Guardar un valor en el heap, o un tipo que se contiene a sí mismo], [`Box<T>`],
    [Tipos distintos en un mismo vector], [`Vec<Box<dyn Area>>`],
    [Que un valor tenga varios dueños, solo para leer], [`Rc<T>`],
    [Que varios dueños puedan cambiarlo], [`Rc<RefCell<T>>`],
    [Lo mismo, pero entre hilos], [`Arc<T>` y `Mutex<T>`],
  ),
  caption: [Qué puntero inteligente usar.],
  supplement: [Tabla],
)

== ¿Y en otros lenguajes?

- En *C*, reservas y liberas la memoria del heap a mano (`malloc` y `free`). Si te olvidas, la memoria se llena; si liberas dos veces, el programa falla.
- *C++* tiene `unique_ptr`, parecido a `Box`, y `shared_ptr`, parecido a `Rc`. Pero nada te impide seguir usando un puntero viejo.
- En *Java* o *Python*, casi todo se comparte, y el _garbage collector_ decide cuándo borrar.
- En *Rust* eliges el puntero según lo que necesitas, y el compilador comprueba que lo usas bien.

Otros punteros (`Weak`, para que dos `Rc` no se apunten en círculo y nunca se borren; `Cell`; `Cow`) están en la #ver-referencia(<ref-punteros>).

#pruebalo[
  Crea un marcador compartido: un `Rc<RefCell<i32>>` que empieza en 0, y dos dueños más, `equipo_a` y `equipo_b`. Que cada uno sume puntos con `*equipo_a.borrow_mut() += 3`. Imprime el marcador y cuántos dueños tiene. Después pide un `borrow()` y, sin soltarlo, un `borrow_mut()`, y lee el pánico.
]

#ya-sabes[
  Un _smart pointer_ apunta a un valor y además hace algo más, como borrarlo al terminar. `Box` guarda un valor en el heap y permite tipos que se contienen a sí mismos; con `dyn`, tipos distintos en un mismo vector. `Drop` es lo que pasa justo antes de borrar un valor. `Rc` da varios dueños a un valor y lo borra cuando la cuenta llega a 0; solo deja leer. `RefCell` deja cambiar un valor compartido con `borrow_mut()`, pero revisa las reglas mientras el programa funciona: si las rompes, pánico.
]

#v(1fr)

#camino-ferris([Box], [dyn], [Drop], [Rc], [RefCell], [Cuál usar])
