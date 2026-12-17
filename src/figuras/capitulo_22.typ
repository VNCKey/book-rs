// Figuras del capítulo 22: Async (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

// Una barra de tiempo: de `desde` a `hasta` (en ms), en el carril y
#let _ms = 0.02   // cm por milisegundo: 500 ms = 10 cm
#let _barra(desde, hasta, y, t, color) = {
  draw.rect((desde * _ms, y), (hasta * _ms, y + 0.5), radius: 0.08, fill: color.lighten(80%), stroke: 1pt + color)
  draw.content(((desde + hasta) / 2 * _ms, y + 0.25), text(9pt, fill: rust-dark, t))
}

// La regla de tiempo, de 0 a 500 ms, con una marca donde termina todo
#let _regla(y, fin) = {
  draw.line((0, y), (500 * _ms, y), stroke: 0.8pt + kit-contexto)
  for t in (0, 100, 200, 300, 400, 500) {
    draw.line((t * _ms, y), (t * _ms, y - 0.1), stroke: 0.8pt + kit-contexto)
    draw.content((t * _ms, y - 0.18), anchor: "north", text(7.5pt, fill: kit-contexto, str(t) + " ms"))
  }
  draw.line((fin * _ms, y + 1.45), (fin * _ms, y), stroke: (paint: kit-bien, thickness: 1.4pt, dash: "dashed"))
}

// Con .await, una cosa detrás de otra; con join!, las dos esperas a la vez
#let esperar-a-la-vez = figure(kind: image,
  caption: [Arriba, cada `.await` espera a que acabe lo anterior: 500 ms. Abajo, con `join!` las dos esperas van a la vez: lo que dura la más larga, 300 ms.],
  {
    let fila(etiqueta, barras, fin) = canvas(length: 1cm, {
      for (desde, hasta, y, t, c) in barras { _barra(desde, hasta, y, t, c) }
      _regla(-0.25, fin)
    })
    grid(columns: (auto, auto), column-gutter: 14pt, row-gutter: 16pt, align: (right + horizon, left + horizon),
      codigo(".await, .await", tam: 9.5pt),
      fila([], ((0, 300, 0.35, [hervir agua], kit-importante), (300, 500, 0.35, [cortar cebolla], kit-dato)), 500),
      codigo("join!", tam: 9.5pt),
      fila([], ((0, 300, 0.65, [hervir agua], kit-importante), (0, 200, 0.05, [cortar cebolla], kit-dato)), 300),
    )
  })
