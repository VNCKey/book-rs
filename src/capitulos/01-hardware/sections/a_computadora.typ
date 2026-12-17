#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": *

= Antes de Rust: tu computadora por dentro

Rust es un #termino("lenguaje")[*lenguaje de programación*]: una forma de decirle a la computadora qué tiene que hacer, con palabras que una persona puede leer. Lo que escribes con él es un _programa_, como las aplicaciones de tu teléfono o el navegador que usas cada día.

Muchos lenguajes te dejan programar sin saber qué pasa dentro de la computadora. Rust no lo esconde: te deja decidir cómo se usa la memoria, y para decidir bien conviene saber qué hay dentro. Así que antes de la primera línea de Rust, una pregunta: ¿qué pasa dentro de tu computadora cuando un programa funciona?

== Todo son ceros y unos

Piensa en el interruptor de la luz de tu cuarto: solo puede estar encendido o apagado. Dentro de tu computadora hay miles de millones de interruptores así, tan pequeños que no se ven ni con lupa. Se llaman #termino("transistor")[*transistores*].

La computadora no entiende palabras ni dibujos: solo sabe si cada interruptor está encendido o apagado. Para anotarlo usamos dos números: *1* para encendido y *0* para apagado. Cada interruptor guarda un #termino("bit")[*bit*], el trocito de información más pequeño que existe.

Un bit solo puede decir «sí» o «no». Por eso se juntan de ocho en ocho, y a ese grupo lo llamamos #termino("byte")[*byte*]. Con ocho interruptores hay 256 combinaciones distintas, y cada una es un número del 0 al 255.

¿Cómo se lee ese número? Cada casilla vale el doble que la de su derecha: la última vale 1, la de al lado 2, después 4, 8… hasta 128. Se suman las casillas encendidas, y las apagadas no cuentan. Para las letras, todas las computadoras usan la misma tabla, llamada _ASCII_, que le da a cada letra un número. Así, `01000001` es el número 65, y el 65 es la `A`:

#bits-paso-a-paso

¿Y una foto, una canción o este mismo libro? Lo mismo, pero con muchísimos más bytes.

Esto lo usarás desde tus primeros programas: en Rust eliges si un número ocupa 1, 2, 4 u 8 bytes. Con un solo byte puedes contar hasta 255; si necesitas más, eliges uno más grande. Lo verás en el capítulo de tipos de datos.

== La cocina de tu computadora

Imagina una cocina. El #termino("procesador")[*procesador*] (CPU) es el cocinero: hace todo el trabajo, rapidísimo. La #termino("ram")[*memoria*] (RAM) es la mesa: ahí está lo que se usa ahora mismo. Y el #termino("disco")[*disco*] es la despensa: guarda todo lo demás, aunque apagues la computadora.

#tres-piezas

Un programa es una receta para ese cocinero. Mientras no lo usas, descansa en la despensa; al abrirlo, se lleva a la mesa y el cocinero lo sigue paso a paso.

Pero el cocinero solo entiende un idioma: pasos diminutos escritos en ceros y unos. `10110000 01100001`, por ejemplo, quiere decir «guarda la letra _a_ en tu mano». Escribir recetas enteras así sería agotador, y casi imposible de leer. Por eso existen los lenguajes de programación, como Rust: idiomas a medio camino entre las personas y la máquina, con palabras que se pueden leer y reglas exactas, sin dobles sentidos. En Rust, por ejemplo, `println!("Hola")` quiere decir «escribe _Hola_ en la pantalla». Un programa traductor convierte lo que escribes en los pasos del cocinero. C, Java y Python son otros lenguajes.

Cuando escribas en Rust, estarás escribiendo recetas, y Rust tiene dos virtudes que lo hacen especial en esta cocina:

- *Le habla al cocinero en su propio idioma.* Antes de que tu programa empiece, Rust lo traduce entero a las instrucciones que entiende el procesador. Otros lenguajes, como Python, eligen otro camino: un traductor trabaja al lado del cocinero mientras cocina. Es muy cómodo para probar ideas rápido; a cambio, el cocinero va algo más despacio. Cada forma tiene su sitio, y Rust eligió la velocidad.
- *Cuida la mesa.* La mesa no es infinita: si se llena de platos que ya nadie usa, al final no cabe nada más. Rust sabe exactamente cuándo deja de usarse cada plato y lo retira en ese momento.

Esa segunda virtud es la gran idea de Rust, y la irás descubriendo a lo largo del libro.

== La memoria: casilleros con dirección

La memoria, la mesa de la cocina, está dividida en una fila enorme de casilleros. Cada casillero guarda un byte y tiene un número único, su #termino("direccion")[*dirección*]. Cuando tu programa guarda un dato, ocupa uno o varios casilleros: un número pequeño cabe en uno, y una palabra como «Hola» necesita uno por letra, cada una con su número de la tabla ASCII. Para leer un dato, el procesador no busca casillero por casillero: va directo a su dirección.

#casilleros

Las direcciones de verdad son números mucho más largos, y se suelen escribir de otra forma, en _hexadecimal_ (por ejemplo, `0x5a10`). Lo verás más adelante; por ahora basta con números pequeños.

Más adelante leerás palabras como _referencia_ o _puntero_. No te asusten: guardan la dirección de un casillero, como el 1002 de la figura.

¿Y quién decide qué casilleros usa cada parte del programa, y cuándo se devuelven? Esa pregunta es el corazón de Rust, y la responderemos en el capítulo de propiedad.

== Cuando algo sale mal

#grid(columns: (1fr, 4.2cm), column-gutter: 1cm, align: horizon,
  [
    Muchos de los ataques informáticos más conocidos aprovecharon descuidos con la memoria.

    En las películas, entrar en un sistema parece magia. En la realidad, muchos atacantes simplemente entendían la memoria mejor que quien había escrito el programa. Uno de sus trucos más conocidos empieza con algo tan sencillo como una contraseña.
  ],
  figure(
    image("../assets/hacker.svg", width: 3.2cm),
    caption: [El hacker de las películas. El de verdad solo conocía la memoria mejor que quien escribió el programa.],
  ),
)

Imagina un programa que te pide una contraseña. Para guardarla, reserva 8 casilleros en la memoria. Justo al lado, en los casilleros vecinos, guarda su *permiso*: la respuesta a «¿puede entrar esta persona?». Al principio, el permiso dice NO, y el programa solo lo cambia a SÍ si la contraseña es correcta.

Ahora llega alguien y escribe 10 letras en lugar de 8. Lenguajes como C no comprueban si caben: simplemente siguen escribiendo, casillero tras casillero. Las 8 primeras letras llenan el espacio de la contraseña… y las 2 que sobran caen encima del permiso. Si esas 2 letras son «SÍ», el programa cree que esa persona puede entrar, aunque nunca supo la contraseña.

Este truco se llama #termino("desbordamiento")[*_buffer overflow_*] (desbordamiento de búfer). Un #termino("bufer")[_buffer_] es solo un espacio reservado en la memoria, y desbordarlo (_overflow_) es pasarse de él, como cuando llenas un vaso con demasiada agua. Con trucos como este, un atacante puede llegar a tomar el control de un programa. No es solo teoría: en 1988, el gusano Morris usó un _buffer overflow_, entre otros fallos, para colarse en miles de computadoras conectadas a internet @spafford1989worm. Y no es cosa del pasado: el equipo de Google Chrome calcula que unos 7 de cada 10 fallos de seguridad graves de su navegador son descuidos con la memoria@chromium2026memoria.

#desbordamiento

En Rust esto no pasa. Rust sabe cuántos casilleros reservó para la contraseña y lo comprueba cada vez que escribe: si algo no cabe, el programa se detiene con un error en lugar de pisar a los vecinos, y el permiso sigue diciendo NO.

#ya-sabes[
  Tu computadora son miles de millones de interruptores que hablan en ceros y unos: 8 bits forman un byte. Trabaja como una cocina: el procesador cocina, la memoria es la mesa y el disco, la despensa. La memoria es una fila de casilleros, cada uno con su dirección. Si un programa escribe donde no debe, pisa casilleros ajenos; Rust nació para que eso no ocurra, y en el próximo capítulo verás cómo.
]

#v(1fr)

#camino-ferris([Ceros y unos], [Procesador, RAM y disco], [La memoria], [_Buffer overflow_])
