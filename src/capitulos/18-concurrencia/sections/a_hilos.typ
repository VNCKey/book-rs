#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_21.typ": dos-hilos

= Concurrencia

El procesador de tu computadora, el cocinero de la cocina, en realidad son varios: casi todos tienen 4, 8 o más _cores_ (núcleos), y cada uno trabaja por su cuenta. Pero un programa normal usa solo uno. ¿Cómo se reparten las tareas entre todos?

Con hilos. Un #termino("hilo")[_thread_ (hilo)] es una tarea que el programa hace *a la vez* que las demás. Cada programa empieza con uno, el de `main`, y puede crear más. Hacer varias cosas al mismo tiempo se llama _concurrency_ (concurrencia).

El peligro está en los datos compartidos. Si dos hilos cambian el mismo valor a la vez, el resultado puede salir mal, y solo a veces: son los fallos más difíciles de encontrar. Rust no deja compilar ese código. Se le llama _fearless concurrency_: concurrencia sin miedo.

== Crear un hilo: `thread::spawn`

`thread::spawn` crea un hilo, que ejecuta el _closure_ que le pasas (`||`, sin nada entre las barras, es un _closure_ sin parámetros). Aquí, el hilo y `main` cuentan hasta 3 a la vez. `thread::sleep` los hace esperar un momento en cada vuelta, para que se note:

```rust
use std::thread;
use std::time::Duration;
fn main() {
    let hilo = thread::spawn(|| {
        for i in 1..=3 {
            println!("hilo: {}", i);
            thread::sleep(Duration::from_millis(10));
        }
    });
    for i in 1..=3 {
        println!("main: {}", i);
        thread::sleep(Duration::from_millis(10));
    }
    hilo.join().unwrap();
}
```

`spawn` devuelve un valor para controlar el hilo. Su método `join` *espera* a que el hilo termine: sin él, cuando `main` acaba, el programa entero acaba, y el hilo con él, aunque no haya terminado. `join` devuelve un `Result` (`Err` si el hilo tuvo un `panic!`), y de ahí el `unwrap`.

#dos-hilos

#salida("main: 1\nhilo: 1\nmain: 2\nhilo: 2\nhilo: 3\nmain: 3")

Ejecútalo varias veces: el orden cambia. Cada hilo va a su ritmo, y es el sistema operativo el que decide cuál trabaja en cada momento.

== Llevar datos al hilo: `move`

El _closure_ de un hilo puede usar variables de fuera, pero no prestadas:

```rust
let notas = vec![7, 9, 5];
let hilo = thread::spawn(|| {
    println!("{:?}", notas);
});
```

#error-comun[
  #raw("closure may outlive the current function, but it borrows `notas`"): el hilo podría vivir más que `notas`, y entonces el préstamo apuntaría a la nada. Es la regla de los _lifetimes_. La ayuda da la solución: #raw("use the `move` keyword").
]

`move` delante del _closure_ le da al hilo la *propiedad* de lo que usa. `notas` se mueve al hilo, y vive tanto como él:

```rust
let hilo = thread::spawn(move || {
    println!("{:?}", notas);
});
```

Después, `main` ya no puede usar `notas`: ahora es del hilo.
