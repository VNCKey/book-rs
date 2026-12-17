#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_09.typ": pila-y-heap, dos-zonas

== Dos zonas de la mesa: stack y heap

La memoria donde vive tu programa, la mesa de la cocina, tiene dos zonas:

- El #termino("pila")[*stack*] (en español, _pila_) es la zona ordenada. Los datos se apilan uno encima de otro, como platos, y se quitan en orden inverso. Es rapidísima, pero solo admite datos de tamaño fijo y conocido, como `i32`, `f64`, `bool`, `char`, tuplas y arrays.
- El #termino("heap")[*heap*] (en español, _montón_) es la zona libre. Sirve para datos que pueden crecer o cuyo tamaño no se sabe de antemano. Es más lenta: hay que buscar un hueco libre cada vez.

#dos-zonas

=== Un texto que puede crecer: `String`

Hasta ahora todos tus datos tenían un tamaño fijo. Un `String` es un texto que puede crecer:

```rust
let mut saludo = String::from("Hola");
saludo.push_str(", mundo");          // le añade texto al final
println!("{}", saludo);              // Hola, mundo
```

`String::from("Hola")` crea un `String` a partir de un texto, y `push_str` le añade más. Como su tamaño puede cambiar, sus letras no van en el stack: van al heap. En el stack se queda una pequeña ficha con tres datos, que Rust llama por su nombre en inglés: `ptr` (_pointer_, *dónde* están las letras en el heap), `len` (_length_, cuánto ocupa el texto) y `cap` (_capacity_, cuánto cabe antes de tener que buscar un hueco más grande).

Así quedan en memoria estas dos variables:

```rust
let edad = 25;                         // un i32
let nombre = String::from("Ana");      // un String
```

#pila-y-heap

Fíjate en el `ptr`: vale `0x5a10`, la dirección de la `A`. Es un _puntero_: la dirección de un casillero de memoria. Las direcciones se escriben en hexadecimal (por eso empiezan con `0x`), que es solo otra forma de escribir un número. Las reales son más largas, algo como `0x6479d81bcd50`; aquí usamos una corta. Esa flecha es la clave de todo el capítulo. ¿Quién se encarga de borrar las letras del heap cuando ya no hacen falta? El dueño.

Los textos se ven a fondo un poco más adelante, con las colecciones. Aquí salen porque son el ejemplo más claro de un dato que vive en el heap.
