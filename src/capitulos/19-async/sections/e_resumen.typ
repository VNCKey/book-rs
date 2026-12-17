#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

== ¿Hilos o _async_?

#figure(
  table(
    columns: (1fr, auto),
    [Tu programa…], [Usa],
    [Calcula mucho: comprimir, buscar, procesar imágenes], [Hilos],
    [Espera mucho: la red, muchos clientes, temporizadores], [_Async_],
    [Hace un poco de todo], [_Async_, y los cálculos grandes en un hilo aparte],
  ),
  caption: [Hilos para trabajar, _async_ para esperar.],
  supplement: [Tabla],
)

== ¿Y en otros lenguajes?

*JavaScript* y *Python* también tienen `async` y `await`, y se escriben casi igual. La diferencia es que traen el _runtime_ dentro: no eliges. En Rust lo eliges tú (casi siempre, Tokio), y un _future_ no hace nada hasta que lo esperas. A cambio, las tareas de Rust ocupan muy poca memoria y no necesitan _garbage collector_: por eso hay servidores en Rust que atienden a millones de conexiones.

Más herramientas (esperar la primera que termine con `select!`, poner un tiempo máximo con `timeout`, `Stream` para valores que llegan poco a poco, y librerías para pedir páginas web) están en la #ver-referencia(<ref-async>).

#pruebalo[
  Añade una tercera función, `freir_huevo`, que tarde 250 ms. Espera las tres con `tokio::join!` y mide cuánto tarda: \ al principio, `let inicio = std::time::Instant::now();` \ al final, `println!("{} ms", inicio.elapsed().as_millis());` \ Después espéralas una detrás de otra con `.await` y compara.
]

#ya-sabes[
  Una función `async` puede pausarse mientras espera y dejar trabajar a otras. Llamarla da un _future_, que no hace nada hasta el `.await`. Hace falta un _runtime_ que reparta las tareas, como Tokio, que se activa con `#[tokio::main]`. `tokio::join!` espera varias a la vez y `tokio::spawn` lanza tareas ligeras, que terminan en cualquier orden. `timeout` corta una espera larga, y `#[tokio::test]` prueba funciones `async`. Dentro de `async`, nunca pares el hilo: usa las versiones de Tokio.
]

#v(1fr)

#camino-ferris([async fn], [.await], [Tokio], [join!], [spawn])
