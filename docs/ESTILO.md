# Estilo del libro: lo que le gusta al autor

Reglas aprendidas revisando los capítulos 1 a 6 con el autor (dic. 2026).
Valen para cualquier persona o IA que escriba o revise el libro.

## Para quién se escribe
- Lectores desde cero, con TDAH, y también expertos. Sencillo, **pero nunca infantil**: nada de «Sé abrir la terminal» con casillas para marcar.
- Sin jerga sin explicar. Si una palabra es nueva, se explica en una frase y se añade al glosario (`#termino`).
- Nada de frases de manual («pilares fundamentales», «tipado estático», «en tiempo de compilación»): decirlo con palabras normales.
- Una analogía que recorre el libro: la cocina (CPU = cocinero, RAM = mesa, disco = despensa, compilador = inspector) y los casilleros de memoria del capítulo 1. Reutilizarla en vez de inventar otra.

## Orden de lo que se enseña
- Nunca usar algo antes de explicarlo. Ejemplo: nada de `&str`, `String`, `unsafe`, `Option` en los primeros capítulos; usar números (`edad`, `puntos`).
- Si un tipo aparece antes de su capítulo (`i32`, `u32`), dar al menos cómo leer su nombre.
- Lo avanzado no se borra: va a la «Referencia rápida» al final del libro (`src/final/referencia.typ`, tablas cortas de métodos por tipo; en el capítulo se enlaza con `#ver-referencia(<ref-...>)`) o al capítulo donde se usa de verdad (copia en `archivo/` con nota de destino).

## Visual antes que texto
- Si un bloque de texto se puede dibujar, se dibuja. Figuras **compactas**: mucho significado en poco espacio (una franja mejor que dos cajas grandes).
- Todas las figuras con el kit `src/figuras/kit.typ`. Colores con significado fijo: naranja Rust = lo importante; azul = datos/resultados; rojo = error; verde = bien; gris = contexto.
- Código con colores y leyenda (`#resaltado` + `#leyenda`) cuando hay que distinguir partes (por ejemplo, declaración frente a expresión).
- Un ejemplo, una idea. Mejor dos bloques pequeños que uno grande.
- Lo que aprendimos con la figura del 🦀 (cap. 6, caracteres): una figura que se lee **de arriba abajo, paso a paso** (qué es → cómo se calcula → cómo queda), con **flechas que unen cada dato con su sitio**, explica más que varios párrafos. Sin adornos: si marea, quitar etiquetas, números de paso y flechas de más. **Lo que es lo mismo lleva el mismo color y marco** (el 129 408 arriba y en la división). Datos reales, comprobados con `rustc`, pero sin cuentas de experto que no hagan falta.

## Cajas y elementos repetidos
- Mismo aspecto en todo el libro: tablas, cajas, bloques de código y salidas. El estilo vive en reglas globales y componentes, nunca en ajustes sueltos (`align:`, `fill:` en una tabla).
- Cajas solo si aportan: nada de «En simple» o «A fondo» que repitan el texto. Pocas cajas por capítulo.
- Salida de un programa: siempre `#salida(...)` (ventanita `>_ SALIDA`), separada del comando.
- Nombre de archivo en el bloque cuando es un archivo completo: `#en-archivo("src/main.rs")[...]`.

## Páginas
- Sin páginas casi vacías (una caja sola en una página) ni títulos solos al final de una página.
- Código y su leyenda siempre juntos (`#block(breakable: false)`).

## Cómo trabajar con el autor
- Proponer y esperar su «sí» antes de quitar contenido; añadir y mejorar sí se puede mostrar directamente.
- Probar todo ejemplo de Rust con `rustc` (y decir qué error da cuando es a propósito).
- Un commit por cambio aprobado; nunca `push`.
- Pocos paquetes de Typst y bien elegidos: codly, fletcher/cetz, glossarium (pinit en reserva). Uno nuevo solo si hace algo que estos no hacen.
- Ideas para una versión impresa (QR con tiaoma, márgenes clásicos con tschich): dejarlas para el final.
