#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_06.typ": tamanos-decimales

== Números con decimales

Entre enteros, ```rs 7 / 2``` da `3`. Para que dé `3.5`, usa números con decimales: ```rs 7.0 / 2.0```. En programación se llaman _floating point_ (punto flotante), y por eso su tipo empieza por `f`. Se escriben con punto, no con coma.

#tamanos-decimales

```rust
let altura = 1.75;          // f64: el que Rust elige solo
let gravedad: f32 = 9.8;    // f32, si quieres ahorrar espacio
let peso = 68.5f32;         // también con sufijo, como los enteros
```

Usa `f64` salvo que tengas un motivo para ahorrar memoria.

#error-comun[
  `cannot add an integer to a float`: Rust no mezcla enteros y decimales: `2.5 + 1` no compila. Escribe `2.5 + 1.0`.
]

=== Decimales que no son exactos

Prueba esta suma:

```rust
println!("{}", 0.1 + 0.2);
```

#salida("0.30000000000000004")

No es un error de Rust. Un tercio nunca se termina de escribir: `0.3333…`. A la computadora le pasa lo mismo con `0.1`, porque solo usa ceros y unos: guarda un número muy cercano. Pasa en casi todos los lenguajes.

Para casi todo da igual, pero no para el dinero: ahí, cuenta en céntimos con enteros. Guarda `1999` en lugar de `19.99`.

Para mostrar solo unos decimales, usa el formato de `println!`: `{:.2}` muestra dos. Los métodos de los decimales (redondear, raíces, potencias…) están en la #ver-referencia(<ref-decimales>).
