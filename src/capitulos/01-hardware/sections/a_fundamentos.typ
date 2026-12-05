#import "/src/config/global.typ": *
#import "/src/componentes/tarjetas.typ": *
#import "/src/figuras/capitulo_01.typ": *

= ¿Por qué Rust?<intro>

#columns(2)[
	La programación moderna nos ha acostumbrado a trabajar detrás de múltiples capas de abstracción. Aunque estas capas nos permiten construir software rápidamente sin preocuparnos por los detalles del hardware, también pueden hacernos perder de vista los principios fundamentales de la máquina. Al aprender un lenguaje de bajo nivel como Rust, ignorar estos fundamentos ya no es una opción; comprender qué ocurre en la memoria y en el procesador no solo es necesario, sino indispensable para dominar el lenguaje.

	== ¿Por qué llegó Rust?
	Programar no siempre fue escribir texto. Este es el camino hasta Rust:

	#linea-del-tiempo

	Cada paso hizo más fácil programar, pero dejó una pregunta abierta: ¿quién cuida la memoria? Rust es una de las respuestas más recientes.

	#en-simple[
		La memoria es como un casillero compartido. Si alguien usa un casillero que ya fue entregado a otra persona, hay problemas. Rust revisa las reglas *antes* de que el programa funcione.
	]

	#a-fondo[
		En C, usar memoria después de liberarla (_use-after-free_) es comportamiento indefinido. Rust lo rechaza en compilación mediante _ownership_ y _borrowing_, sin recolector de basura. Esa garantía aplica al código seguro; en bloques `unsafe` la responsabilidad vuelve a quien programa.
	]

	== Historia
  En 2006, Graydon Hoare llegó a su edificio y encontró el ascensor fuera de servicio por un fallo de software. Obligado a subir 21 pisos a pie, reflexionó sobre cómo muchos sistemas críticos seguían dependiendo de herramientas propensas a errores evitables.

  Aquella experiencia cristalizó una idea: crear un lenguaje que priorizara la fiabilidad sin sacrificar el rendimiento. Lo llamó *Rust*, inspirado en el hongo del mismo nombre, famoso por su resistencia en entornos hostiles.

  *El problema que Hoare identificó no era nuevo, pero su enfoque sí lo sería.*

  // Aprovechamos tu diseño de citas en global.typ para darle máximo impacto
  #quote(
    block: true,
  )[¿Y si fuera posible combinar el rendimiento y el control de C con garantías de seguridad de memoria integradas en el lenguaje?]

  Durante décadas, esa disyuntiva pareció insalvable. Rust demostró lo contrario.

  == ¿Qué es Rust?
  Rust es un lenguaje de programación de sistemas que permite crear todo tipo de aplicaciones. Integra las abstracciones modernas y la sintaxis expresiva propias de un lenguaje de alto nivel, lo que garantiza una excelente productividad con un control fino sobre el hardware para asegurar la seguridad en memoria, el rendimiento y la eficiencia.

  Esta convergencia da lugar a un nuevo paradigma, concebido para construir software confiable y capaz de manejar concurrencia segura sin temor a errores catastróficos.

  == ¿Qué lo hace diferente?
  A diferencia de lenguajes de alto nivel como Java o Python, que incorporan un recolector de basura que introduce pausas e imprevisibilidad, Rust opera sin él. Y a diferencia de lenguajes de bajo nivel como C o C++, donde la gestión manual de memoria es poderosa pero propensa a errores fatales, Rust ofrece un enfoque revolucionario: reglas y conceptos verificados en tiempo de compilación que garantizan seguridad sin sacrificar rendimiento.

  Gracias a su compilador estricto, Rust previene problemas como punteros nulos, fugas de memoria, accesos indebidos y, en especial, data races en entornos concurrentes. El resultado es un lenguaje tan cercano al hardware como C, pero con comodidades modernas y la tranquilidad de que gran parte de los errores más difíciles de depurar simplemente no pueden ocurrir.

  == ¿Para qué sirve?
  Con Rust es posible desarrollar una amplia variedad de aplicaciones: desde programas de consola, servidores web, software embebido e IoT, hasta aplicaciones de escritorio, herramientas CLI, videojuegos, e incluso sistemas operativos y controladores.

  // la imagen ocupa la segunda columna, junto al final del texto
  #colbreak()
  #align(center, image("/src/assets/mainlogo.jpg", width: 85%))
]

#quien-cuida

// Opcional: Si quieres que la "Adopción" empiece siempre en una página nueva y limpia
// #pagebreak()

// Volvemos a 1 columna
#set page(columns: 1)

== Adopción en la industria

Rust ya no es solo una promesa: grandes empresas lo usan donde la seguridad y el rendimiento no se negocian. Así estaban las cosas a finales de 2026.

#v(0.3em)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 12pt,
  cifra[67 %][de quienes lo usan quieren seguir usándolo (Stack Overflow, 2026)@stackoverflow2026],
  cifra[1000×][menos densidad de fallos de memoria que el código C y C++ de Android@google2025android],
  cifra[< 20 %][de las vulnerabilidades de Android en 2025 fueron de memoria, por primera vez@google2025android],
)
#v(0.3em)

#tarjetas(
  tarjeta("Cloudflare", image("../assets/Cloudflare.svg", width: 26pt, height: 18pt, fit: "contain"), [25 % más])[
    Reescribió en Rust su proxy principal (FL2): responde 10 ms antes (mediana) y usa menos de la mitad de CPU@cloudflare2025fl2.
  ],
  tarjeta("Microsoft", image("../assets/microsoft.svg", width: 26pt, height: 18pt, fit: "contain"), [Tier 1])[
    En 2026 anunció que Rust es lenguaje de primer nivel para su desarrollo interno, junto a C++, C\# y TypeScript@register2026microsoft.
  ],
  tarjeta("Google", image("../assets/Google.svg", width: 26pt, height: 18pt, fit: "contain"), [4× menos])[
    En Android, los cambios escritos en Rust se tienen que revertir unas cuatro veces menos que los de C++@google2025android.
  ],
  tarjeta("AWS", image("../assets/AWS.svg", width: 26pt, height: 18pt, fit: "contain"), [50 000 líneas])[
    Eso ocupa Firecracker, que mueve Lambda con billones de peticiones al mes. QEMU, una alternativa clásica, supera 1,4 millones@amazon2020firecracker.
  ],
)

Existe además un movimiento conocido como _"Rewrite it in Rust"_ (Reescríbelo en Rust), que empezó como una broma de internet y hoy es una estrategia de ingeniería:

- *El kernel de Linux:* durante décadas, C fue su lenguaje casi exclusivo. En diciembre de 2025, Rust dejó de ser experimental y pasó a ser parte permanente del núcleo@devclass2025linux.
- *La web:* herramientas como SWC, Turbopack o Deno están construidas con Rust y aceleran el trabajo diario de millones de desarrolladores.
