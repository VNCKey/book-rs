#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_10.typ": utf8

== `String`: un texto que crece

Ya conoces `String`: un texto con su ficha en el stack y sus letras en el heap. Por dentro es un `Vec` de bytes, con una garantía más: esos bytes siempre forman un texto válido.

=== Construir textos

`push_str` añade un texto al final y `push` añade un solo `char`. Para juntar varias cosas de una vez, `format!` funciona como `println!`, pero en lugar de imprimir te devuelve un `String`:

```rust
let mut saludo = String::from("Hola");
saludo.push(' ');
saludo.push_str("Ana");
let frase = format!("{}, ¿qué tal?", saludo);
println!("{}", frase);
```

#salida("Hola Ana, ¿qué tal?")

=== Bytes y símbolos

Un texto se guarda en #termino("utf8")[UTF-8]: cada símbolo ocupa solo los bytes que necesita. La `A` cabe en uno; la `ñ` necesita dos; un símbolo chino, tres; el 🦀, cuatro:

#utf8

Por eso `len()` cuenta *bytes*, no letras:

```rust
let texto = "Añ字🦀";
println!("{}", texto.len());             // 10 (bytes)
println!("{}", texto.chars().count());   // 4 (símbolos)
```

`chars()` recorre el texto símbolo a símbolo. Es lo que usas para ir letra por letra:

```rust
for letra in "Año".chars() {
    println!("{}", letra);
}
```

#salida("A\nñ\no")

#error-comun[
  #raw("the type `str` cannot be indexed by `{integer}`"): escribiste `texto[0]`. Rust no deja pedir «la letra 0» con corchetes, porque una posición en bytes puede caer en mitad de una letra (en la `ñ`, por ejemplo). Usa `chars()`.
]

=== Trozos de texto: `&str`

Como con los vectores, con un rango puedes tomar prestado un trozo de un texto: un _slice_. El resultado es un `&str`, como los textos entre comillas:

```rust
let saludo = String::from("Hola Ana");
let parte = &saludo[0..4];      // los bytes del 0 al 3
println!("{}", parte);          // Hola
```

Los números del rango son posiciones en *bytes*. Si un corte cae en mitad de una letra, el programa se detiene: `&"Año"[0..2]` da `end byte index 2 is not a char boundary`. Con textos que no sabes de antemano, es más seguro trabajar con `chars()`.

=== Lo que más vas a usar

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Escribes], [Qué hace], [Resultado],
    [```rs " hola ".trim()```], [Quita los espacios de los lados], [`"hola"`],
    [```rs "hola".to_uppercase()```], [A mayúsculas], [`"HOLA"`],
    [```rs "hola".contains("ol")```], [¿Contiene ese texto?], [`true`],
    [```rs "a-b".replace("-", "+")```], [Reemplaza un texto por otro], [`"a+b"`],
    [```rs "el gato".split_whitespace()```], [Separa en palabras (para recorrer con `for`)], [`el`, `gato`],
  ),
  caption: [Métodos de texto muy usados.],
  supplement: [Tabla],
)

Hay muchos más (buscar, dividir por otro texto, quitar el final…) en la #ver-referencia(<ref-textos>).
