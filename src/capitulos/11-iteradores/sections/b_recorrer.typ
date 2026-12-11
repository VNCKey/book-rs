#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Prestar, cambiar o quedarse: `iter`, `iter_mut` e `into_iter`

Un vector tiene tres métodos para crear un iterador. Son las tres formas de recorrerlo que ya usas con `for`, con su nombre:

#figure(
  table(
    columns: (auto, auto, 1fr),
    [Método], [Es lo mismo que], [Cada valor…],
    [`notas.iter()`], [```rs for nota in &notas```], [se presta para leerlo. El vector sigue siendo tuyo],
    [`notas.iter_mut()`], [```rs for nota in &mut notas```], [se presta para cambiarlo (con `*nota`)],
    [`notas.into_iter()`], [```rs for nota in notas```], [se lo queda el iterador. Después ya no puedes usar `notas`],
  ),
  caption: [Las tres formas de recorrer un vector.],
  supplement: [Tabla],
)

¿Para qué los métodos, si `for` ya lo hace? Porque un iterador tiene sus propios métodos: puedes cambiar cada valor, quedarte solo con algunos o sumarlos, sin escribir el bucle. Para eso hace falta una pieza nueva: los _closures_.
