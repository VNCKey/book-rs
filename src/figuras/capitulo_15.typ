// Figuras del capítulo 15: Genéricos (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

#let _t(x, color: rust-dark) = codigo(x, tam: 11pt, color: color)
// Un hueco relleno o por rellenar: T en naranja, el tipo en azul
#let _hueco(x, color) = box(inset: (x: 3pt, y: 2.5pt), outset: (y: 1pt), radius: 2pt, fill: color.lighten(85%), stroke: 1pt + color,
  text(weight: "bold", _t(x)))

#let _firma(tipo) = {
  let h = if tipo == none { _hueco("T", kit-importante) } else { _hueco(tipo, kit-dato) }
  let anuncio = if tipo == none { [#_t("<")#h#_t(">")] } else { [] }
  [#_t("fn intercambiar")#anuncio#_t("(a: ")#h#_t(", b: ")#h#_t(") -> (")#h#_t(", ")#h#_t(")")]
}

#let _bajar(t) = canvas({
  import draw: *
  line((0, 0), (0, -0.9), stroke: 1.4pt + kit-dato, mark: (end: "stealth", fill: kit-dato))
  content((0.3, -0.45), anchor: "west", text(10.5pt, fill: rust-dark, style: "italic", t))
})

// Al llamar, cada T se rellena con el tipo de los valores
#let hueco = figure(kind: image,
  caption: [Al llamar a la función, cada `T` se rellena con el tipo de los valores.],
  stack(spacing: 6pt,
    _firma(none),
    _bajar[con #codigo("intercambiar(1, 2)", tam: 10.5pt), `T` es `i32`],
    _firma("i32"),
  ))

// Monomorfización: una función genérica, una copia por cada tipo usado
#let copias = figure(kind: image,
  caption: [Arriba, lo que escribes. Abajo, lo que queda en el programa compilado: una copia para cada tipo que usas.],
  canvas({
    import draw: *
    let p(x) = codigo(x, tam: 9.5pt)
    let hu(x, c) = box(inset: (x: 2.5pt, y: 2pt), outset: (y: 1pt), radius: 2pt, fill: c.lighten(85%), stroke: 1pt + c, text(weight: "bold", p(x)))
    let caja(pos, cuerpo, color) = content(pos, box(inset: (x: 8pt, y: 6pt), radius: 3pt, fill: color.lighten(92%), stroke: 1.3pt + color, cuerpo))
    caja((0, 1.2), [#p("fn intercambiar<")#hu("T", kit-importante)#p(">(…)")], kit-importante)
    for (x, llamada, tipo) in ((-3.5, "intercambiar(1, 2)", "i32"), (3.5, "intercambiar(1.5, 2.5)", "f64")) {
      line((x * 0.3, 0.8), (x, -0.55), stroke: 1.4pt + kit-dato, mark: (end: "stealth", fill: kit-dato))
      content((x * 0.65 + (if x < 0 { -0.2 } else { 0.2 }), 0.25), anchor: if x < 0 { "east" } else { "west" }, codigo(llamada, tam: 9pt, color: rust-mid))
      caja((x, -1), [#p("fn intercambiar(a: ")#hu(tipo, kit-dato)#p(", …)")], kit-dato)
    }
  }))
