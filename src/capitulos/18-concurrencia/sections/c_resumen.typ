#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

== ¿Y en otros lenguajes?

- En *C* y *C++*, dos hilos pueden cambiar el mismo dato sin candado, y el programa compila. El fallo aparece solo a veces, y a menudo cuando el programa ya está en manos de la gente.
- *Java* tiene candados (`synchronized`), pero nada te obliga a usarlos.
- *Python*, en su versión habitual, tiene un candado global (_GIL_) que deja trabajar a un solo hilo a la vez.
- *Go* anima a usar canales, como los de Rust, pero no impide compartir datos sin candado.

En Rust, si compartes un dato entre hilos sin `Arc` y `Mutex` (o algo parecido), *no compila*. Lo que Rust no evita es que dos hilos se queden esperándose el uno al otro para siempre, cada uno con un candado que el otro necesita (un _deadlock_): eso sigue siendo cosa tuya.

Los hilos sirven para repartir trabajo entre los _cores_. Para un programa que pasa casi todo el tiempo *esperando* (respuestas de la red, archivos), hay otra herramienta: `async`, el tema del capítulo siguiente.

Más herramientas (`RwLock`, números atómicos, `thread::scope` para prestar datos a hilos sin `move`) están en la #ver-referencia(<ref-concurrencia>).

#pruebalo[
  Crea un `Arc<Mutex<Vec<i32>>>` vacío. Lanza cinco hilos, y que cada uno añada su número (del 1 al 5) con `push`. Espera a todos con `join` e imprime el vector. Ejecútalo varias veces: ¿sale siempre en el mismo orden?
]

#ya-sabes[
  Un hilo hace una tarea a la vez que las demás: se crea con `thread::spawn` y se espera con `join`. `move` le da al hilo la propiedad de lo que usa. Para compartir un dato, `Arc` da varios dueños y `Mutex` deja tocarlo a un solo hilo a la vez, con `lock()`. Los canales (`mpsc`) mandan valores de un hilo a otro. Rust comprueba todo al compilar, con los _traits_ `Send` y `Sync`.
]

#v(1fr)

#camino-ferris([spawn], [join], [move], [Arc y Mutex], [Canales])
