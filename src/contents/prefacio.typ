#import "/src/config/global.typ": *

// PREFACIO
#page[
  #set align(left)

  #heading(numbering: none, outlined: false)[Prefacio]

  #v(1em)

  #let parte(t) = block(above: 1.4em, below: 0.8em, text(weight: "bold", fill: rust-orange)[#t])

  Con este libro quiero llevarte a conocer un grandioso lenguaje de programación. Muy pronto te sumergirás en sus fascinantes capacidades.

  Resolveremos desde las dudas más básicas hasta las más complejas, para que tú mismo puedas construir aplicaciones increíbles, quizá algunas que aún no imaginas.

  #parte[Para quién es]

  Pretendo que Rust sea tu primer lenguaje. Aunque digan que eso es imposible, para nosotros no lo será. Descubrirás la computación misma desde ese punto de entrada donde nada tiene sentido, hasta que más adelante todo lo tiene.

  Si ya tienes experiencia programando, este libro también es para ti. Te mostraré estrategias para organizar tu tiempo y estudiar a tu manera. Confía en ti: no solo te guiaré yo, sino alguien mucho más confiable. Rust será tu maestro shaolin, jaja.

  #parte[Por qué lo escribí]

  En este viaje bajaremos al sótano de la informática: el reino del hardware crudo y los bits físicos. No pretendo que te quedes únicamente con Rust; todos los lenguajes son importantes y nacieron para resolver una necesidad. Lo impresionante de Rust es que te deja claro que la computación no es magia de recursos infinitos.

  Quizá jugaste algún videojuego, o te intrigó cómo actúan los hackers, cómo se hacen las aplicaciones y cómo se protegen. O lo importante que es que un programa sea rápido y no se cuelgue, y que un videojuego no se lagee.

  La computadora es un conjunto masivo de interruptores eléctricos, ceros y unos: una danza coordinada de electrones que viajan por registros, buses y compuertas lógicas. Ser un programador de élite significa entender este idioma discreto. Significa saber que, cuando guardas datos en memoria, estás reclamando físicamente un espacio de transistores reales.

  #parte[El problema]

  Las personas cometemos errores sin querer. Para crear cosas de bajo nivel existen varios caminos, como el ensamblador o Ada, pero durante décadas los más usados han sido C y C++. Hasta hoy son muy buenos lenguajes, aunque nos permiten cometer errores sin que nadie nos controle ni nos advierta.

  Se sentía la ausencia de seguridad: una fuga o un error podía convertir tu programa en una mina de oro para un hacker, permitiéndole inyectar acciones y tomar el control de tu sistema.

  Rust es un nuevo paradigma que resuelve esa tensión histórica de la informática de sistemas.

  #v(1em)
  #align(right)[
    --- Alex Villanueva (VNCKey) \
    Lima, mayo de 2026
  ]
]


// CÓMO LEER ESTE LIBRO
#page[
  #heading(numbering: none, outlined: false)[Cómo leer este libro]

  *Este libro es para todos los niveles, incluso si empiezas desde cero absoluto.* Y si ya programas, aquí también encontrarás profundidad. El texto principal lo puede seguir cualquiera, y unas cajas de color te acompañan:

  #en-simple[Una analogía cotidiana para entender la idea. Si eres nuevo, empieza aquí.]

  #a-fondo[El detalle técnico. Puedes saltarlo sin perder el hilo.]

  #error-comun[Un tropiezo típico y lo que te dirá el compilador. Equivocarse es parte del camino.]

  #pruebalo[Un mini reto para que escribas código tú mismo.]

  #ya-sabes[El resumen de lo que lograste al terminar una sección.]

  #heading(level: 2, numbering: none, outlined: false)[Para no perder el hilo]

  - *Una sección por sesión.* Es mejor avanzar poco y volver mañana.
  - *Escribe el código tú mismo*, en lugar de copiarlo.
  - *Equivócate a propósito.* Cambia algo y lee lo que dice el compilador.
  - *Mira la cabecera* de la página para saber en qué capítulo estás.
  - *Si algo no se entiende, sigue.* Puedes volver después.
]
