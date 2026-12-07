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

// centro: galaxia espiral (estrellas sobre brazos logarítmicos)
#let azar(n) = calc.fract(calc.abs(calc.sin(n * 12.9898) * 43758.5453))

#let centro() = {
  let (cx, cy) = (10.5, 18.5)
  // disco inclinado y girado
  let proy(r, a) = {
    let (x, y) = (r * calc.cos(a), r * calc.sin(a) * 0.52)
    let g = -0.42
    (cx + x * calc.cos(g) - y * calc.sin(g), cy + x * calc.sin(g) + y * calc.cos(g))
  }
  let punto((x, y), radio, color) = place(dx: x * 1cm - radio, dy: y * 1cm - radio,
    circle(radius: radio, fill: color, stroke: none))
  let tono = gradient.linear(white, cols.at(1), cols.at(0), cols.at(2))

  // resplandor del núcleo
  place(dx: (cx - 2.4) * 1cm, dy: (cy - 2.4) * 1cm, circle(radius: 2.4cm, stroke: none,
    fill: gradient.radial((cols.at(1).transparentize(35%), 0%), (cols.at(0).transparentize(85%), 40%), (cols.at(0).transparentize(100%), 100%))))

  for i in range(3600) {
    let t = azar(i + 1)
    let r = 0.15 + 5.4 * calc.pow(t, 1.25)
    let brazo = calc.rem(i, 2) * calc.pi
    let ruido = (azar(i + 7000) + azar(i + 9000) - 1) * 0.75
    let a = brazo + 2.7 * calc.ln(r + 0.35) + ruido
    let radio = (0.12 + 0.55 * calc.pow(azar(i + 3000), 5)) * 1mm
    punto(proy(r + (azar(i + 5000) - 0.5) * 0.35, a), radio, tono.sample(t * 100%).transparentize(10% + t * 35%))
  }
  // núcleo denso y halo disperso
  for i in range(700) {
    punto(proy(1.1 * calc.pow(azar(i + 11000), 1.8), azar(i + 13000) * tau), 0.18mm, rgb("#FFF1D6").transparentize(25%))
  }
  for i in range(350) {
    punto(proy(6.2 * azar(i + 17000), azar(i + 19000) * tau), 0.1mm, white.transparentize(55%))
  }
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

#portada([#centro() #satelites()], $r = a e^(b theta)$)
