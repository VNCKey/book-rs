#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_20.typ": varios-duenos

== `Rc`: varios dueños

La propiedad tiene una regla clara: *un solo dueño*. Casi siempre es lo que quieres. Pero a veces un valor pertenece de verdad a varios: una receta que comparten Ana y Luis. ¿Quién la borra? Ninguno por separado: hay que borrarla cuando *ya nadie* la use.

Para eso está `Rc` (de _Reference Counted_, con cuenta de referencias). Guarda el valor en el heap y *cuenta sus dueños*:

```rust
use std::rc::Rc;

fn main() {
    let receta = Rc::new(String::from("tortilla"));
    let ana = Rc::clone(&receta);
    let luis = Rc::clone(&receta);

    println!("{} {} {}", receta, ana, luis);
    println!("Dueños: {}", Rc::strong_count(&receta));
}
```

#salida("tortilla tortilla tortilla\nDueños: 3")

`Rc::clone` no copia el texto: crea *otro dueño* del mismo texto y suma 1 a la cuenta. `Rc::strong_count` dice cuántos hay:

#varios-duenos

Cuando un dueño termina, la cuenta baja en 1. Cuando llega a 0, el último en irse borra el valor. Con una `Puerta`, que avisa al cerrarse, se ve el momento exacto:

```rust
let sala = Rc::new(Puerta(String::from("la sala")));
let ana = Rc::clone(&sala);

drop(sala);
println!("Ana sigue dentro");
drop(ana);
println!("Ya no queda nadie");
```

#salida("Ana sigue dentro\nSe cierra la puerta de la sala\nYa no queda nadie")

El primer `drop` solo baja la cuenta de 2 a 1. El segundo la deja en 0, y entonces se cierra la puerta.

#error-comun[
  #raw("cannot borrow data in an `Rc` as mutable") \
  Intentaste cambiar el valor (`receta.push_str("!")`). Con `Rc`, todos los dueños pueden *leer*, pero nadie puede cambiarlo: sería como editar un documento mientras otros lo leen. Si de verdad hace falta, mira `RefCell`, a continuación.
]

`Rc` sirve dentro de un solo hilo. Para compartir entre hilos, que trabajan a la vez, está su hermano `Arc`, que verás en el capítulo siguiente.
