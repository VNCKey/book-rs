// Salida de un programa: lo que aparece en la pantalla al ejecutarlo.
// Una ventanita de terminal neutra (sin estilo de ningún sistema): barra con el
// símbolo >_ en color Rust y la palabra "salida". Así se distingue de los comandos
// (bloque oscuro sin barra) y del código (bloque claro).
#import "/src/config/tema.typ": *

// colores: (línea: color), p. ej. (1: verde, 4: azul), para enlazar con una #leyenda
#let salida(texto, colores: (:)) = block(breakable: false, above: 1em, below: 1.2em, radius: 5pt, clip: true,
  width: 100%, fill: noche.lighten(5%), {
    // barra de la ventana, con una línea fina color Rust debajo
    block(width: 100%, fill: noche.lighten(15%), inset: (x: 12pt, y: 5pt), below: 0pt,
      stroke: (bottom: 1.2pt + rust-orange),
      stack(dir: ltr, spacing: 8pt,
        text(9pt, weight: "bold", fill: rust-orange, font: ("JetBrains Mono", "IBM Plex Mono"))[>\_],
        text(8pt, fill: luma(200), tracking: 1.5pt, weight: "bold")[SALIDA]))
    // lo que imprime el programa
    block(width: 100%, inset: (x: 14pt, y: 9pt), {
      show raw: set text(size: 10.5pt, fill: luma(240))
      show raw.line: it => text(fill: colores.at(str(it.number), default: luma(240)).lighten(30%), it)
      raw(texto, block: true, lang: "txt")
    })
  })
