// Figuras del capítulo 19: Tests (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/fletcher:0.5.8": diagram, node, edge

// Dos controles en el camino del código: el compilador (reglas) y el test (resultado)
#let dos-revisiones = {
  let control(pos, nombre, papel, fondo) = node(pos, width: 2.8cm, height: 1.4cm, fill: fondo, inset: 5pt,
    align(center, stack(spacing: 6pt, codigo(nombre, tam: 11pt, color: white), text(9pt, fill: white, papel))))
  figure(kind: image,
    caption: [Dos controles. El compilador (el inspector) revisa las reglas; el test prueba el plato: que `con_descuento(1000, 20)` dé `800`.],
    diagram(
      spacing: (26pt, 14pt),
      node-corner-radius: 6pt,
      edge-stroke: 1.2pt + rust-mid,
      node((0, 0), codigo("lib.rs", tam: 10pt), fill: noche.lighten(92%), inset: 8pt),
      control((1, 0), "rustc", [revisa las reglas], rust-orange),
      control((2, 0), "cargo test", [prueba el plato], azul),
      node((3, 0), pildora(true, [800])),
      node((1, 1), pildora(false, [no compila])),
      node((2, 1), pildora(false, [980 ≠ 800])),
      edge((0, 0), (1, 0), "-|>"),
      edge((1, 0), (2, 0), "-|>"),
      edge((2, 0), (3, 0), "-|>", stroke: 1.4pt + kit-bien),
      edge((1, 0), (1, 1), "--|>", stroke: 1pt + kit-error),
      edge((2, 0), (2, 1), "--|>", stroke: 1pt + kit-error),
    ),
  )
}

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
