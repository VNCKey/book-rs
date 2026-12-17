#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_19.typ": dos-revisiones

= Tests

Hasta ahora, para saber si una función hace lo que debe, la llamas desde `main`, ejecutas el programa y miras lo que imprime. Funciona con una función. ¿Y cuando tienes cincuenta y cambias una? ¿Vuelves a mirarlas todas a mano?

Un #termino("test")[_test_ (prueba)] es una función que comprueba otra: la llama con unos datos y mira si el resultado es el que esperabas. Rust los trae de serie: los escribes junto a tu código y `cargo test` los ejecuta todos de una vez. Si algo se rompe, te enteras en segundos, y sabes qué y dónde.

El compilador ya revisa muchas cosas, pero no todas. Sabe si los tipos encajan; no sabe si tu descuento del 20 % da el precio correcto. Eso solo lo sabes tú, y un test lo deja escrito:

#dos-revisiones

Escribir tests lleva tiempo, y un test solo comprueba lo que le pides. A cambio, puedes cambiar tu código sin miedo: si los tests siguen pasando, no has roto nada de lo que comprueban.
