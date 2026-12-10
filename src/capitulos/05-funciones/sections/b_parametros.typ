#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Darle datos: parámetros

#block(breakable: false)[
Una receta sin ingredientes sirve de poco. Los _parámetros_ son los datos que recibe una función. Se escriben dentro de los paréntesis, cada uno con su nombre y *su tipo*:

#resaltado("fn sumar(a: i32, b: i32) {\n    println!(\"{} + {} = {}\", a, b, a + b);\n}\n\nfn main() {\n    sumar(5, 3);\n    sumar(10, 20);\n}", (
  (line: 1, start: 10, end: 15, fill: rgb("#3d8ed9")),
  (line: 1, start: 18, end: 23, fill: rgb("#d742f5")),
  (line: 6, start: 11, end: 11, fill: rgb("#3d8ed9")),
  (line: 6, start: 14, end: 14, fill: rgb("#d742f5")),
  (line: 7, start: 11, end: 12, fill: rgb("#3d8ed9")),
  (line: 7, start: 15, end: 16, fill: rgb("#d742f5")),
))
]

#salida("5 + 3 = 8\n10 + 20 = 30")

Cada color une un valor con su parámetro. En `sumar(5, 3)`, el primero va a `a` y el segundo a `b`: `a` vale 5 y `b` vale 3. Esos valores que das al llamarla se llaman _arguments_ (argumentos).

Con las variables, Rust adivina el tipo; con los parámetros, no: hay que escribirlo siempre. Así, cualquiera que lea `fn sumar(a: i32, b: i32)` sabe qué tiene que darle, sin mirar el resto del código.

#error-comun[
  `this function takes 2 arguments but 1 argument was supplied`: la función pide dos valores y le diste uno (`sumar(5)`). Dale tantos como parámetros tiene.
]
