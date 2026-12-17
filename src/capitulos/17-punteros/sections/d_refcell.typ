#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== `RefCell`: cambiar algo compartido

Las reglas del préstamo son: muchos `&` a la vez, o un solo `&mut`. El compilador las revisa antes de que el programa funcione. `RefCell` deja que se revisen *mientras funciona*, y así permite cambiar un valor aunque esté compartido. Tiene dos métodos:

- `borrow()`: un préstamo para leer, como `&`.
- `borrow_mut()`: un préstamo para cambiar, como `&mut`.

Junto con `Rc`, sirve para una lista de la compra que comparten Ana y Luis, y que los dos pueden ampliar:

#resaltado(```rust
use std::cell::RefCell;
use std::rc::Rc;

fn main() {
    let compra = Rc::new(RefCell::new(Vec::new()));
    let de_ana = Rc::clone(&compra);
    let de_luis = Rc::clone(&compra);

    de_ana.borrow_mut().push("pan");
    de_luis.borrow_mut().push("leche");
    println!("{:?}", compra.borrow());
}
```.text, (
  (line: 5, start: 18, end: 24, fill: oro-oscuro),
  (line: 5, start: 26, end: 37, fill: rgb("#3d8ed9")),
  (line: 9, start: 12, end: 23, fill: rgb("#d742f5")),
))

#leyenda(
  (oro-oscuro, "Rc::new", [*Varios dueños*: `compra`, `de_ana` y `de_luis`.]),
  (rgb("#3d8ed9"), "RefCell::new", [*Se puede cambiar* aunque esté compartido: guarda el `Vec` y vigila sus préstamos.]),
  (rgb("#d742f5"), "borrow_mut()", [*Un préstamo para cambiar*. Dura hasta el final de la línea.]),
)

#salida("[\"pan\", \"leche\"]")

Ana y Luis añaden cosas a la *misma* lista. Cada `borrow_mut()` termina en su línea, así que nunca hay dos a la vez.

=== El precio: el error llega tarde

Con `&` y `&mut`, si rompes las reglas, el programa no compila. Con `RefCell`, compila, y el fallo aparece *mientras funciona*, como un pánico:

```rust
let leer = compra.borrow();           // para leer: sigue en uso
compra.borrow_mut().push("huevos");   // para cambiar: pánico
println!("{:?}", leer);
```

#error-comun[
  #raw("RefCell already borrowed"): pediste `borrow_mut()` mientras otro préstamo seguía en uso. Termina de usar el primero antes de pedir el segundo.
]

Por eso, `RefCell` solo cuando haga falta de verdad. Casi siempre, `&` y `&mut` bastan, y el compilador te avisa antes.
