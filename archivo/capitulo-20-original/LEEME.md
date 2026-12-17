# Capítulo 20 original (Smart Pointers)

Copia del capítulo antes de reescribirlo (dic. 2026). Qué pasó con cada cosa:

- Qué es un puntero y un _smart pointer_, `Box` (valor en el heap, lista recursiva), `Rc` (varios dueños, `Rc::strong_count`), `RefCell` (`borrow`, `borrow_mut`, pánico si se rompen las reglas) y `Rc<RefCell<T>>`: en el capítulo, con ejemplos nuevos (`puntos`, `Lista`, `receta`, `compra`) y figuras (`src/figuras/capitulo_20.typ`).
- `Arc` con hilos, `Mutex` y `RwLock`: van en el capítulo de concurrencia (ya estaban allí); aquí solo se nombran en la tabla «Cuál usar».
- `Cow`, `Weak`, `Cell` y `try_borrow_mut`: Referencia rápida (`ref-punteros`).
- La lista «¿Por qué son importantes?»: resumida en la introducción y en «¿Y en otros lenguajes?».
