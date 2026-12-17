// ══════════════════════════════════════════════════════════════
// Kit de dibujo del libro: piezas comunes para que todas las figuras
// se lean igual. Reglas:
//   · Naranja Rust = lo importante / lo que hace Rust
//   · Azul = datos y resultados   · Rojo = error   · Verde = bien
//   · Gris = contexto
//   · El código siempre en letra de código; el texto, en la del libro
//   · Una figura = una idea
// ══════════════════════════════════════════════════════════════
#import "/src/config/tema.typ": *

#let kit-importante = rust-orange
#let kit-dato = azul
#let kit-error = rgb("#B3261E")
#let kit-bien = rgb("#2E7D5B")
#let kit-contexto = rust-mid
#let kit-gris = luma(238)
#let kit-mono = ("JetBrains Mono", "IBM Plex Mono")

// Texto pequeño de figura: nota gris o de un color
#let etiqueta(t, color: kit-contexto, peso: "regular", tam: 9pt) = text(tam, fill: color, weight: peso, t)
#let codigo(t, color: rust-dark, tam: 9.5pt) = text(tam, font: kit-mono, fill: color, ligatures: false, features: (calt: 0), t)

// Un casillero de memoria (cuadrado). `tono`: none = gris; un color = relleno claro y borde de ese color
#let casillero(contenido, tono: none, ancho: 0.8cm, alto: auto, mono: true) = {
  let fondo = if tono == none { kit-gris } else { tono.lighten(75%) }
  let tinta = rust-dark
  box(width: ancho, height: if alto == auto { ancho } else { alto }, radius: 3pt, fill: fondo,
    stroke: if tono == none { none } else { 0.9pt + tono },
    align(center + horizon,
      if mono { text(10pt, font: kit-mono, weight: "bold", fill: tinta, contenido) }
      else { text(10.5pt, weight: "bold", fill: tinta, contenido) }))
}

// Fila de casilleros con índices encima (0, 1, 2…). `tonos`: (índice: color)
#let fila(valores, indices: true, tonos: (:), ancho: 0.8cm, separacion: 3pt) = grid(
  columns: (ancho,) * valores.len(), column-gutter: separacion, row-gutter: 4pt,
  ..if indices { range(valores.len()).map(i => align(center, etiqueta(str(i), tam: 8pt))) },
  ..valores.enumerate().map(((i, v)) =>
    casillero(if type(v) == str { v } else { str(v) }, tono: tonos.at(str(i), default: none), ancho: ancho)),
)

// Corchete bajo un grupo, con su etiqueta
#let corchete(t, color: kit-contexto) = {
  box(width: 100%, height: 5pt, stroke: (left: 1pt + color, right: 1pt + color, bottom: 1pt + color))
  v(-1pt)
  align(center, etiqueta(t, color: color))
}

// Círculo naranja con número: orden de los pasos
#let numero-paso(n) = box(baseline: 25%, circle(radius: 6.5pt, fill: kit-importante, stroke: none,
  align(center + horizon, text(8pt, weight: "bold", fill: white, str(n)))))

// Iconos dibujados (no dependen de la fuente): círculo de color con ✓ o ✗ en blanco
#let icono(bien, tam: 11pt) = box(baseline: 18%, width: tam, height: tam, {
  let c = if bien { kit-bien } else { kit-error }
  let t = 0.13 * tam
  place(circle(radius: tam / 2, fill: c, stroke: none))
  let trazo = (paint: white, thickness: t, cap: "round", join: "round")
  if bien {
    place(curve(stroke: trazo, curve.move((0.28 * tam, 0.53 * tam)), curve.line((0.44 * tam, 0.69 * tam)), curve.line((0.73 * tam, 0.35 * tam))))
  } else {
    place(curve(stroke: trazo, curve.move((0.33 * tam, 0.33 * tam)), curve.line((0.67 * tam, 0.67 * tam))))
    place(curve(stroke: trazo, curve.move((0.67 * tam, 0.33 * tam)), curve.line((0.33 * tam, 0.67 * tam))))
  }
})

// Etiqueta en forma de píldora con su icono: para marcar lo correcto y lo incorrecto
#let pildora(bien, t) = {
  let c = if bien { kit-bien } else { kit-error }
  box(fill: c.lighten(88%), radius: 20pt, inset: (left: 4pt, right: 9pt, y: 4pt),
    [#icono(bien) #h(3pt) #text(9.5pt, weight: "bold", fill: c.darken(5%), t)])
}

// Regla numérica: barra con su mínimo y máximo, y marcas opcionales (posición 0–1, texto)
#let regla(minimo, maximo, color: kit-dato, ancho: 100%, marcas: ()) = box(width: ancho, {
  grid(columns: (1fr,), row-gutter: 3pt,
    box(width: 100%, height: 9pt, radius: 4.5pt, fill: color.lighten(55%), {
      for (pos, _) in marcas { place(dx: pos * 100% - 0.5pt, line(angle: 90deg, length: 9pt, stroke: 1pt + color.darken(30%))) }
    }),
    box(width: 100%, {
      place(left, codigo(minimo, color: color.darken(25%)))
      place(right, codigo(maximo, color: color.darken(25%)))
      for (pos, t) in marcas { place(dx: pos * 100% - 1.5em, box(width: 3em, align(center, codigo(t, color: color.darken(25%))))) }
      v(1.1em)
    }),
  )
})

// Caja con título y una idea debajo (para piezas: CPU, compilador…)
#let caja(titulo, idea: none, tono: none, ancho: auto) = {
  let fondo = if tono == none { kit-gris } else { tono }
  let tinta = if tono == none { rust-dark } else { white }
  box(width: ancho, fill: fondo, radius: 6pt, inset: (x: 9pt, y: 7pt), {
    set par(justify: false, leading: 0.4em, spacing: 0.4em)
    set text(fill: tinta, hyphenate: false)
    text(11pt, weight: "bold", titulo)
    if idea != none { linebreak(); text(9pt, idea) }
  })
}

// Flecha horizontal dibujada (no un carácter), centrada en la fila;
// el texto va pegado encima y una copia invisible debajo la mantiene en el centro
#let flecha(t: none, color: kit-contexto, largo: 1.2cm) = {
  let punta = 5pt
  let raya = box(width: largo, height: punta, {
    place(left + horizon, line(length: largo - punta + 1pt, stroke: 1.2pt + color))
    place(right + horizon, polygon(fill: color, stroke: none, (0pt, 0pt), (punta, punta / 2), (0pt, punta)))
  })
  let texto = if t != none { etiqueta(t, color: color, tam: 8pt) } else { [] }
  box(width: largo, align(center, stack(spacing: 2pt, texto, raya, hide(texto))))
}

// ── Dibujos reutilizables (cetz) ──────────────────────────────
#import "@preview/cetz:0.3.4" as _cetz

// Lupa sobre una hoja de código: el compilador, el inspector que revisa la receta
#let dibujo-lupa(color: kit-importante, escala: 1) = _cetz.canvas(length: escala * 1cm, {
  import _cetz.draw: *
  rect((0, 0), (0.95, 1.2), radius: 0.07, fill: white, stroke: 1pt + kit-contexto)
  for (y, fin) in ((0.95, 0.75), (0.75, 0.55), (0.55, 0.7), (0.35, 0.45)) {
    line((0.17, y), (fin, y), stroke: (paint: kit-contexto.lighten(30%), thickness: 1.6pt, cap: "round"))
  }
  line((1.05, 0.08), (1.4, -0.27), stroke: (paint: color, thickness: 4pt, cap: "round"))
  circle((0.82, 0.3), radius: 0.33, fill: color.lighten(85%).transparentize(25%), stroke: 2.2pt + color)
})

// Balanza de dos platos: compara dos cosas (assert_eq!). inclinada: el plato izquierdo baja
#let dibujo-balanza(color: kit-dato, inclinada: false, escala: 1) = _cetz.canvas(length: escala * 1cm, {
  import _cetz.draw: *
  let t = (paint: color, thickness: 2pt, cap: "round", join: "round")
  let d = if inclinada { 0.22 } else { 0 }
  line((0.45, 0), (1.15, 0), stroke: t)
  line((0.8, 0), (0.8, 1.15), stroke: t)
  line((0.1, 1.05 - d), (1.5, 1.05 + d), stroke: t)
  circle((0.8, 1.15), radius: 0.07, fill: color, stroke: none)
  for (x, y) in ((0.1, 1.05 - d), (1.5, 1.05 + d)) {
    line((x, y), (x - 0.26, y - 0.5), stroke: 0.8pt + color)
    line((x, y), (x + 0.26, y - 0.5), stroke: 0.8pt + color)
    bezier((x - 0.3, y - 0.5), (x + 0.3, y - 0.5), (x, y - 0.78), fill: color.lighten(80%), stroke: 1.4pt + color)
  }
})
