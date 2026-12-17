#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

= Punteros inteligentes

Un `String` es una ficha en el stack con un `ptr` que apunta a sus letras en el heap. Y cuando el `String` termina, borra esas letras. Es decir, no solo apunta: también cuida lo que apunta.

Un _pointer_ (puntero) es un valor que guarda una dirección de memoria. Ya conoces uno, la referencia `&`, que solo presta. Un #termino("smart-pointer")[_smart pointer_ (puntero inteligente)] es un puntero que además *hace algo más*: es dueño de lo que apunta y lo borra al terminar, lleva la cuenta de cuántos lo usan o revisa los préstamos. `String` y `Vec` ya lo son.

La biblioteca de Rust trae otros tres que verás a menudo:

- *`Box`*: guarda un valor en el heap.
- *`Rc`*: deja que un valor tenga varios dueños.
- *`RefCell`*: deja cambiar un valor aunque esté compartido.
