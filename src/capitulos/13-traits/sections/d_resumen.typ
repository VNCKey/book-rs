#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

== ¿Y en otros lenguajes?

Se parecen a las _interfaces_ de Java, C\# o Go: una lista de métodos que un tipo promete tener. Hay dos diferencias:

- Puedes hacer que un tipo cumpla un _trait_ *después* de crearlo, sin tocar su código. Incluso con tipos de la biblioteca, como `i32`, si el _trait_ es tuyo.
- Rust no tiene herencia (una clase que hereda de otra): los tipos comparten comportamiento con _traits_.

Más formas de usar _traits_ (`where`, `Add`, tipos distintos en un vector…) en la #ver-referencia(<ref-traits>).

#pruebalo[
  Crea un _trait_ `Sonido` con un método `sonar(&self) -> String`. Haz dos structs, `Perro` y `Gato`, que lo cumplan, cada uno con su sonido. Escribe una función `escuchar(animal: &impl Sonido)` que lo imprima y llámala con los dos.
]

#ya-sabes[
  Un _trait_, como `Area`, es una lista de métodos que un tipo promete tener. Un tipo la cumple con `impl Area for Circulo`. Una función que recibe `&impl Area` (o `T: Area`) acepta cualquier tipo que la cumpla, y el compilador lo comprueba. Con `impl Fn(i32) -> i32`, recibe un _closure_. Un _trait_ puede traer métodos con cuerpo de serie. `Display` enseña a tu tipo a imprimirse con `{}`. `From` convierte un tipo en otro (y deja que el `?` convierta errores solo), `into` llega gratis, y `TryFrom` es para las conversiones que pueden fallar.
]

#v(1fr)

#camino-ferris([trait], [impl … for], [T: Area], [Fn], [Display], [From y TryFrom])
