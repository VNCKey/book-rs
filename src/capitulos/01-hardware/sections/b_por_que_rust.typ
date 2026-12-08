#import "/src/config/global.typ": *
#import "/src/componentes/tarjetas.typ": *
#import "/src/figuras/capitulo_01.typ": *

= ¿Por qué Rust?<intro>

#columns(2)[
	Programar no siempre fue escribir texto. Las primeras computadoras se programaban moviendo cables a mano. Desde entonces, cada lenguaje nuevo nos acercó un poco más al idioma de las personas:

	#linea-del-tiempo

	Cada paso hizo más fácil programar, pero dejó una pregunta abierta: ¿quién cuida los casilleros de la memoria? En C, esa tarea es tuya. Tienes que acordarte de pedir casilleros, de devolverlos cuando ya no los usas y de no tocar nunca los que no son tuyos. Y si un día te equivocas (todos nos equivocamos), aparecen fallos como el desbordamiento de búfer que viste en el capítulo anterior.

	== Historia
  En 2006, Graydon Hoare llegó a su edificio y encontró el ascensor fuera de servicio por un fallo de software. Obligado a subir 21 pisos a pie, reflexionó sobre cómo muchos de los programas de los que dependemos cada día seguían fallando por errores que se podían evitar.

  Aquella experiencia le dio una idea: crear un lenguaje que fuera fiable sin dejar de ser rápido. Lo llamó *Rust*, inspirado en un hongo del mismo nombre, famoso por su resistencia en entornos hostiles.

  *El problema que Hoare identificó no era nuevo, pero su enfoque sí lo sería.*

  #quote(
    block: true,
  )[¿Y si un lenguaje pudiera ser tan rápido como C, pero cuidara la memoria por ti?]

  Durante décadas pareció que había que elegir: rápido o seguro. Rust demostró que se pueden tener las dos cosas.

  == ¿Qué es Rust?
  Rust es un lenguaje de programación: una forma de escribir instrucciones que la computadora puede seguir. Con él puedes crear casi cualquier cosa, desde una pequeña calculadora hasta partes de un sistema operativo.

  Su gran idea es juntar dos mundos que parecían opuestos: la comodidad de los lenguajes modernos, que se leen casi como texto, y el control total de la máquina que daban lenguajes como C. El resultado son programas rápidos, que gastan poca memoria y que esquivan los descuidos con ella más comunes.

  == ¿Qué lo hace diferente?
  Para entenderlo, volvamos a la cocina. Al cocinar, la mesa se llena de platos usados que ocupan sitio, y alguien tiene que recogerlos. Cada lenguaje lo resuelve a su manera:

  - *Java o Python* tienen un ayudante que recoge la mesa por ti; se llama #termino("recolector")[_recolector de basura_]. Es muy cómodo, pero de vez en cuando detiene la cocina un momento para limpiar, y no sabes cuándo.
  - *C o C++* te dejan recoger a ti. Es muy rápido, pero si se te olvida, la mesa se llena; y si recoges un plato que alguien todavía estaba usando, todo se viene abajo.
  - *Rust* tiene un inspector que revisa tus recetas _antes_ de abrir la cocina. Si todo cuadra, cada plato se recoge solo, justo cuando deja de usarse.

  Ese inspector es el #termino("compilador")[*compilador*]. Antes de que tu programa funcione, hay que traducir lo que escribiste a los ceros y unos que entiende la máquina: a eso se le llama _compilar_. El compilador de Rust, además de traducir, revisa las reglas de la memoria. Si algo no cuadra, no te deja seguir y te explica por qué, como un profesor que corrige tu examen antes de que lo entregues, no después.

  Así se evitan, antes de que existan, fallos que en otros lenguajes aparecen cuando el programa ya está en manos de la gente: aplicaciones que se cierran solas, datos que se mezclan cuando varias tareas trabajan a la vez o agujeros de seguridad como el desbordamiento de búfer. El resultado es un lenguaje casi tan cercano a la máquina como C, pero con la tranquilidad de que muchos de los errores más difíciles de encontrar simplemente no pueden ocurrir.

  == ¿Para qué sirve?
  Con Rust se puede construir casi de todo, y es muy probable que ya uses programas hechos con él sin saberlo:

  - *Páginas y servicios web.* Cuando abres una web o envías un mensaje, al otro lado hay _servidores_: computadoras que atienden a millones de personas a la vez.
  - *Aparatos pequeños.* El programa que va dentro de un reloj inteligente, un sensor o un coche. A esto se le llama software _embebido_.
  - *Programas para tu computadora.* Desde herramientas que se usan escribiendo comandos hasta aplicaciones con ventanas y botones.
  - *Videojuegos.*
  - *El corazón de los sistemas operativos.* Android y Linux ya tienen partes escritas en Rust, como verás enseguida.

  // la imagen ocupa la segunda columna, junto al final del texto
  #colbreak()
  #align(center, image("/src/assets/mainlogo.jpg", width: 85%))
]

== Adopción en la industria

Rust ya no es solo una promesa: grandes empresas lo usan justo donde un fallo saldría más caro, y donde la velocidad importa. Así estaban las cosas a finales de 2026.

No hace falta que memorices estas cifras; quédate con la idea: empresas enormes confían en Rust para sus partes más delicadas. Y fíjate en cuántas hablan de _fallos de memoria_: son los mismos casilleros pisados del capítulo 1.

#v(0.3em)
#block(breakable: false, grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 12pt,
  cifra[67 %][de quienes programan en Rust quieren seguir usándolo (encuesta de Stack Overflow, 2026)@stackoverflow2026],
  cifra[1000×][menos fallos de memoria por cada línea de código que el código en C y C++ de Android@google2025android],
  cifra[< 20 %][de los fallos de seguridad de Android en 2025 fueron de memoria: la primera vez que bajan de esa cifra@google2025android],
))
#v(0.3em)

#tarjetas(
  tarjeta("Cloudflare", image("../assets/Cloudflare.svg", width: 26pt, height: 18pt, fit: "contain"), [25 % más rápido])[
    En 2025 reescribió en Rust su _proxy_ principal (FL2), el programa intermediario por el que pasan las visitas a las webs de sus clientes. Ahora esas webs responden, en un caso típico, 10 milisegundos antes, y el programa usa menos de la mitad de procesador y mucha menos memoria@cloudflare2025fl2.
  ],
  tarjeta("Microsoft", image("../assets/microsoft.svg", width: 26pt, height: 18pt, fit: "contain"), [Primer nivel])[
    En 2026 anunció que Rust es uno de sus lenguajes principales («_Tier 1_») para sus propios programas, junto a C++, C\# y TypeScript@register2026microsoft.
  ],
  tarjeta("Google", image("../assets/Google.svg", width: 26pt, height: 18pt, fit: "contain"), [4× menos])[
    En Android, los cambios escritos en Rust se tienen que deshacer por fallar unas cuatro veces menos que los de C++@google2025android.
  ],
  tarjeta("AWS", image("../assets/AWS.svg", width: 26pt, height: 18pt, fit: "contain"), [96 % menos código])[
    Firecracker, el programa con el que AWS ejecuta en la nube el código de sus clientes (su servicio Lambda), está escrito en Rust y ocupa unas 50 000 líneas. QEMU, un programa clásico que hace un trabajo parecido, supera 1,4 millones. Menos código es menos sitios donde puede esconderse un error@amazon2020firecracker.
  ],
)

Existe además un movimiento conocido como _"Rewrite it in Rust"_ (Reescríbelo en Rust), que empezó como una broma de internet y hoy es una estrategia seria:

- *El kernel de Linux* (el corazón del sistema operativo, la parte que habla directamente con el hardware): durante décadas, C fue su lenguaje casi exclusivo. En diciembre de 2025, Rust dejó de ser experimental y pasó a ser parte permanente del núcleo@devclass2025linux.
- *La web:* muchas de las herramientas con las que se construyen páginas web, como SWC, Turbopack o Deno, están hechas con Rust y aceleran el trabajo diario de millones de personas que programan.

== Lo que te llevas
Ya sabes por qué nació Rust, qué lo hace diferente y quién confía en él. Ahora toca instalarlo y escribir tu primer programa.
