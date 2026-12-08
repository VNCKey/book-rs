#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

= Tipos de datos

Los tipos de datos son uno de los pilares fundamentales de cualquier lenguaje de programación,
y Rust no es la excepción. En esencia, un tipo de dato define qué clase de información puede
almacenar una variable o una expresión, así como las operaciones que se pueden realizar sobre ella.

Rust, al ser un lenguaje con tipado estático, requiere que el compilador conozca el tipo de cada valor
en tiempo de compilación. Esto significa que los tipos se verifican antes de que el programa se ejecute,
lo que permite detectar muchos errores potenciales de manera temprana.

¿Por qué son tan importantes los tipos en Rust?

La respuesta radica en sus principios del lenguaje mismo.

- Seguridad de memoria y de tipos: Rust utiliza su sistema de tipos para prevenir clases enteras
  de errores comunes en otros lenguajes, como el acceso a memoria no inicializada, desbordamientos de
  búfer o el uso incorrecto de valores nulos. Gracias al tipo estricto, el compilador puede garantizar
  que tu código no realice operaciones inválidas sin necesidad de un recolector de basura o de verificaciones
  en tiempo de ejecución costosas.

- Rendimiento: Al conocer los tipos en tiempo de compilación, Rust puede optimizar el código generado de forma
  muy eficiente. Cada tipo tiene un tamaño y un alineamiento conocidos, lo que permite al compilador generar
  código máquina cercano al que escribirías en C o C++, pero con muchas más garantías de seguridad.

- Legibilidad y mantenibilidad: Al declarar explícitamente los tipos,
  el código estara mejor documentado y entender rápidamente
  qué tipo de datos se está manipulando y qué comportamiento se espera.

En Rust, los tipos se dividen en categorías:

- Tipos escalares "scalar types", en esta categoria representa un único valor.
- Tipos compuestos "compound types", pueden agrupar múltiples valores en una sola estructura.

== Scalar Types

Los tipos escalares en Rust representan un único valor básico. Son los bloques de construcción
más simples del lenguaje y cubren los datos más comunes como los números enteros, números de punto flotante,
valores booleanos y caracteres.

Rust es estricto con los tipos escalares, ya que cada uno tiene un tamaño definido por defecto, pero también te
