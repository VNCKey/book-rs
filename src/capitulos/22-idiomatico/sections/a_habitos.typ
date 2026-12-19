#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

= Rust idiomático

Ya sabes escribir programas que funcionan. Pero hay muchas formas de decir lo mismo, y unas suenan mejor que otras, como cuando hablas un idioma: se te puede entender todo y, aun así, notarse que estás empezando.

Quien programa en Rust se llama a sí mismo #termino("rustacean")[_rustacean_] (de _crustacean_, crustáceo: por eso la mascota es un cangrejo). Con los años, los _rustaceans_ han encontrado formas de escribir que se repiten en casi todos los proyectos. Al código que las sigue se le llama #termino("idiomatico")[_idiomatic_ (idiomático)]. No son leyes: son costumbres que hacen el código más corto, más claro y más difícil de romper.

== Hábitos de quien empieza

Casi todo el mundo pasa por estos tres. No son errores, porque el programa funciona, pero casi siempre hay algo mejor.

=== `clone()` para que compile

El compilador dice que un valor ya se movió, y añadir `.clone()` calla el error. Funciona, pero copia la lista entera solo para leerla:

#mejor(
  "fn total(\n    precios: Vec<u32>,\n) -> u32 {\n    precios.iter().sum()\n}\n\ntotal(precios.clone());",
  "fn total(\n    precios: &[u32],\n) -> u32 {\n    precios.iter().sum()\n}\n\ntotal(&precios);",
)

Antes de escribir `clone()`, pregúntate si la función necesita *quedarse* el valor. Si solo lo mira, le basta un préstamo. Cuando de verdad quieres dos copias, `clone()` es lo correcto.

=== `unwrap()` en todas partes

`unwrap()` dice «esto no puede fallar». Con un archivo, o con lo que escribe una persona, sí puede:

#mejor(
  "let texto =\n    fs::read_to_string(ruta)\n        .unwrap();",
  "let texto =\n    fs::read_to_string(ruta)?;",
)

Con `?`, quien llama decide qué hacer. Deja `unwrap()` para los tests y las pruebas rápidas. Y si estás seguro de que no puede fallar, `expect("…")` deja escrito por qué.

=== `Rc<RefCell<T>>` por costumbre

En otros lenguajes, todos los objetos se comparten, y `Rc<RefCell<T>>` es lo más parecido. Por eso tienta ponerlo en todo. Pero casi siempre basta con un dueño que presta:

#mejor(
  "fn anotar(\n    total: Rc<RefCell<u32>>,\n) {\n    *total.borrow_mut() += 5;\n}",
  "fn anotar(\n    total: &mut u32,\n) {\n    *total += 5;\n}",
)

Así, el compilador revisa las reglas antes de ejecutar, y no hay pánicos por sorpresa. Si un diseño te pide `Rc<RefCell<T>>` en todas partes, prueba a decidir primero quién es el dueño de cada cosa.
