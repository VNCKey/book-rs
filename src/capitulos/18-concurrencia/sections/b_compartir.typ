#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_21.typ": carrera

== Compartir un dato: `Arc` y `Mutex`

¿Y si diez hilos tienen que sumar 1 al mismo contador? Hay dos problemas:

- *Un valor tiene un solo dueño.* Si el contador se mueve a un hilo, los otros nueve se quedan sin él.
- *Si dos hilos lo cambian a la vez, una suma se puede perder.* Los dos leen el mismo número, los dos le suman 1, y los dos escriben el mismo resultado.

#carrera

Rust lo resuelve con dos piezas de la biblioteca, una dentro de la otra:

- `Mutex` (de _mutual exclusion_, exclusión mutua) es un candado. Para tocar el valor de dentro hay que llamar a `lock()`, y solo un hilo lo puede tener: los demás esperan. El candado se suelta solo, al final del bloque.
- `Arc` (de _Atomic Reference Counted_) permite *varios dueños*. `Arc::clone` no copia el valor: crea otro dueño del mismo, y lleva la cuenta. Cuando el último dueño termina, el valor se borra.

```rust
use std::sync::{Arc, Mutex};
use std::thread;
fn main() {
    let contador = Arc::new(Mutex::new(0));
    let mut hilos = vec![];
    for _ in 0..10 {
        let contador = Arc::clone(&contador);
        hilos.push(thread::spawn(move || {
            let mut numero = contador.lock().unwrap();
            *numero += 1;
        }));
    }
    for hilo in hilos {
        hilo.join().unwrap();
    }
    println!("Total: {}", *contador.lock().unwrap());
}
```

Cada vuelta del primer `for` crea un dueño nuevo con `Arc::clone` y lo mueve a un hilo con `move`. Dentro, `lock()` espera su turno y da acceso al número (`*numero`, como con un préstamo `&mut`). Al terminar el _closure_, el candado se suelta. El segundo `for` espera a los diez hilos.

#salida("Total: 10")

#error-comun[
  #raw("`Rc<i32>` cannot be sent between threads safely"): `Rc` también permite varios dueños, pero su cuenta no es segura entre hilos. Rust lo sabe porque `Rc` no cumple el _trait_ `Send` («se puede mandar a otro hilo»). Usa `Arc`.
]

`Send` y `Sync` son _traits_ que Rust pone solo a los tipos seguros entre hilos. Así es como el compilador detiene el código peligroso: no por magia, sino comprobando _traits_.

== Mandar mensajes: canales

Otra forma de trabajar entre hilos es no compartir nada y *mandarse mensajes*. Un canal tiene dos extremos: uno para enviar y otro para recibir. `mpsc::channel()` crea los dos:

```rust
use std::sync::mpsc;
use std::thread;
fn main() {
    let (enviar, recibir) = mpsc::channel();
    thread::spawn(move || {
        for nota in [7, 9, 5] {
            enviar.send(nota).unwrap();
        }
    });
    for nota in recibir {
        println!("Recibida: {}", nota);
    }
}
```

El hilo se queda con `enviar` y manda tres notas. `main` las recibe con un `for`, que espera cada mensaje y termina cuando el hilo acaba y `enviar` se borra. `send` *mueve* el valor: lo que se envía deja de ser de quien lo envía, así que dos hilos nunca tocan lo mismo.

#salida("Recibida: 7\nRecibida: 9\nRecibida: 5")

`mpsc` significa _multiple producer, single consumer_: varios pueden enviar (con `enviar.clone()`), pero solo uno recibe.
