#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

= Control de flujo

Hasta ahora, tus programas iban siempre en línea recta: de la primera línea a la última, sin saltarse nada. Pero un programa de verdad tiene que *decidir* («si la nota es 5 o más, aprobado») y *repetir* («haz esto con cada nota»). A eso se le llama _control de flujo_: decidir qué líneas se ejecutan y cuántas veces.

Rust tiene dos herramientas para decidir, `if` y `match`, y tres para repetir: `loop`, `while` y `for`.
