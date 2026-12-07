// Portada: galaxia espiral con figuras de física y matemática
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
    let (x, y) = (1.22 * r * calc.cos(a), 1.22 * r * calc.sin(a) * 0.52)
    let g = -0.42
    (cx + x * calc.cos(g) - y * calc.sin(g), cy + x * calc.sin(g) + y * calc.cos(g))
  }
  let punto((x, y), radio, color) = place(dx: x * 1cm - radio, dy: y * 1cm - radio,
    circle(radius: radio, fill: color, stroke: none))
  let tono = gradient.linear(white, cols.at(1), cols.at(0), cols.at(2))

  // resplandor del núcleo
  place(dx: (cx - 3.4) * 1cm, dy: (cy - 3.4) * 1cm, circle(radius: 3.4cm, stroke: none,
    fill: gradient.radial((cols.at(1).transparentize(35%), 0%), (cols.at(0).transparentize(85%), 40%), (cols.at(0).transparentize(100%), 100%))))

  for i in range(5200) {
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
  let (rust, _, azul) = cols

  // 1. cono de luz (relatividad): pasado en naranja, futuro en azul
  let (x, y, R, H) = (3.5, 13.5, 1.05, 1.25)
  for (lado, color) in ((-1, azul), (1, rust)) {
    for h in (0.34, 0.67, 1.0) {
      curva(90, k => (x + h * R * calc.cos(k * tau), y + lado * h * H + h * 0.28 * calc.sin(k * tau)),
        s: 0.6pt + color.transparentize(70% - h * 55%))
    }
    for i in range(14) { let t = i / 14 * tau
      linea(((x, y), (x + R * calc.cos(t), y + lado * H + 0.28 * calc.sin(t))), 0.35pt + color.transparentize(40%)) }
  }
  // línea de universo que cruza el presente
  curva(60, k => { let v = 2 * k - 1; (x + 0.28 * calc.sin(v * 2.6), y - v * 1.55) }, s: 0.9pt + oro)
  nodo(x, y, 0.08, color: white)

  // 2. superficie de error y descenso del gradiente (IA)
  let alto(u, v) = (0.55 * (u * u + v * v)
    - 0.9 * calc.exp(-3 * (calc.pow(u - 0.35, 2) + calc.pow(v - 0.2, 2))))
  let sup(u, v) = (17.5 + (u - v) * 0.82, 13.9 + (u + v) * 0.42 - alto(u, v) * 0.95)
  let tono = gradient.linear(rust, oro, azul)
  for i in range(13) {
    let c = -1 + i / 6
    let color = tono.sample(calc.abs(c) * 100%).transparentize(25%)
    curva(40, k => sup(c, -1 + 2 * k), s: 0.45pt + color)
    curva(40, k => sup(-1 + 2 * k, c), s: 0.45pt + color)
  }
  let paso = range(8).map(i => { let f = calc.pow(0.62, i); sup(0.35 - 1.2 * f, 0.2 + 0.7 * f * f) })
  linea(paso, 0.8pt + white)
  for (px, py) in paso { nodo(px, py, 0.055, color: white) }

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
      let c = if anillo { cols.at(2) } else { oro }
      linea((p, q), if z >= 0 { 0.5pt + c.transparentize(10%) } else { 0.3pt + c.transparentize(70%) })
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
  for (i, j) in ((0, 1), (1, 2), (2, 3), (2, 4)) { linea((e.at(i), e.at(j)), 0.6pt + cols.at(2)) }
  for (i, (x, y)) in e.enumerate() { nodo(x, y, if i == 4 { 0.13 } else { 0.09 }, color: if i == 4 { cols.at(0) } else { oro }); aro(x, y, 0.22, s: 0.3pt + oro.transparentize(60%)) }

  // iconos de Rust (fila inferior)
  let yi = 26.85
  // concurrencia: tres hilos trenzados que nunca chocan
  for k in range(3) {
    curva(90, t => (6.5 + 1.8 * t, yi + 0.38 * calc.sin(t * 2 * tau + k * tau / 3)),
      s: 0.7pt + cols.at(k))
  }
  // asincronía: un centro (ejecutor) y tareas en órbitas, cada una a su ritmo
  nodo(10.5, yi, 0.09, color: white)
  for (k, r) in (0.25, 0.43, 0.61).enumerate() {
    aro(10.5, yi, r, s: 0.35pt + cols.at(k).transparentize(45%))
    let a = (0.6, 2.7, 4.5).at(k)
    curva(30, t => (10.5 + r * calc.cos(a - 1.7 * t), yi + r * calc.sin(a - 1.7 * t)), s: 1pt + cols.at(k))
    nodo(10.5 + r * calc.cos(a), yi + r * calc.sin(a), 0.07, color: cols.at(k))
  }
  // multiplataforma: un mismo origen, tres geometrías de destino
  let origen = (12.8, yi)
  for (k, lados) in (3, 4, 6).enumerate() {
    let (x, y) = (14.2, yi + (k - 1) * 0.52)
    linea((origen, (x - 0.2, y)), 0.45pt + cols.at(k).transparentize(25%))
    linea(range(lados + 1).map(i => (x + 0.2 * calc.cos(i / lados * tau), y + 0.2 * calc.sin(i / lados * tau))), 0.7pt + cols.at(k))
  }
  nodo(..origen, 0.09, color: white)

  // estrellas sueltas
  for (x, y) in ((6.2, 12.4), (14.4, 11.9), (2.3, 18.4), (18.8, 18.2), (6.4, 23.6), (14.8, 23.8)) {
    nodo(x, y, 0.05, color: oro.transparentize(40%))
  }
}

#let cielo() = {
  for (x, y, r, color) in ((10.5, 18.5, 10.0, cols.at(0)), (17.5, 9.0, 7.0, cols.at(2)), (3.0, 27.0, 7.0, cols.at(2))) {
    place(dx: (x - r) * 1cm, dy: (y - r) * 1cm, circle(radius: r * 1cm, stroke: none,
      fill: gradient.radial(color.transparentize(88%), color.transparentize(100%))))
  }
  for i in range(350) {
    let brillo = calc.pow(azar(i + 23000), 4)
    place(dx: azar(i + 29000) * 21cm, dy: azar(i + 31000) * 29.7cm,
      circle(radius: (0.07 + 0.2 * brillo) * 1mm, stroke: none, fill: white.transparentize(80% - brillo * 55%)))
  }
}

#let portada(arte, formula) = page[
  #place(top + left, cielo())
  #place(top + left, arte)
  #let margen = 1.8cm
  #let mayus(t, size: 11pt, fill: white, tracking: 4pt) = text(size, fill: fill, tracking: tracking, upper(t))

  // cabecera: marca en dos colores, arriba a la izquierda
  #place(top + left, dx: margen, dy: 1.4cm, text(26pt, weight: "bold", tracking: 1pt)[VNCK#text(fill: cols.at(0))[ey]])

  // título centrado
  #place(top + center, dy: 4cm, text(112pt, weight: "bold", fill: cols.at(0), tracking: -2pt)[Rust])
  #place(top + center, dy: 7.9cm, mayus(size: 21pt, tracking: 8pt)[Software seguro])
  #place(top + center, dy: 9.3cm, text(17pt, style: "italic", fill: cols.at(1))[Diviértete reescribiendo el universo])

  // guiño a Rust: el primer programa, coloreado a mano
  #place(top + center, dy: 25.3cm, {
    set text(font: "JetBrains Mono", size: 11pt, fill: luma(190))
    let c(color, t) = text(fill: color, t)
    c(cols.at(0), "fn "); c(cols.at(2), "main"); "() { "
    c(cols.at(2), "println!"); "("; c(cols.at(1), "\"¡Hola, universo!\""); "); }"
  })

  // pie
  #place(bottom + left, dx: margen, dy: -1.25cm, text(12pt, fill: luma(170), formula))
  #place(bottom + right, dx: -margen, dy: -1.25cm, mayus[Alex Villanueva])
]

#portada([#centro() #satelites()], $r = a e^(b theta)$)
