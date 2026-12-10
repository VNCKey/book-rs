#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_06.typ": char-por-dentro

== Un carácter: `char`

Un `char` guarda *un solo* carácter: una letra, una cifra, un signo o incluso un emoji. Se escribe entre comillas simples: `'A'`. Las comillas dobles, `"Hola"`, son para textos de varias letras, que tienen su propio capítulo.

```rust
let letra = 'A';
let enie: char = 'ñ';
let siete = '7';        // un símbolo, no el número 7
let cangrejo = '🦀';    // la mascota de Rust
```

Fíjate en `'7'`: es el dibujo de la cifra, no un número. No puedes sumarle 1, igual que no puedes sumarle 1 a la letra `A`.

#error-comun[
  `character literal may only contain one codepoint`: `'Hola'` no vale, porque las comillas simples son para un solo carácter. Para un texto, usa dobles: `"Hola"`.
]

Algunos caracteres no se pueden escribir tal cual, como el salto de línea. Para esos se usa la barra invertida: `'\n'` es «salta a la línea siguiente» y `'\t'` es un tabulador. La lista completa, y los métodos para preguntar si un `char` es letra, cifra o espacio, están en la #ver-referencia(<ref-caracteres>).

=== Cómo se guarda

Por dentro, cada símbolo es un número. Lo decide una lista mundial, #termino("unicode")[_Unicode_]: la `A` es el 65 y el 🦀, el 129 408.

Un byte solo llega hasta 255, así que cada `char` ocupa 4 bytes. ¿Cómo se reparte un número grande entre varios casilleros? Se divide entre 256 y se guarda lo que sobra:

#char-por-dentro
