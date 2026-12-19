#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

= Unsafe

El compilador solo acepta lo que puede *demostrar* que es seguro. Pero hay código correcto que no puede demostrar: hablar con un aparato, llamar a una función escrita en C, o escribir una pieza como `Vec`, que maneja la memoria a mano. ¿Cómo se hace eso en Rust?

Con #termino("unsafe")[`unsafe`] (no seguro). Un bloque `unsafe` le dice al compilador: «esto no lo puedes comprobar; *lo he comprobado yo*». No quiere decir que el código esté mal. Quiere decir que, ahí dentro, el inspector eres tú.

Casi nunca tendrás que escribirlo. Conviene saber qué es, porque lo verás en código de otros y porque explica hasta dónde llega la seguridad de Rust.

== Qué cambia dentro de `unsafe`

Menos de lo que parece. `unsafe` *no apaga las reglas*: los tipos y los préstamos se siguen comprobando. Solo permite unas pocas cosas más:

#figure(
  table(
    columns: (1fr, 1fr),
    [Dentro de `unsafe` puedes…], [Lo que te toca comprobar],
    [Seguir un _raw pointer_], [Que apunta a un valor que sigue ahí],
    [Llamar a una función `unsafe`, o escrita en C], [Que cumples lo que pide su documentación],
    [Cambiar una variable global (`static mut`)], [Que ningún otro hilo la usa a la vez],
    [Cumplir un _trait_ `unsafe`, como `Send`], [Que tu tipo cumple de verdad lo que promete],
  ),
  caption: [Lo que permite `unsafe`.],
  supplement: [Tabla],
)

Un #termino("raw-pointer")[_raw pointer_ (puntero en crudo)] es una dirección de memoria sin garantías, como los punteros de C. Crearlo es seguro, porque solo es un número. Lo peligroso es seguirlo:

```rust
let edad = 30;
let puntero = &raw const edad;
println!("{}", unsafe { *puntero });
```

#salida("30")

Aquí está bien: `edad` sigue viva. Sin el `unsafe`, Rust no te deja: #raw("dereference of raw pointer is unsafe and requires unsafe block").

== Cuando te equivocas

Con un préstamo, el compilador no deja usar un valor que ya se borró. Con un _raw pointer_, sí:

```rust
let puntero;
{
    let caja = Box::new(30);
    puntero = &raw const *caja;
}   // la caja se borra aquí
println!("{}", unsafe { *puntero });
```

Compila sin un solo aviso. Al ejecutarlo dos veces, salió esto:

#salida("1543351694\n-1445519522")

El programa leyó un casillero que ya no era suyo, y encontró lo que hubiera en ese momento. Puede salir un número raro, puede salir `30` y parecer que todo va bien, o puede cerrarse el programa. A eso se le llama #termino("ub")[_undefined behavior_ (comportamiento indefinido)]: a partir de ahí, puede pasar cualquier cosa. Es el tipo de fallo que Rust evita en el código normal.

Para cazarlos existe Miri, una herramienta de Rust que ejecuta tus tests vigilando cada acceso a la memoria. Necesita la versión _nightly_ de Rust: `cargo +nightly miri test`.
