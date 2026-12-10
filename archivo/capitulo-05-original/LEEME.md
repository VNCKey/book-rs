# Capítulo «Variables y alcances»: copia original

`c_variables.typ` es el capítulo antes de la revisión de diciembre de 2026.

Adónde fue cada cosa:
- La tabla «Formatos más usados de `println!`» salió del capítulo. Sus filas que faltaban
  (`{0}`/`{1}`, `{:*^6}`, `{:>8.3}`, `{:.5}` con un texto) están ahora en la Referencia rápida,
  sección «Imprimir» (`<ref-imprimir>`), tabla «Formatos dentro de `{}`». En el capítulo quedan
  `{}`, varios huecos, `{nombre}` y `{:?}` (debug), con un enlace a la referencia.
- Los nombres `x`, `n`, `f`, `a`, `b`, `c`, `d`, `y` pasaron a nombres con sentido
  (`edad`, `cantidad`, `precio`, `vidas`, `total`, `suma`, `manzanas`, `peras`).
- «Variables con `let`» quedó con un solo bloque de código; el ejemplo que no compila y el
  «Error común» pasaron a «Variables que cambian: `mut`», bajo la figura del candado.
- La caja «En simple» sobre `mut` pasó a una frase del texto.
- En «Declaraciones y expresiones» se quitó el ejemplo `let total = (let edad = 5);` y su
  «Error común» (`expected expression, found let statement`): casi nadie lo escribe. El
  «Pruébalo» del contador con `mut` se cambió por uno sobre el `;` al final de un bloque.
