#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": camino-ferris

Más funciones para archivos y rutas, en la #ver-referencia(<ref-terminal>).

#pruebalo[
  Añade la orden `gastos lista`, que muestra todos los gastos, uno por línea: `12.50 comida`. Escribe la función en `src/lib.rs`, que reciba un `&mut impl Write` como `informe`, y hazle un test. Después añade la variante `Lista` al enum `Orden`: el compilador te dirá qué falta en el `match`.
]

#ya-sabes[
  Un programa de terminal recibe argumentos con `env::args`, o con `clap`, que además escribe la ayuda. Para recordar, guarda en un archivo: `PathBuf` dice dónde, `OpenOptions` añade al final y `fs::read_to_string` lo lee. Los resultados van a stdout, los errores a stderr, y el código de salida dice si todo fue bien. `Write` deja escribir igual en la pantalla, en un archivo o en un test. Y `cargo install --path .` lo convierte en un comando más de tu computadora.
]

#v(1fr)

#camino-ferris([Argumentos], [Archivos], [stdout y stderr], [Write], [clap], [Instalarlo])
