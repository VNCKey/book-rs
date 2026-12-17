// Figuras del capítulo 19: Tests (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *

// Dos revisiones: el compilador mira si la receta se puede cocinar; el test, si el plato sale bien
#let dos-revisiones = figure(kind: image,
  caption: [El compilador revisa las reglas antes de cocinar. Un test prueba el plato: comprueba que el resultado es el que esperabas.],
  {
    let col(emoji, titulo, pregunta, ejemplo) = box(width: 6.4cm, inset: (x: 10pt, y: 9pt), radius: 6pt,
      fill: kit-gris, {
        set par(justify: false, leading: 0.45em, spacing: 0.5em)
        grid(columns: (auto, 1fr), column-gutter: 8pt, align: horizon,
          text(20pt, font: "Noto Color Emoji", emoji),
          [#text(11pt, weight: "bold", fill: rust-dark, titulo) \ #text(9.5pt, fill: rust-dark, pregunta)])
        v(4pt)
        etiqueta(ejemplo, tam: 9pt)
      })
    grid(columns: (auto, auto), column-gutter: 14pt,
      col("🔎", [Compilador (inspector)], [¿Se puede cocinar?], [Tipos que encajan, préstamos bien hechos…]),
      col("🥄", [Test (probar el plato)], [¿Sale bien?], [Que 1000 con un 20 % dé 800.]),
    )
  })

// Qué compara assert_eq!: left (lo que da la función) y right (lo que esperabas)
#let comprobar = figure(kind: image,
  caption: [`assert_eq!` compara dos valores: `left`, lo que da la función, y `right`, lo que esperabas. Si no son iguales, el test falla.],
  {
    let valor(n, tono) = casillero(n, tono: tono, ancho: 1.3cm, alto: 0.8cm)
    let cab(t) = align(center, etiqueta(t, tam: 8.5pt))
    let signo(t) = align(center + horizon, text(15pt, weight: "bold", fill: rust-dark, t))
    grid(columns: (auto, auto, auto, auto), column-gutter: 12pt, row-gutter: 8pt, align: horizon,
      [], cab[`left`: lo que da], [], cab[`right`: lo que esperas],
      pildora(true, [Pasa]), valor("800", kit-dato), signo("="), valor("800", kit-importante),
      pildora(false, [Falla]), valor("980", kit-error), signo("≠"), valor("800", kit-importante),
    )
  })
