#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_08.typ": llamada

= Funciones

Desde el principio usas una función: `main`, por la que empieza todo programa. Una #termino("funcion")[función] es un trozo de código con nombre, que puedes usar todas las veces que quieras sin volver a escribirlo.

Es como una *receta* de cocina. Si cada vez que alguien pide una tortilla tuvieras que explicarle al cocinero todos los pasos, sería agotador. La escribes una vez, le pones un nombre y después solo dices «una tortilla».

== Escribir y usar una función

Una función se escribe con `fn`, su nombre, unos paréntesis y un bloque entre llaves. Escribirla es *definirla*; usarla, escribiendo su nombre con paréntesis, es *llamarla*:

#grid(columns: (1fr, 6.7cm), column-gutter: 14pt, align: horizon)[
```rust
fn main() {
    println!("Empieza");
    saludar();   // llamada
    println!("Termina");
}

fn saludar() {   // definición
    println!("¡Hola!");
}
```
][
#llamada
]

#salida("Empieza\n¡Hola!\nTermina")

Puedes escribir la función antes o después de `main`: Rust la encuentra igual. Los nombres de funciones van en minúsculas y con `_` entre palabras, como las variables: `saludar`, `calcular_media`.
