#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_09.typ": idea-propiedad

= Propiedad y préstamos

Cada variable que creas ocupa un sitio en la memoria. Pero ¿qué pasa con ese sitio cuando la variable ya no se usa?

Alguien tiene que liberarlo, para que otros datos puedan usarlo. Y hay que hacerlo bien: si nunca se libera, la memoria se va llenando hasta que se acaba; si se libera antes de tiempo, el programa acaba leyendo datos que ya no existen.

Rust resuelve esto con dos reglas, que dan nombre a este capítulo:

- *Propiedad* (_ownership_): cada dato tiene un dueño (_owner_), la variable que lo guarda. Solo hay un dueño a la vez, y cuando el dueño termina, el dato se borra.
- *Préstamo* (_borrowing_): otra parte del programa puede usar un dato sin quedárselo. El dueño sigue siendo el mismo.

El compilador revisa estas reglas antes de que el programa se ejecute: si alguna no se cumple, no compila. A cambio, Rust gana tres cosas:

- *La memoria se libera sola.* Rust sabe, al compilar, la línea exacta en la que termina cada dueño, y pone ahí la limpieza. Tú no escribes nada.
- *Sin errores de memoria.* Ningún dato se borra dos veces ni se usa después de borrado.
- *Sin pausas.* No hace falta nada extra vigilando la memoria mientras tu programa funciona.

#idea-propiedad

Es lo más característico de Rust, y lo que más cuesta al principio. Vamos despacio y con dibujos.
