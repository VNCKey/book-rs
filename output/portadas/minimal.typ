#set page(paper: "a4", margin: 0pt, fill: rgb("#030305"))
#set text(font: "EB Garamond", fill: white)
#let cols = (rgb("#CE422B"), rgb("#F5C07A"), rgb("#4B90D6"))

// Dibuja una polilínea; puntos en cm respecto al centro del arte
#let linea(pts, s) = place(curve(stroke: s,
  curve.move((pts.first().at(0) * 1cm, pts.first().at(1) * 1cm)),
  ..pts.slice(1).map(p => curve.line((p.at(0) * 1cm, p.at(1) * 1cm)))))


#let oro = rgb("#F5C07A")
#let fino = 0.6pt + oro.transparentize(30%)
#let tau = 2 * calc.pi
#let curva(n, f, s: fino) = linea(range(n + 1).map(i => f(i / n)), s)

// proyección de un punto 3D con dos giros fijos
#let p3(cx, cy, e, (x, y, z)) = {
  let (u, w) = (x * calc.cos(0.6) - z * calc.sin(0.6), x * calc.sin(0.6) + z * calc.cos(0.6))
  let v = y * calc.cos(0.45) - w * calc.sin(0.45)
  (cx + u * e, cy + v * e)
}

// centro: un solo toro de fibras de Hopf
#let centro() = for j in range(30) {
  let phi = j / 30 * tau
  let color = gradient.linear(..cols, cols.first()).sample(j / 30 * 100%)
  curva(180, k => {
    let t = k * tau
    let (a, b) = (calc.cos(0.8), calc.sin(0.8))
    let d = 1.25 - b * calc.sin(t)
    p3(10.5, 18.3, 3.1, (a * calc.cos(t + phi) / d, a * calc.sin(t + phi) / d, b * calc.cos(t) / d))
  }, s: 0.65pt + color.transparentize(10%))
}

#let icosaedro(cx, cy, e) = {
  let g = 1.618
  let v = ()
  for a in (-1, 1) { for b in (-g, g) { v += ((0, a, b), (a, b, 0), (b, 0, a)) } }
  for i in range(12) { for j in range(i + 1, 12) {
    let d = v.at(i).zip(v.at(j)).map(((a, b)) => (a - b) * (a - b)).sum()
    if calc.abs(d - 4) < 0.1 { linea((p3(cx, cy, e, v.at(i)), p3(cx, cy, e, v.at(j))), fino) }
  } }
}

#let satelites() = {
  icosaedro(3.4, 13.6, 0.55)
  // nudo de trébol
  curva(200, k => { let t = k * tau
    p3(17.6, 13.4, 0.38, (calc.sin(t) + 2 * calc.sin(2 * t), calc.cos(t) - 2 * calc.cos(2 * t), -calc.sin(3 * t))) })
  // espiral áurea
  curva(200, k => { let t = k * 3.2 * calc.pi
    let r = 0.07 * calc.pow(1.358, t)
    (3.4 + r * calc.cos(t), 23.4 + r * calc.sin(t)) })
  // curva de Lissajous
  curva(240, k => (17.6 + 1.2 * calc.sin(3 * k * tau), 23.4 + 1.2 * calc.sin(4 * k * tau)))
  // onda amortiguada
  curva(200, k => (8.2 + k * 4.6, 25.3 - 0.6 * calc.exp(-2 * k) * calc.sin(k * 10 * tau)))
  // puntos sueltos
  for (x, y) in ((6.2, 12.4), (14.4, 11.9), (2.3, 18.4), (18.8, 18.2), (6.4, 24.2), (14.8, 24.8)) {
    place(dx: x * 1cm, dy: y * 1cm, circle(radius: 0.6mm, fill: oro.transparentize(40%)))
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

#portada([#centro() #satelites()], $S^1 arrow.r.hook S^3 arrow.r S^2$)
