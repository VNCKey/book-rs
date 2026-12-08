#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_06.typ": char-por-dentro

== Un carácter: `char`

Un `char` guarda *un solo* carácter: una letra, una cifra, un signo o incluso un emoji. Se escribe entre comillas simples: `'A'`. Las comillas dobles, `"Hola"`, son para textos de varias letras, que tienen su propio capítulo.

Por dentro, cada símbolo es un número. Hay una lista mundial, #termino("unicode")[_Unicode_], que le da un número a cada símbolo de todos los idiomas: la `A` es el 65 que viste en el capítulo 1, y el 🦀 es el 129 408. Un byte solo llega hasta 255, así que Rust le da a cada `char` 4 bytes, sitio de sobra para cualquier número. ¿Y cómo se reparte un número grande entre varios casilleros? Dividiendo entre 256 y guardando lo que sobra, igual que separas las cifras de un número dividiendo entre 10:

#char-por-dentro

```rust
let letra = 'A';
let enie: char = 'ñ';
let siete = '7';        // un símbolo, no el número 7
let cangrejo = '🦀';    // la mascota de Rust
```

Fíjate en `'7'`: es el dibujo de la cifra, no un número. No puedes sumarle 1, igual que no puedes sumarle 1 a la letra `A`.

Algunos caracteres no se pueden escribir tal cual, como el salto de línea. Para esos se usa la barra invertida: `'\n'` es «salta a la línea siguiente» y `'\t'` es un tabulador. La lista completa, y los métodos para preguntar si un `char` es letra, cifra o espacio, están en la #ver-referencia(<ref-caracteres>).
