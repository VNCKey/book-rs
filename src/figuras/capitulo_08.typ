// Figuras del capítulo 8: Funciones (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

#let flecha-c(a, b, c, ..extra) = draw.line(a, b, ..extra, stroke: 1.1pt + c, mark: (end: ">", fill: c, size: 0.16))

// Llamar a una función: main salta a saludar, la ejecuta y vuelve justo después.
#let llamada = {
  let linea(y, t, color: rust-dark) = draw.content((0.25, y), anchor: "west", codigo(t, tam: 9pt, color: color))
  figure(kind: image,
    caption: [Al llamar a `saludar()`, el programa salta a la función, la ejecuta entera y vuelve a la línea siguiente.],
    canvas(length: 1cm, {
      // main
      draw.rect((0, -0.15), (4.6, 2.2), radius: 0.12, fill: fondo-codigo, stroke: 0.6pt + luma(210))
      draw.content((0.25, 1.85), anchor: "west", codigo("fn main()", tam: 9pt, color: kit-contexto))
      linea(1.3, "println!(\"Empieza\");")
      linea(0.8, "saludar();", color: kit-importante)
      linea(0.3, "println!(\"Termina\");")
      // saludar
      draw.rect((6.4, 0.45), (10.0, 1.95), radius: 0.12, fill: kit-importante.lighten(90%), stroke: 0.9pt + kit-importante)
      draw.content((6.65, 1.6), anchor: "west", codigo("fn saludar()", tam: 9pt, color: kit-importante))
      draw.content((6.65, 0.95), anchor: "west", codigo("println!(\"¡Hola!\");", tam: 9pt))
      // ida y vuelta
      flecha-c((2.2, 0.85), (6.35, 1.55), kit-importante)
      draw.content((4.6, 1.75), etiqueta([1. va], color: kit-importante, tam: 8.5pt))
      flecha-c((6.35, 0.75), (3.55, 0.3), kit-contexto)
      draw.content((5.3, 0.2), etiqueta([2. vuelve], tam: 8.5pt))
    }))
}

// Pasar valores: cada valor de la llamada va al parámetro de su misma posición.
// Letra monoespaciada: cada carácter mide 0.6 em, así que la flecha sale del centro exacto de cada uno.
#let parametros = {
  let tam = 10.5pt
  let ch = 0.6 * tam / 1cm * 1          // ancho de un carácter, en cm
  let centro(desde, largo) = (desde + largo / 2) * ch
  let (azul, naranja) = (kit-dato, kit-importante)
  let c(t, color: rust-dark) = codigo(t, tam: tam, color: color)
  figure(kind: image,
    caption: [Al llamar a `sumar(5, 3)`, el primer valor va al primer parámetro y el segundo al segundo: `a` vale 5 y `b` vale 3.],
    canvas(length: 1cm, {
      draw.content((-0.3, 1.6), anchor: "east", etiqueta([llamada], tam: 8.5pt))
      draw.content((0, 1.6), anchor: "west", [#c("sumar(")#c("5", color: azul)#c(", ")#c("3", color: naranja)#c(")")])
      draw.content((-0.3, 0), anchor: "east", etiqueta([función], tam: 8.5pt))
      draw.content((0, 0), anchor: "west", [#c("fn sumar(")#c("a: i32", color: azul)#c(", ")#c("b: i32", color: naranja)#c(")")])
      // "sumar(" = 6 caracteres → el 5 es el 7.º; "fn sumar(" = 9 → "a: i32" empieza en el 10.º
      flecha-c((centro(6, 1), 1.3), (centro(9, 6), 0.3), azul)
      flecha-c((centro(9, 1), 1.3), (centro(17, 6), 0.3), naranja)
    }))
}

// Anatomía de una función que devuelve un valor.
#let anatomia = {
  let parte(t, color, nota) = stack(spacing: 5pt,
    box(fill: color.lighten(88%), radius: 3pt, inset: (x: 4pt, y: 4pt), codigo(t, tam: 10.5pt, color: color.darken(10%))),
    box(height: 5pt, width: 100%, stroke: (left: 0.8pt + color, right: 0.8pt + color, bottom: 0.8pt + color)),
    align(center, etiqueta(nota, tam: 8.5pt, color: color.darken(10%))))
  figure(kind: image,
    caption: [Las partes de una función. Lo que va después de `->` es el tipo del valor que devuelve; la última línea, sin `;`, es ese valor.],
    stack(spacing: 10pt,
      grid(columns: 4, column-gutter: 3pt, align: top,
        parte("fn", kit-contexto, [es una función]),
        parte("cuadrado", kit-importante, [nombre]),
        parte("(x: i32)", kit-dato, [lo que recibe]),
        parte("-> i32", kit-bien, [lo que devuelve]),
      ),
      align(left, block(fill: fondo-codigo, radius: 4pt, inset: (x: 10pt, y: 6pt), stroke: 0.5pt + luma(225),
        [#codigo("{  ") #box(fill: kit-bien.lighten(88%), radius: 3pt, inset: (x: 4pt, y: 2pt), codigo("x * x", color: kit-bien.darken(10%))) #codigo("  }") #h(8pt) #etiqueta([← sin `;`: este es el valor que sale], color: kit-bien.darken(10%), tam: 8.5pt)])),
    ))
}
