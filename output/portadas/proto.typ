#set page(paper: "a4", margin: 0pt, fill: rgb("#030305"))
#set text(font: "EB Garamond", fill: white)
#let cols = (rgb("#CE422B"), rgb("#F5C07A"), rgb("#4B90D6"))

// Dibuja una polilínea; puntos en cm respecto al centro del arte
#let linea(pts, s) = place(curve(stroke: s,
  curve.move((pts.first().at(0) * 1cm, pts.first().at(1) * 1cm)),
  ..pts.slice(1).map(p => curve.line((p.at(0) * 1cm, p.at(1) * 1cm)))))

#let lorenz() = {
  let (x, y, z) = (0.1, 0.0, 0.0)
  let dt = 0.006
  let seg = ()
  for i in range(9000) {
    let (dx, dy, dz) = (10 * (y - x), x * (28 - z) - y, x * y - 8 / 3 * z)
    x += dx * dt; y += dy * dt; z += dz * dt
    seg.push((10.5 + x * 0.43, 28 - z * 0.37))
    if seg.len() == 60 {
      let g = gradient.linear(..cols)
      linea(seg, 0.45pt + g.sample(calc.min(100%, z * 2.1 * 1%)).transparentize(25%))
      seg = (seg.last(),)
    }
  }
}

// Fibración de Hopf: círculos de S^3 proyectados a 3D
#let hopf() = {
  for (k, eta) in (0.55, 0.95, 1.3).enumerate() {
    for j in range(34) {
      let phi = j / 34 * 2 * calc.pi
      let pts = range(121).map(i => {
        let t = i / 120 * 2 * calc.pi
        let a = calc.cos(eta / 1.0 * 0.9) 
        let b = calc.sin(eta * 0.9)
        let (x1, x2) = (a * calc.cos(t + phi), a * calc.sin(t + phi))
        let (x3, x4) = (b * calc.cos(t), b * calc.sin(t))
        let d = 1.15 - x4
        let (X, Y, Z) = (x1 / d, x2 / d, x3 / d)
        (10.5 + X * 3.3, 19.5 + (Y * 0.5 - Z * 0.87) * 3.3)
      })
      linea(pts, 0.4pt + cols.at(k).transparentize(35%))
    }
  }
}

// Interferencia de dos fuentes
#let ondas() = {
  for (k, cx) in ((0, 7.0), (2, 14.0)) {
    for n in range(1, 45) {
      let r = n * 0.23
      place(dx: (cx - r) * 1cm, dy: (20 - r) * 1cm,
        circle(radius: r * 1cm, stroke: 0.7pt + cols.at(k).transparentize(20% + n * 1.7%)))
    }
    place(dx: (cx - 0.12) * 1cm, dy: 19.88cm, circle(radius: 1.2mm, fill: cols.at(1)))
  }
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

#portada(lorenz(), $dot(x) = sigma(y - x)$)
#portada(hopf(), $S^1 arrow.r.hook S^3 arrow.r S^2$)
#portada(ondas(), $I = 4 I_0 cos^2(Delta phi \/ 2)$)
