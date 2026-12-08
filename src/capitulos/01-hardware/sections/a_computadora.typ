#import "/src/config/global.typ": *
#import "/src/figuras/capitulo_01.typ": *

= Cómo funciona tu computadora

#columns(2)[
	Hoy en día, programar se parece a manejar un coche moderno: pisas el acelerador y avanza, sin saber qué pasa bajo el capó. Es cómodo, y no tiene nada de malo. Pero Rust es distinto: te da las llaves del motor. Te deja decidir cosas que otros lenguajes esconden, y para decidir bien, primero hay que abrir el capó. Así que, antes de escribir tu primera línea de código, echemos un vistazo a lo que hay dentro de tu computadora.

	No importa qué tan complicado o avanzado parezca el código en el monitor: al final del día, tu computadora no es más que un inmenso entramado de circuitos y millones de transistores microscópicos, encendiéndose y apagándose en un mar incesante de ceros y unos. Veamos cómo algo tan simple se convierte en todo lo que ves en pantalla.

	== Todo son ceros y unos
	Piensa en el interruptor de la luz de tu cuarto: solo puede estar encendido o apagado. Dentro de tu computadora hay millones de interruptores así, tan pequeños que no se ven ni con lupa. Se llaman #termino("transistor")[*transistores*].

	La computadora no entiende palabras ni dibujos; lo único que sabe es si cada interruptor está encendido o apagado. Para anotarlo usamos dos números: *1* para encendido y *0* para apagado. Cada interruptor guarda un #termino("bit")[*bit*], el trocito de información más pequeño que existe.

	Un bit solo puede decir «sí» o «no», que es muy poco. Por eso se juntan de ocho en ocho, y a ese grupo lo llamamos #termino("byte")[*byte*]. Con ocho interruptores hay 256 combinaciones distintas: de sobra para darle una a cada letra.

	#bits-a-letra

	¿Y una foto, una canción o este mismo libro? Lo mismo, pero con muchísimos más bytes. Todo lo que ves en tu pantalla es, en el fondo, un montón de interruptores encendidos y apagados.

	Esto lo usarás desde tus primeros programas: en Rust eliges si un número ocupa 1, 2, 4 u 8 bytes. Con un solo byte puedes contar hasta 255; si necesitas más, eliges uno más grande. Lo verás en el capítulo de tipos de datos.

	== La cocina de tu computadora
	Imagina una cocina. El #termino("procesador")[*procesador*] (CPU) es el cocinero: hace todo el trabajo, rapidísimo. La #termino("ram")[*memoria*] (RAM) es la mesa: ahí está lo que se usa ahora mismo. Y el #termino("disco")[*disco*] es la despensa: guarda todo lo demás, aunque apagues la computadora.

	#tres-piezas

	Un programa es una receta para ese cocinero. Mientras no lo usas, descansa en la despensa; al abrirlo, se lleva a la mesa y el cocinero lo sigue paso a paso. Cuando escribas en Rust, estarás escribiendo recetas, y Rust tiene dos virtudes que lo hacen especial en esta cocina:

	- *Le habla al cocinero en su propio idioma.* Antes de que tu programa empiece, Rust lo traduce entero a las instrucciones que entiende el procesador. Otros lenguajes, como Python, necesitan un traductor trabajando al lado del cocinero mientras cocina, y eso lo hace más lento.
	- *Cuida la mesa.* La mesa no es infinita: si se llena de platos que ya nadie usa, la cocina se vuelve torpe y al final no cabe nada más. Rust sabe exactamente cuándo deja de usarse cada plato y lo retira en ese momento.

	Esa segunda virtud es la gran idea de Rust, y la irás descubriendo a lo largo de todo el libro.

	== La memoria: casilleros con dirección
	La memoria es una fila enorme de casilleros. Cada casillero guarda un byte y tiene un número único, su #termino("direccion")[*dirección*]. Cuando tu programa guarda un dato, ocupa uno o varios casilleros; para leerlo de nuevo, el procesador va directo a esa dirección.

	#casilleros

	Más adelante leerás palabras como _referencia_ o _puntero_. No te asusten: son solo la dirección de un casillero, como el 1002 de la figura.

	¿Y quién decide qué casilleros usa cada parte del programa, y cuándo se devuelven? Esa pregunta es el corazón de Rust, y la responderemos en el capítulo de propiedad.

	== Cuando algo sale mal
	Fue en los descuidos con la memoria donde nació la era de los hackers.

	#figure(
		image("../assets/hacker.svg", width: 38%),
		caption: [El hacker de las películas. El de verdad solo conocía la memoria mejor que quien escribió el programa.],
	)

	El cine nos hizo creer que vulnerar un sistema requería de hechizos digitales. La realidad era mucho más terrenal: los atacantes simplemente entendían la memoria mejor que los propios creadores del programa. Veamos uno de sus trucos más famosos con un ejemplo.

	Imagina un programa que te pide una contraseña. Para guardarla, reserva 8 casilleros en la memoria. Justo al lado, en los casilleros vecinos, guarda una nota para sí mismo: «¿puede entrar esta persona?». Al principio, la nota dice NO.

	Ahora llega alguien y escribe 10 letras en lugar de 8. Lenguajes como C no comprueban si caben: simplemente siguen escribiendo, casillero tras casillero. Las 8 primeras letras llenan el espacio de la contraseña… y las 2 que sobran caen encima de la nota. Si esas 2 letras son «SÍ», el programa cree que esa persona puede entrar, aunque nunca supo la contraseña.

	#desbordamiento

	Este truco se llama #termino("desbordamiento")[*desbordamiento de búfer*] (_buffer overflow_). Un #termino("bufer")[_búfer_] es solo un espacio reservado en la memoria, y desbordarlo es pasarse de él, como cuando llenas un vaso con demasiada agua.

	Con este y otros trucos parecidos, los atacantes lograban tomar el control de un sistema. No era magia oscura; era física pura aplicada a la máquina.

	En Rust esto no puede pasar: si intentas escribir más allá del espacio reservado, el programa se detiene con un error en lugar de pisar a los vecinos.

	== Lo que te llevas
	Ya sabes que tu computadora son millones de interruptores que hablan en ceros y unos, que trabaja como una cocina y que su memoria es una fila de casilleros. También viste lo que pasa cuando alguien pisa casilleros ajenos. Rust nació justamente para que eso no ocurra. En el próximo capítulo verás cómo.
]
