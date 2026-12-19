#import "/src/config/global.typ": *
#import "/src/componentes/tarjetas.typ": *
#import "/src/figuras/capitulo_01.typ": *

= ¿Por qué Rust?<intro>

== Cómo nació
En 2006, Graydon Hoare, un programador de Mozilla, llegó a su edificio y encontró el ascensor fuera de servicio: su software se había colgado. Vivía en el piso 21, y mientras subía las escaleras pensó en algo que sabía bien: muchos de esos fallos vienen de cómo los programas usan la memoria, como los casilleros pisados del capítulo anterior@thompson2023rust.

Aquella experiencia le dio una idea: crear un lenguaje que fuera fiable sin dejar de ser rápido. Lo llamó *Rust*, por un grupo de hongos (la roya) famosos por lo difícil que es acabar con ellos.

#quote(
  block: true,
)[¿Y si un lenguaje pudiera ser tan rápido como C, pero cuidara la memoria por ti?]

Durante décadas pareció que había que elegir: rápido o seguro. Evitar fallos como el _buffer overflow_ dependía de algo frágil: que quien programa no se equivocara nunca. Rust demostró que se pueden tener las dos cosas.

== ¿Qué es Rust?
Ya sabes que Rust es un lenguaje de programación. Con él puedes crear casi cualquier cosa, desde una pequeña calculadora hasta partes de un sistema operativo.

Su gran idea es juntar dos mundos que parecían opuestos: la comodidad de los lenguajes modernos, que se leen casi como texto, y el control total de la máquina que daban lenguajes como C. El resultado son programas rápidos, que gastan poca memoria y que esquivan los descuidos con ella más comunes.

Rust destaca por tres cosas:

#tres-virtudes

Esa es la respuesta corta a «¿por qué Rust?»: tus programas van tan rápido como en C, y los descuidos con la memoria se detectan antes de que existan. El resto del capítulo cuenta cómo lo consigue, por qué te conviene a ti y quién confía ya en él.

== El inspector: cómo lo consigue
Al cocinar, la mesa se llena de platos usados que ocupan sitio, y alguien tiene que recogerlos. Si nadie lo hace, la mesa se llena; si alguien recoge un plato que todavía se estaba usando, todo se viene abajo.

Rust tiene un inspector que revisa tus recetas _antes_ de abrir la cocina. Si todo cuadra, cada plato se recoge solo, justo cuando deja de usarse, y nadie tiene que acordarse.

Ese inspector es el #termino("compilador")[*compilador*]. Antes de que tu programa funcione, hay que traducir lo que escribiste a los ceros y unos que entiende la máquina: a eso se le llama _compilar_. El compilador de Rust, además de traducir, revisa las reglas de la memoria. Si algo no cuadra, no te deja seguir y te explica por qué, como un profesor que corrige tu examen antes de que lo entregues, no después.

#que-es-compilar

Así se evitan, antes de que existan, fallos que en otros lenguajes aparecen cuando el programa ya está en manos de la gente: aplicaciones que se cierran solas, datos que se mezclan cuando varias tareas trabajan a la vez o agujeros de seguridad como el _buffer overflow_. El resultado es un lenguaje casi tan cercano a la máquina como C, pero con la tranquilidad de que muchos de los errores más difíciles de encontrar simplemente no pueden ocurrir.

== ¿Por qué elegir Rust?
Las empresas tienen sus razones, y las verás enseguida. Estas son las tuyas, las de quien empieza a programar:

- *Los errores aparecen mientras escribes,* no cuando el programa ya está en manos de la gente. Es mucho más barato arreglar un fallo en tu mesa que en el teléfono de otra persona.
- *El compilador te enseña.* Sus mensajes no solo dicen qué está mal: te señalan la línea, te explican por qué y muchas veces te proponen el arreglo.
- *Una sola herramienta para todo.* Con Cargo creas el proyecto, lo compilas, lo pruebas, le añades librerías y lo publicas, igual en Windows, macOS y Linux.
- *Lo que aprendes sirve en todas partes:* servidores, aplicaciones, aparatos pequeños, la web, incluso el corazón de un sistema operativo.
- *Es de todos.* Rust no pertenece a ninguna empresa: lo cuida la Rust Foundation, una organización sin ánimo de lucro, y su código es abierto (licencias MIT y Apache). Cualquiera puede usarlo, estudiarlo o proponer cambios@rustfoundation2021.

También tiene un coste, y conviene saberlo desde el principio. Al principio cuesta: el inspector es exigente y a veces no te deja compilar hasta que entiendes por qué. Compilar tarda más que en otros lenguajes. Y para un programa pequeño de usar y tirar, lenguajes como Python son más cómodos. A cambio, lo que el inspector te enseña te sirve para siempre, también cuando programes en otros lenguajes.

== ¿Para qué sirve?
#grid(columns: (1fr, 4.5cm), column-gutter: 1cm, align: horizon,
  [
    Con Rust se puede construir casi de todo, y es muy probable que ya uses programas hechos con él sin saberlo:

    - *Páginas y servicios web.* Cuando abres una web o envías un mensaje, al otro lado hay _servidores_: computadoras que atienden a millones de personas a la vez.
    - *Aparatos pequeños.* El programa que va dentro de un reloj inteligente, un sensor o un coche. A esto se le llama software _embebido_.
    - *Programas para tu computadora.* Desde herramientas que se usan escribiendo comandos hasta aplicaciones con ventanas y botones.
    - *Videojuegos.*
    - *Dentro del navegador.* Rust se puede compilar a #termino("webassembly")[_WebAssembly_], y así corre dentro de una página web, a buena velocidad.
    - *El corazón de los sistemas operativos.* Android y Linux ya tienen partes escritas en Rust, como verás enseguida.
  ],
  image("/src/assets/mainlogo.jpg", width: 100%),
)

Y un mismo programa sirve para muchos sistemas sin reescribirlo. El compilador sabe traducir al idioma de muchos procesadores distintos, y a cada destino se le llama #termino("target")[_target_] (objetivo). Desde una computadora con Linux puedes preparar tu programa para Windows, para un teléfono Android o para una página web; para macOS e iOS se usan las herramientas de Apple. Por eso se dice que Rust es _cross-platform_ (multiplataforma).

#muchos-destinos

Con los gráficos pasa algo parecido. Cada sistema tiene su propia forma de hablar con la tarjeta gráfica: Vulkan, Metal (en Apple), DirectX (en Windows) o WebGPU (en la web). Con librerías de Rust como `wgpu`, escribes tu código de gráficos una sola vez y la librería usa la que toque en cada sistema.

== Adopción en la industria

Rust ya no es solo una promesa: grandes empresas lo usan justo donde un fallo saldría más caro, y donde la velocidad importa. Así estaban las cosas a finales de 2026.

Y cada año se habla más de él. Desde finales de 2015, su presencia en el índice TIOBE se ha multiplicado por más de siete, y en diciembre de 2026 llegó al puesto 9, el mejor de su historia@tiobe2026dic@tiobe2026rust. Las rayas marcan algunos momentos clave de su historia@rust2015uno@rustfoundation2021@kernelnewbies61@google2022android13@oncd2024@lwn2025rust:

#crecimiento-tiobe

También crece lo que la comunidad comparte. Los *crates* (librerías) son código que otras personas escribieron y que puedes usar en tu proyecto; se publican en crates.io. A finales de 2015 había unos 3000; a finales de 2025, más de 210 000; y en 2026 el ritmo se disparó hasta pasar de 400 000@cratesio2026dump@cratesio2026julio:

#crecimiento-crates

No hace falta que memorices las cifras que vienen; quédate con la idea: empresas enormes confían en Rust para sus partes más delicadas. Y fíjate en cuántas hablan de _fallos de memoria_: son los mismos casilleros pisados.

#v(0.3em)
#block(breakable: false, grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 12pt,
  cifra[67 %][de quienes programan en Rust quieren seguir usándolo@stackoverflow2026],
  cifra[1000×][menos fallos de memoria en el código Rust de Android que en su código C y C++, línea por línea@google2025android],
  cifra[< 20 %][de los fallos de seguridad de Android fueron de memoria en 2025: nunca habían bajado tanto@google2025android],
))
#v(0.3em)

#tarjetas(
  tarjeta("Cloudflare", image("../assets/Cloudflare.svg", width: 26pt, height: 18pt, fit: "contain"), [25 % más rápido])[
    En 2025 reescribió en Rust su _proxy_ principal (FL2), el programa intermediario por el que pasan las visitas a las webs de sus clientes. Ahora esas webs responden, en un caso típico, 10 milisegundos antes, y el programa usa menos de la mitad de procesador y mucha menos memoria@cloudflare2025fl2.
  ],
  tarjeta("Microsoft", image("../assets/microsoft.svg", width: 26pt, height: 18pt, fit: "contain"), [Primer nivel])[
    En 2026 anunció que Rust es uno de sus lenguajes principales («_Tier 1_») para sus propios programas, junto a C++, C\# y TypeScript, y ya lo usa en más de 100 de sus proyectos@register2026microsoft.
  ],
  tarjeta("Meta", none, [Miles de millones de dispositivos])[
    En 2026 reescribió en Rust la librería que revisa cada foto y vídeo que llega a WhatsApp, Messenger e Instagram, justo donde un archivo con trampa podría pisar memoria ajena. Pasó de unas 160 000 líneas de C++ a 90 000 de Rust, y funciona más rápido y con menos memoria@meta2026whatsapp.
  ],
  tarjeta("Linux", none, [×5 en un año])[
    En diciembre de 2025, quienes dirigen el kernel de Linux dieron por un éxito el «experimento» de Rust, y Rust pasó a ser parte permanente del núcleo. En un año, su código Rust se multiplicó por cinco, y Android 16 ya usa partes del kernel escritas en Rust@lwn2025rust@devclass2025linux.
  ],
)

Existe además un movimiento conocido como _"Rewrite it in Rust"_ (Reescríbelo en Rust), que empezó como una broma de internet y hoy es una estrategia seria:

- *El kernel de Linux* (el corazón del sistema operativo, la parte que habla directamente con el hardware): durante décadas, C fue su lenguaje casi exclusivo. Hoy, Nova, el nuevo controlador abierto para las tarjetas gráficas NVIDIA, se escribe en Rust, y el equipo de gráficos del kernel calcula que pronto pedirá Rust para todo controlador nuevo@phoronix2026nova@lwn2025rust.
- *La web:* muchas de las herramientas con las que se construyen páginas web, como SWC, Turbopack o Deno, están hechas con Rust y aceleran el trabajo diario de millones de personas que programan.

== ¿Y los otros lenguajes?
Programar no siempre fue escribir texto. Las primeras computadoras se programaban moviendo cables a mano. Desde entonces, cada lenguaje nuevo nos acercó un poco más al idioma de las personas:

#linea-del-tiempo

Cada paso hizo más fácil programar, pero dejó una pregunta abierta: ¿quién cuida los casilleros de la memoria? En C, esa tarea es tuya. Tienes que acordarte de pedir casilleros, de devolverlos cuando ya no los usas y de no tocar nunca los que no son tuyos. Y si un día te equivocas (todos nos equivocamos), aparecen fallos como el _buffer overflow_ del capítulo anterior.

Hoy cada lenguaje ocupa un escalón distinto, entre el procesador y las personas:

#escalera-lenguajes

Y cada uno recoge la mesa a su manera:

- *Java o Python* tienen un ayudante que recoge la mesa por ti; se llama #termino("recolector")[_garbage collector_] (recolector de basura). Es muy cómodo, pero de vez en cuando detiene la cocina un momento para limpiar, y no sabes cuándo.
- *C o C++* te dejan recoger a ti. Es muy rápido, pero si se te olvida, la mesa se llena; y si recoges un plato que alguien todavía estaba usando, todo se viene abajo.
- *Rust* tiene un inspector que revisa tus recetas _antes_ de abrir la cocina. Si todo cuadra, cada plato se recoge solo, justo cuando deja de usarse.

#quien-recoge

#ya-sabes[
  Rust nació para que la memoria dejara de depender de que nadie se equivoque. Su inspector, el compilador, revisa tus recetas antes de que funcionen; por eso es rápido y seguro a la vez. Te enseña con sus mensajes, trae Cargo para todo y es de la comunidad, aunque al principio cueste. Grandes empresas confían en él para sus partes más delicadas. Ahora toca instalarlo y escribir tu primer programa.
]

// el camino del libro, abajo del todo de la página
#v(1fr)
#camino-ferris([La historia de Rust], [El inspector], [Por qué elegirlo], [Quién lo usa], [Otros lenguajes])
