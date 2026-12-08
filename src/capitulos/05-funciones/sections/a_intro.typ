#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_08.typ": llamada

= Funciones

Volvamos a la cocina del capítulo 1. Si cada vez que alguien pide una tortilla tuvieras que explicarle al cocinero todos los pasos, sería agotador. Es mejor escribir la *receta* una vez, ponerle un nombre, y después solo decir «una tortilla».

Una #termino("funcion")[función] es eso: un trozo de código con nombre que puedes usar todas las veces que quieras. Ya usas una desde el principio: `main`, la función por la que empieza todo programa.

== Escribir y usar una función

Una función se escribe con `fn`, su nombre, unos paréntesis y un bloque entre llaves. Escribirla es *definirla*; usarla, escribiendo su nombre con paréntesis, es *llamarla*:

```rust
fn main() {
    println!("Empieza");
    saludar();              // llamada
    println!("Termina");
}

fn saludar() {              // definición
    println!("¡Hola!");
}
```

#salida("Empieza\n¡Hola!\nTermina")

#llamada

Puedes escribir la función antes o después de `main`: Rust la encuentra igual. Los nombres de funciones van en minúsculas y con `_` entre palabras, como las variables: `saludar`, `calcular_media`.
