# Estilo del libro: lo que le gusta al autor

Reglas aprendidas revisando los capítulos 1 a 6 con el autor (dic. 2026; la última parte, con Variables y Tipos).
Valen para cualquier persona o IA que escriba o revise el libro.

## Para quién se escribe
- Lectores desde cero, con TDAH, y también expertos. Sencillo, **pero nunca infantil**: nada de «Sé abrir la terminal» con casillas para marcar.
- Sin jerga sin explicar. Si una palabra es nueva, se explica en una frase y se añade al glosario (`#termino`).
- Nada de frases de manual («pilares fundamentales», «tipado estático», «en tiempo de compilación»): decirlo con palabras normales.
- Una analogía que recorre el libro: la cocina (CPU = cocinero, RAM = mesa, disco = despensa, compilador = inspector) y los casilleros de memoria del capítulo 1. Reutilizarla en vez de inventar otra.

## Orden de lo que se enseña
- Nunca usar algo antes de explicarlo. Ejemplo: nada de `&str`, `String`, `unsafe`, `Option` en los primeros capítulos; usar números (`edad`, `puntos`).
- Si un tipo aparece antes de su capítulo (`i32`, `u32`), dar al menos cómo leer su nombre.
- La «Referencia rápida» es solo tablas y frases cortas: **sin bloques de código ni ventanas de terminal**. Un comando va en una fila de tabla; si un ejemplo necesita varias líneas, va en su capítulo.
- Lo avanzado no se borra: va a la «Referencia rápida» al final del libro (`src/final/referencia.typ`, tablas cortas de métodos por tipo; en el capítulo se enlaza con `#ver-referencia(<ref-...>)`) o al capítulo donde se usa de verdad. Lo que se quita queda en el historial de git (decirlo en el mensaje del commit).

- **Cada explicación se entiende sola** (cap. 11): usar solo el ejemplo que el lector tiene delante. Nada de variables de otros capítulos (`texto`, `notas`) ni nombres que salen de la nada (`Cancion`) para explicar algo: si el lector se olvidó, se pierde. Si hace falta recordar algo, decirlo en la misma frase («`push`, que añade un valor a una lista»).
- **En un bloque de código se explica solo lo nuevo**: ni se repite lo que ya enseñó otro capítulo (`-> bool`) ni se deja sin explicar un signo nuevo (`&self`).
- **Definición real, no solo el ejemplo**: primero qué es para cualquier caso («`self` es el primer parámetro de un método…») y después qué es en el ejemplo («aquí, el libro»).
- **Lo que va junto se explica junto**: campo y valor salen de la misma línea (`año: 2025`), y las piezas del código se explican antes de la `#salida`.

## Visual antes que texto
- Si un bloque de texto se puede dibujar, se dibuja. Figuras **compactas**: mucho significado en poco espacio (una franja mejor que dos cajas grandes).
- Todas las figuras con el kit `src/figuras/kit.typ`. Colores con significado fijo: naranja Rust = lo importante; azul = datos/resultados; rojo = error; verde = bien; gris = contexto.
- Código con colores y leyenda (`#resaltado` + `#leyenda`) cuando hay que distinguir partes (por ejemplo, declaración frente a expresión).
- **Términos técnicos en inglés, su idioma original** (texto, figuras y glosario): _garbage collector_, _buffer overflow_, Stack, Heap, `ptr`, `len`, `cap`, owner, borrow… Así el lector se entiende con cualquier experto de otro país y los reconoce en la documentación, los errores y los foros. La primera vez: el término en inglés y su traducción o explicación en español entre paréntesis; después, en inglés. Las palabras corrientes (memoria, casillero, procesador) y las notas explicativas de las figuras van en español.
- Un ejemplo, una idea. Mejor dos bloques pequeños que uno grande.
- Lo que aprendimos con la figura del 🦀 (cap. 6, caracteres): una figura que se lee **de arriba abajo, paso a paso** (qué es → cómo se calcula → cómo queda), con **flechas que unen cada dato con su sitio**, explica más que varios párrafos. Sin adornos: si marea, quitar etiquetas, números de paso y flechas de más. **Lo que es lo mismo lleva el mismo color y marco** (el 129 408 arriba y en la división). Datos reales, comprobados con `rustc`, pero sin cuentas de experto que no hagan falta.
- Lo que aprendimos con el capítulo 9 (propiedad): **varias fotos seguidas** (antes → después, o ✗ «si fuera así» frente a ✓ «lo que hace Rust») se entienden mejor que un dibujo con muchas flechas. Las fotos, una debajo de otra si no caben anchas; nunca apretadas.
- Piezas del kit para marcar: `pildora(true/false, [texto])` (título verde o rojo con icono dibujado; no usar ✓ ✗ como caracteres) y, en `capitulo_09.typ`, `pestana` (etiqueta apoyada encima de un cuadro: una dirección `0x7f20`, `owner`, `borrow`). Las etiquetas nunca tapan datos ni texto.
- **El camino de Ferris** (`camino-ferris` en `src/figuras/capitulo_01.typ`): pie de **cada** capítulo, después del `#ya-sabes`, con `#v(1fr)` delante. Un camino que pasa por **lo aprendido en ese capítulo** (4 o 5 paradas con ✓, dos o tres palabras cada una) y Ferris llegando a la meta (una bandera a cuadros dibujada, sin emoji). Sin estrellitas ni otros adornos. Ejemplo: `#camino-ferris([let y mut], [_Shadowing_], [println!], [Alcances], [Expresiones])`.
- Lo que aprendimos con el capítulo de variables (figuras):
  - **Una figura no repite** el código que está justo encima ni lo que el texto ya explica bien. Si no añade nada, no va.
  - **Sin símbolos de código ni frases dentro del dibujo** cuando el dibujo lo puede decir. Ejemplo del alcance: las llaves `{ }` dibujadas como dos paredes y el casillero encerrado entre ellas, en vez de rótulos como «línea 3 · antes de `{`».
  - **Una misma cosa, un solo dibujo**: el `numero` de fuera es un casillero largo que va de llave a llave, no dos casilleros sueltos.
  - **Tapado = gris y discontinuo** (_shadowing_ y alcance): lo de fuera sigue ahí, apagado, y lo nuevo va delante con una sombra suave.
  - **Estilo de los casilleros**: azul muy claro con borde fino azul; el nombre (`edad`, `u8`) en una pestaña blanca con borde naranja. Nada de rellenos azules fuertes (se ven opacos). Piezas: `_casillero` en `capitulo_05.typ`; `_nombre-tipo` y `_bytes` en `capitulo_06.typ`.
  - **Textos de figura legibles**: si el texto es la información principal, en negro (`rust-dark`), no en gris claro.
  - **Tamaño justo**: una figura sencilla no ocupa todo el ancho; reducirla con `scale(…, reflow: true)`.
  - El rojo se reserva para errores: no usarlo para resaltar algo correcto (parece un fallo).
  - Orden en una sección con programa: código → explicación → figura → `#salida`.
- **Una figura es un diagrama, no un texto en cajas** (cap. 19, Tests): el autor las lee como dibujos. Piezas con un icono y una o dos palabras, flechas que muestran el camino y el resultado con `pildora`; las explicaciones van en el texto o en el pie de figura. **Sin emojis como adorno**: cansan y no se ven bien impresos. Las piezas se distinguen por color y forma (como `rustc` en naranja); un emoji solo si es el dato mismo (el 🦀 de `char`). Si una caja necesita una frase, probablemente sobra o va en el texto.
- Lo que aprendimos con la cocina del cap. 1 (alinear y ordenar):
  - **Cajas paralelas con filas fijas**: dibujo, nombre y texto a la misma altura en todas; nunca que cada caja coloque su contenido a su manera.
  - **Aire alrededor de cada pieza**: un emoji o dibujo tiene su propio espacio y no toca el texto.
  - **Flechas siempre dibujadas** (cetz, como `flecha-c`), con la punta rellena: nunca caracteres `→ ⟶ ←` en una figura.
  - Una flecha con etiqueta va **centrada** respecto a lo que une (la etiqueta encima no la desplaza).
  - Una escala («más espacio ↔ más rápido») es **una sola regla** del ancho del conjunto, no textos sueltos en las esquinas.
  - La analogía **se ve** en la figura (el dibujo), junto al nombre técnico real y lo que lo caracteriza.
- **Que se lea en blanco y negro**: lo que distingue dos cosas no puede ser solo el color. Usar también la forma: línea continua frente a discontinua, más gruesa frente a más fina, una ✗ dibujada. Probar la página en gris (`pdftoppm -gray`).
- Cuando una figura muestra dos casos y el código usa solo uno, **el camino que se recorre va marcado** (flechas continuas y gruesas) y el otro queda en suave con flechas discontinuas (cap. 10, `match` con `Option`).
- Conectar los datos con su origen: si un valor sale de un vector, una flecha une la casilla con el sitio donde aparece (y la posición con el número de `get`).
- Memoria: el dueño en un cuadro de línea continua; un préstamo en un cuadro discontinuo (es temporal). Las flechas salen del borde de su casilla (un punto) y llegan a la cosa, no a su número: el número dice dónde está, con el mismo marco y color que el valor que lo guarda.

## Redacción
- **Nunca citar números de capítulo** en el texto («como viste en el capítulo 5», «los parámetros del capítulo 8»). Corta la lectura y suena a apuntes. Nombrar la idea, no el número: «los parámetros son variables nuevas». Para enlazar de verdad, `#ver-referencia(<...>)`.
- **Primero el concepto, después la analogía, y la comparación al final.** Un capítulo empieza con la definición centrada en Rust: qué es, por qué existe y qué gana Rust. Luego la imagen de la vida diaria (si ayuda). Lo de otros lenguajes (C, Java, Python…) va al final del capítulo, no al principio.
- Empezar desde algo que el lector ya conoce y una pregunta («Cada variable que creas ocupa un sitio en la memoria. ¿Qué pasa con ese sitio cuando ya no se usa?»). Nada de arranques en frío ni frases que no conectan con nada.
- **Sin frases de presentador** que hablan del propio libro o capítulo («Este capítulo lo cuenta en pocas páginas», «Vamos despacio y con dibujos», «Veamos…» de relleno): suenan a IA, no a libro. Ir directo a la idea.
- Sin afirmaciones de más: si Rust tiene un coste (cuesta aprenderlo), decirlo.

- **Títulos sin aspecto de código**: las palabras de Rust en un título o en el índice van con la misma letra y tamaño que las demás, sin recuadro (lo hace solo `global.typ`).
- En el código, `año` se escribe con ñ.

## Cajas y elementos repetidos
- Mismo aspecto en todo el libro: tablas, cajas, bloques de código y salidas.
- Dos bloques que se comparan (`#comparar`): el que compila lleva un ✓ verde dibujado a la derecha de su barra y el que no, una ✗ roja dibujada, con la línea de la barra del mismo color. Sin rótulos «FUNCIONA / NO COMPILA».
- **Datos que forman filas iguales → tabla** (puede llevar dibujos dentro, como los cuadritos de bytes). Nunca dos tablas con los mismos datos: unirlas. Cabeceras con palabras normales («Solo positivos (u)»), sin código sobre el fondo negro, que no se lee.
- `#error-comun` solo para errores que el lector de verdad comete; `#pruebalo` practica lo de **esa** sección. El estilo vive en reglas globales y componentes, nunca en ajustes sueltos (`align:`, `fill:` en una tabla).
- Cajas solo si aportan: nada de «En simple» o «A fondo» que repitan el texto. Pocas cajas por capítulo.
- Salida de un programa: siempre `#salida(...)` (ventanita `>_ SALIDA`), separada del comando.
- Comandos de terminal: ventana oscura con barra TERMINAL. El tipo del bloque dice para qué sistema es: ```` ```sh ```` solo Linux y macOS (con `$` dorado delante), ```` ```powershell ```` solo Windows (con `PS>`), ```` ```bash ```` cualquier sistema (sin símbolo). Nunca marcar como `bash` algo que no es un comando (un `Cargo.toml`, la salida).
- Pasos distintos por sistema: cabecera `#sistema([Linux y macOS], aviso: …, destino: <…>)` con el salto a la página del otro sistema.
- Nombre de archivo en el bloque cuando es un archivo completo: `#en-archivo("src/main.rs")[...]`.

## Páginas
- Sin páginas casi vacías (una caja sola en una página) ni títulos solos al final de una página: el título y su primer párrafo van juntos en `#block(breakable: false)`.
- Código y su leyenda siempre juntos (`#block(breakable: false)`).

## Cómo trabajar con el autor
- Proponer y esperar su «sí» antes de quitar contenido; añadir y mejorar sí se puede mostrar directamente.
- Probar todo ejemplo de Rust con `rustc` (y decir qué error da cuando es a propósito).
- Un commit por cambio aprobado. `push` solo cuando el autor lo pide; la IA no tiene credenciales de GitHub, así que el autor lo hace con `! git push origin main`. Nunca pedirle el token en el chat.
- Pocos paquetes de Typst y bien elegidos: codly, fletcher/cetz, glossarium (pinit en reserva). Uno nuevo solo si hace algo que estos no hacen.
- Ideas para una versión impresa (QR con tiaoma, márgenes clásicos con tschich): dejarlas para el final.
