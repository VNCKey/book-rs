#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_23.typ": encerrado, dos-trozos
#import "/src/figuras/capitulo_01.typ": camino-ferris

== Encerrar lo peligroso

¿Puedes cambiar a la vez las dos primeras notas de una lista y las dos últimas? No se pisan, así que no hay peligro. Pero el compilador solo ve dos `&mut` a la misma lista, y dice que no: #raw("cannot borrow `notas` as mutable more than once at a time").

La biblioteca tiene un método para eso, `split_at_mut`, que parte la lista en dos:

```rust
let mut notas = [7, 4, 9, 5];
let (primeras, ultimas) = notas.split_at_mut(2);
primeras[0] = 10;
ultimas[0] = 8;
println!("{notas:?}");
```

#dos-trozos

#salida("[10, 4, 8, 5]")

Lo usas sin escribir `unsafe`, pero por dentro lo lleva. Esta es una versión sencilla:

```rust
fn partir(notas: &mut [i32], corte: usize) -> (&mut [i32], &mut [i32]) {
    let largo = notas.len();
    assert!(corte <= largo);
    let inicio = notas.as_mut_ptr();

    // SAFETY: corte <= largo, así que los dos trozos
    // están dentro de la lista y no se pisan.
    unsafe {
        (
            from_raw_parts_mut(inicio, corte),
            from_raw_parts_mut(inicio.add(corte), largo - corte),
        )
    }
}
```

`from_raw_parts_mut` (de `std::slice`) crea un _slice_ con una dirección y un largo, y se fía de ti. Por eso la función comprueba *antes* que el corte está dentro de la lista. Si no lo está, hay un pánico, nunca una lectura fuera de sitio. Quien la llama no puede usarla mal:

#encerrado

Así está hecha la biblioteca de Rust. `Vec`, `Rc` y `Mutex` llevan `unsafe` por dentro, escrito con cuidado y probado por millones de programas, y por fuera son seguros. Llevas todo el libro usándolo sin verlo.

El comentario `// SAFETY:` es una costumbre: explica por qué ese bloque es correcto. Si no sabes qué poner ahí, el bloque todavía no está listo.

== Entonces, ¿Rust es seguro?

Sí, y `unsafe` es parte de la razón: *el peligro queda a la vista*. En C, un fallo de memoria puede estar en cualquier línea. En Rust, empiezas a buscar por los bloques `unsafe`, que suelen ser pocos y cortos.

Y en tu proyecto puedes prohibirlo. Con esta línea al principio de `main.rs`, cualquier `unsafe` que escribas ahí no compila:

```rust
#![forbid(unsafe_code)]
```

#error-comun[
  Usar `unsafe` para callar al compilador. No sirve: dentro, los préstamos se comprueban igual, y dos `&mut` al mismo valor siguen sin compilar. Si lo consigues con un _raw pointer_, has escondido el fallo, no lo has arreglado.
]

=== ¿Y en otros lenguajes?

- En *C* y *C++*, todo el programa funciona como si estuviera dentro de `unsafe`.
- *C\#* también tiene una palabra `unsafe`, con una idea parecida.
- *Python* o *Java* esconden los punteros. Cuando los necesitan, suelen llamar a código escrito en C, o ahora también en Rust.

#pruebalo[
  Escribe `#![forbid(unsafe_code)]` al principio de un proyecto tuyo. Debe compilar igual que antes. Después añade `unsafe {}` dentro de `main` y lee el mensaje.
]

#ya-sabes[
  `unsafe` marca el código que el compilador no puede comprobar. No apaga las reglas: permite unas pocas cosas más, como seguir un _raw pointer_, y la responsabilidad pasa a ser tuya. Si te equivocas, hay _undefined behavior_. Por eso se encierra en una función segura que comprueba antes, con un `// SAFETY:` que explica por qué es correcto. En un programa normal no hace falta, y puedes prohibirlo.
]

#v(1fr)

#camino-ferris([unsafe], [Raw pointer], [Undefined behavior], [Encerrarlo], [Prohibirlo])
