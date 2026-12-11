#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_13.typ": dos-errores

= Manejo de Errores

Un *error* es algo que sale mal mientras el programa funciona: alguien escribe letras donde pedías un número, o el archivo que buscas no existe. El compilador no puede evitarlo, porque todavía no sabe qué va a pasar.

Por eso tienes que decidir tú qué hacer. Hay dos clases de errores:

- _Recoverable_ (recuperable): el programa *puede seguir*. Si alguien escribe mal su edad, se la pides otra vez.
- _Unrecoverable_ (no recuperable): el programa *no puede seguir*. Es un fallo en tu código, como pedir una posición que no existe.

#dos-errores
