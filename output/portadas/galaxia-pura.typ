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

#let nodo(x, y, r, color: oro) = place(dx: (x - r) * 1cm, dy: (y - r) * 1cm,
  circle(radius: r * 1cm, fill: color, stroke: none))
#let aro(x, y, r, s: fino) = place(dx: (x - r) * 1cm, dy: (y - r) * 1cm, circle(radius: r * 1cm, stroke: s))
#let ruta(..p) = linea(p.pos(), fino)

#let satelites() = {
  // 1. teseracto: hipercubo de 4 dimensiones proyectado
  let v4(i) = range(4).map(b => if calc.odd(int(i / calc.pow(2, b))) { 1.0 } else { -1.0 })
  let ver(i) = {
    let (x, y, z, w) = v4(i)
    let k = 2.2 / (3.2 - w)
    p3(3.4, 13.6, 0.72, (x * k, y * k, z * k))
  }
  for i in range(16) { for b in range(4) {
    let j = i + calc.pow(2, b)
    if not calc.odd(int(i / calc.pow(2, b))) {
      linea((ver(i), ver(j)), if b == 3 { 0.35pt + oro.transparentize(55%) } else { fino })
    }
  } }
  for i in range(16) { let (x, y) = ver(i); nodo(x, y, 0.045) }

  // 2. red neuronal: IA
  let capas = ((16.4, (12.7, 13.5, 14.3)), (17.6, (12.3, 13.1, 13.9, 14.7)), (18.8, (13.1, 13.9)))
  for i in range(2) {
    let (x1, a) = capas.at(i); let (x2, b) = capas.at(i + 1)
    for p in a { for q in b { linea(((x1, p), (x2, q)), 0.35pt + oro.transparentize(55%)) } }
  }
  for (x, ys) in capas { for y in ys { nodo(x, y, 0.11) } }

  // 3. planeta: esfera paramétrica y anillos concéntricos
  let (cx, cy, R) = (3.6, 23.1, 1.02)
  let ver(px, py, pz) = {
    // inclinación del eje: primero hacia la cámara, luego en el plano
    let (c, n) = (calc.cos(-0.38), calc.sin(-0.38))
    let (y, z) = (py * c - pz * n, py * n + pz * c)
    let (g, h) = (calc.cos(-0.35), calc.sin(-0.35))
    ((cx + R * (px * g - y * h), cy + R * (px * h + y * g)), z)
  }
  // traza por tramos: lo de atrás tenue, lo que tapa el planeta no se dibuja
  let traza(f, n, anillo: false) = for i in range(n) {
    let (p, z) = ver(..f(i / n)); let (q, _) = ver(..f((i + 1) / n))
    let tapado = z < 0 and calc.pow(p.at(0) - cx, 2) + calc.pow(p.at(1) - cy, 2) < R * R
    if not (anillo and tapado) {
      linea((p, q), if z >= 0 { 0.5pt + oro.transparentize(15%) } else { 0.3pt + oro.transparentize(72%) })
    }
  }
  for j in range(1, 8) { let lat = -calc.pi / 2 + j * calc.pi / 8
    traza(k => (calc.cos(lat) * calc.cos(k * tau), calc.sin(lat), calc.cos(lat) * calc.sin(k * tau)), 90) }
  for j in range(8) { let lon = j * calc.pi / 8
    traza(k => (calc.cos(k * tau) * calc.cos(lon), calc.sin(k * tau), calc.cos(k * tau) * calc.sin(lon)), 90) }
  aro(cx, cy, R, s: 0.7pt + oro)
  for r in (1.42, 1.52, 1.62, 1.84) {
    traza(k => (r * calc.cos(k * tau), 0.0, r * calc.sin(k * tau)), 160, anillo: true) }

  // 4. constelación de Cáncer (el cangrejo, como Ferris)
  let e = ((16.7, 22.2), (17.5, 23.1), (17.7, 23.8), (16.6, 24.7), (18.9, 24.4))
  ruta(e.at(0), e.at(1), e.at(2), e.at(3)); ruta(e.at(2), e.at(4))
  for (i, (x, y)) in e.enumerate() { nodo(x, y, if i == 4 { 0.13 } else { 0.09 }); aro(x, y, 0.22, s: 0.3pt + oro.transparentize(60%)) }

  // 5. agujero negro: malla del espacio-tiempo curvado
  let hundir(u, v) = (10.5 + u * (1 + 0.18 * v), 24.8 + v * 0.55 + 1.0 * calc.exp(-(u * u + 4 * v * v) / 1.1))
  for j in range(5) { curva(80, k => hundir(-2.6 + 5.2 * k, -0.9 + j * 0.45), s: 0.45pt + oro.transparentize(40%)) }
  for i in range(11) { curva(60, k => hundir(-2.6 + i * 0.52, -0.9 + 1.8 * k), s: 0.45pt + oro.transparentize(40%)) }

  // estrellas sueltas
  for (x, y) in ((6.2, 12.4), (14.4, 11.9), (2.3, 18.4), (18.8, 18.2), (6.4, 23.6), (14.8, 23.8)) {
    nodo(x, y, 0.05, color: oro.transparentize(40%))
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
