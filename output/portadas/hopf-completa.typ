#set page(paper: "a4", margin: 0pt, fill: rgb("#030305"))
#set text(font: "EB Garamond", fill: white)
#let cols = (rgb("#CE422B"), rgb("#F5C07A"), rgb("#4B90D6"))

// Dibuja una polilínea; puntos en cm respecto al centro del arte
#let linea(pts, s) = place(curve(stroke: s,
  curve.move((pts.first().at(0) * 1cm, pts.first().at(1) * 1cm)),
  ..pts.slice(1).map(p => curve.line((p.at(0) * 1cm, p.at(1) * 1cm)))))

// Fibración de Hopf a página completa
#let hopf() = {
  let etas = (0.25, 0.5, 0.75, 1.0, 1.22, 1.4)
  for (k, eta) in etas.enumerate() {
    let color = cols.at(calc.rem(k, 3))
    for j in range(44) {
      let phi = j / 44 * 2 * calc.pi
      let pts = range(161).map(i => {
        let t = i / 160 * 2 * calc.pi
        let (a, b) = (calc.cos(eta), calc.sin(eta))
        let (x1, x2) = (a * calc.cos(t + phi), a * calc.sin(t + phi))
        let (x3, x4) = (b * calc.cos(t), b * calc.sin(t))
        let d = 1.12 - x4
        let (X, Y, Z) = (x1 / d, x2 / d, x3 / d)
        // inclinación de la cámara
        let (U, V) = (X, Y * 0.42 - Z * 0.91)
        let (c, n) = (calc.cos(-24deg), calc.sin(-24deg))
        (11.5 + (U * c - V * n) * 6.4, 19.5 + (U * n + V * c) * 6.4)
      })
      linea(pts, 0.35pt + color.transparentize(48%))
    }
  }
  // velo oscuro arriba para que el título se lea
  place(rect(width: 100%, height: 15cm, stroke: none, fill: gradient.linear(
    (rgb("#030305"), 0%), (rgb("#030305").transparentize(15%), 60%), (rgb("#030305").transparentize(100%), 100%), angle: 90deg)))
}
#let portada(arte, formula) = page[
  #place(top + left, arte)
  #place(dx: 2.2cm, dy: 2.5cm, text(20pt, tracking: 3pt)[VNCKey])
  #place(dx: 2.2cm, dy: 4.3cm, text(96pt, weight: "bold", fill: cols.at(0))[Rust])
  #place(dx: 2.2cm, dy: 7.8cm, text(28pt, weight: "bold")[Software seguro])
  #place(dx: 2.2cm, dy: 9.2cm, text(18pt, fill: cols.at(1))[Diviértete reescribiendo el mundo])
  #place(bottom + left, dx: 2.2cm, dy: -1.5cm, text(13pt, fill: luma(170), formula))
  #place(bottom + right, dx: -1.5cm, dy: -1.5cm, text(18pt)[Alex Villanueva])
]

#portada(hopf(), $S^1 arrow.r.hook S^3 arrow.r S^2$)
