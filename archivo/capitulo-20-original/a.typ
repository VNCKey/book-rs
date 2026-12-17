#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

= Smart Pointers

Los Smart Pointers en Rust son fundamentales para entender cómo Rust maneja la memoria de manera segura y eficiente, sin un garbage collector.

En general, un pointer (puntero) es una variable que almacena una dirección de memoria.

En Rust, además de referencias normales `&T`, existen los Smart Pointers, que son estructuras que se comportan como punteros, pero con funcionalidad extra.

== Tipos principales de Smart Pointers

Rust trae varios smart pointers en la librería estándar `std`.

+ Box\<T\>  Heap Allocation

  - Guarda un valor en el heap en vez de en el stack.

  - Útil cuando no conoces el tamaño exacto en compilación o para evitar mover datos grandes en memoria.```rust
    fn main() {
        let x = Box::new(5);
        println!("x = {}", x);
    }
    ```
  - Se comporta como un puntero a un i32.

  - Se libera automáticamente cuando sale de scope.

  Caso típico: estructuras recursivas (como listas enlazadas) donde el compilador necesita saber el tamaño.```rust
  enum Lista {
      Nodo(i32, Box<Lista>),
      Vacio,
  }
  ```

+ Rc`<T`> Reference Counted

  - Conteo de referencias en tiempo de ejecución.

  - Permite múltiples dueños inmutables de un mismo valor.

  - Solo funciona en single-thread.```rust
    use std::rc::Rc;

    fn main() {
        let a = Rc::new(5);
        let b = Rc::clone(&a);
        let c = Rc::clone(&a);

        println!("a={}, b={}, c={}", a, b, c);
        println!("Número de referencias: {}", Rc::strong_count(&a));
    }
    ```
  Se libera cuando el contador llega a 0.

+ Arc\<T\> Atomic Reference Counted

  - Igual que `Rc<T>`, pero seguro para múltiples hilos (threads).

  - Usa operaciones atómicas, esto es un poco más lento que `Rc`.```rust
    use std::sync::Arc;
    use std::thread;

    fn main() {
        let valor = Arc::new(42);

        let mut handles = vec![];
        for _ in 0..5 {
            let v = Arc::clone(&valor);
            handles.push(thread::spawn(move || {
                println!("Valor = {}", v);
            }));
        }

        for h in handles {
            h.join().unwrap();
        }
    }
    ```

+ RefCell\<T\> Borrowing dinámico

  - Permite reglas de préstamos en tiempo de ejecución en vez de compilación.

  - Ideal cuando necesitas mutabilidad interior.```rust
    use std::cell::RefCell;

    fn main() {
        let x = RefCell::new(5);
        *x.borrow_mut() += 1;
        println!("{}", x.borrow()); // 6
    }
    ```
  Si rompes las reglas (ej. dos mutables al mismo tiempo), `panic` en runtime.

+ Rc\<RefCell\<T\>\> Patrón muy usado

  Combina múltiples dueños (Rc) con mutabilidad interior (RefCell).```rust
  use std::rc::Rc;
  use std::cell::RefCell;

  fn main() {
      let dato = Rc::new(RefCell::new(5));

      let d1 = Rc::clone(&dato);
      let d2 = Rc::clone(&dato);

      *d1.borrow_mut() += 10;
      *d2.borrow_mut() += 20;

      println!("{}", dato.borrow()); // 35
  }
  ```
Otros smart pointers útiles

- Cow<'a, T> : Copy-On-Write, evita copiar hasta que sea necesario.

- Mutex\<T\> : Exclusión mutua entre hilos.

- RwLock\<T\> : Permite múltiples lectores o un único escritor.

*¿Por qué son importantes?*

- Permiten estructuras de datos avanzadas (árboles, grafos, listas enlazadas).

- Controlan la memoria sin garbage collector.

- Son la base de concurrencia segura en Rust (Arc, Mutex, RwLock).

- Dan flexibilidad, eliges el smart pointer correcto según propietario, mutabilidad y concurrencia.
