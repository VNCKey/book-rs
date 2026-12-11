#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

== ¿Y en otros lenguajes?

JavaScript también tiene `map` y `filter`, y se escriben casi igual. Esta línea hace lo mismo que la cadena de las notas:

```js
let resultado = notas.filter(n => n >= 5).map(n => n + 1);
```

La diferencia está por dentro. En JavaScript, cada paso recorre la lista entera y crea una lista nueva: `filter` hace una y `map` otra. En Rust, como los iteradores son _lazy_, cada nota pasa por toda la cadena de una vez y solo se crea el vector del final. Un `for` escrito a mano no sería más rápido.

Más métodos (`rev`, `enumerate`, `zip`, `any`, `all`, `take`, `fold`…) y cómo ordenar o filtrar un vector con _closures_ están en la #ver-referencia(<ref-iteradores>).

#pruebalo[
  Con `let precios = vec![12, 5, 30, 8, 20];`, usa una cadena de iteradores, como la de las notas, para tener en un vector los precios mayores que 10 con un 10 % de descuento (`p * 9 / 10`). Después cambia `collect` por `sum` para saber cuánto cuestan en total.
]

#ya-sabes[
  Un iterador da los valores de uno en uno: `next()` devuelve `Some(valor)` o `None` cuando se acaban, y `for` lo usa por dentro. `iter()` presta los valores, `iter_mut()` los presta para cambiarlos e `into_iter()` se los queda. Un _closure_ (`|n| n + 1`) es una función sin nombre. `map` cambia cada valor, `filter` se queda con algunos y `collect` los junta en un vector. Nada se recorre hasta que algo pide los valores.
]

#v(1fr)

#camino-ferris([next()], [iter], [Closures], [map y filter], [collect])
