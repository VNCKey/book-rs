#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_06.typ": tamanos-decimales

== Números con decimales

Para un precio, una temperatura o una distancia necesitas decimales. En Rust se llaman números de _punto flotante_ (en inglés, _float_), y por eso su nombre empieza por `f`. Ojo: Rust usa punto, no coma: se escribe `3.14`, no `3,14`.

#tamanos-decimales

```rust
let precio = 19.99;         // f64: el que Rust elige solo
let gravedad: f32 = 9.8;    // f32, si quieres ahorrar espacio
let altura = 1.75f32;       // también con sufijo, como los enteros
```

Usa `f64` salvo que tengas un motivo para ahorrar memoria.

Los decimales y los enteros no se mezclan: `2.5 + 1` no compila. Si quieres sumar un uno, escríbelo como decimal: `2.5 + 1.0`.

#error-comun[
  `cannot add an integer to a float`: no se puede sumar un entero a un decimal. Escribe el entero con punto: `1.0` en lugar de `1`.
]

=== Decimales que no son exactos

Prueba esta suma:

```rust
println!("{}", 0.1 + 0.2);
```

#salida("0.30000000000000004")

No es un error de Rust. La computadora guarda los decimales en binario, y algunos, como 0,1, no se pueden escribir exactos en binario, igual que un tercio en decimal es 0,3333… sin fin. Pasa en todos los lenguajes.

Para casi todo da igual, pero no para el dinero: ahí, cuenta en céntimos con enteros. Guarda `1999` en lugar de `19.99`.

Para mostrar solo unos decimales, usa el formato de `println!` del capítulo 5: `{:.2}` muestra dos. Los métodos de los decimales (redondear, raíces, potencias…) están en la #ver-referencia(<ref-decimales>).
