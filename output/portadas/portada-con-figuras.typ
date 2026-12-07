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

  // iconos de Rust (fila inferior)
  let yi = 25.95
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
  // metal: celda cristalina del silicio (red tipo diamante), el material del procesador
  let caras = ((0, .5, .5), (1, .5, .5), (.5, 0, .5), (.5, 1, .5), (.5, .5, 0), (.5, .5, 1))
  let esquinas = range(8).map(i => (calc.rem(i, 2), calc.rem(calc.quo(i, 2), 2), calc.quo(i, 4)))
  let dentro = ((.25, .25, .25), (.75, .75, .25), (.75, .25, .75), (.25, .75, .75))
  // proyección con perspectiva; z < 0 es lo más cercano al lector
  let ver(a) = {
    let (px, py, pz) = a.map(c => c - 0.5)
    let (u, w) = (px * calc.cos(0.55) - pz * calc.sin(0.55), px * calc.sin(0.55) + pz * calc.cos(0.55))
    let v = py * calc.cos(0.42) - w * calc.sin(0.42)
    let z = py * calc.sin(0.42) + w * calc.cos(0.42)
    let f = 2.6 / (2.6 + z)
    ((13.7 + u * f * 1.12, yi + v * f * 1.12), z)
  }
  // 0 = fondo, 1 = frente
  let cerca(z) = calc.clamp(0.5 - z / 1.5, 0.0, 1.0)
  let dist(a, b) = a.zip(b).map(((m, n)) => (m - n) * (m - n)).sum()
  // se junta todo y se pinta de atrás hacia delante
  let piezas = ()
  let barra(a, b, color, grosor) = {
    let ((p, z1), (q, z2)) = (ver(a), ver(b))
    let z = (z1 + z2) / 2
    let h = cerca(z)
    (z, linea((p, q), (paint: color.transparentize(65% - h * 65%), thickness: grosor * (0.45 + h), cap: "round")))
  }
  for i in range(8) { for j in range(i + 1, 8) {
    if dist(esquinas.at(i), esquinas.at(j)) == 1 {
      piezas.push(barra(esquinas.at(i), esquinas.at(j), luma(130), 0.4pt))
    }
  } }
  for (k, c) in dentro.enumerate() {
    for v in esquinas + caras {
      if calc.abs(dist(c, v) - 0.1875) < 0.001 { piezas.push(barra(c, v, cols.at(calc.rem(k, 3)), 1.3pt)) }
    }
  }
  // átomos como esferas iluminadas desde arriba a la izquierda
  let esfera(a, color, radio) = {
    let ((px, py), z) = ver(a)
    let h = cerca(z)
    let r = radio * (0.6 + 0.75 * h)
    let base = color.mix((rgb("#030305"), (1 - h) * 55%), (color, 45% + h * 55%))
    (z - 0.01, place(dx: (px - r) * 1cm, dy: (py - r) * 1cm, circle(radius: r * 1cm, stroke: none,
      fill: gradient.radial((white, 0%), (base, 35%), (base.darken(65%), 100%),
        center: (35%, 32%), radius: 65%, focal-center: (35%, 32%)))))
  }
  for a in esquinas + caras { piezas.push(esfera(a, oro, 0.07)) }
  for a in dentro { piezas.push(esfera(a, rgb("#B9C8E8"), 0.092)) }
  for (_, dibujo) in piezas.sorted(key: p => -p.at(0)) { dibujo }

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
  #place(top + center, dy: 23.9cm, {
    set text(font: "JetBrains Mono", size: 11pt, fill: luma(190))
    let c(color, t) = text(fill: color, t)
    c(cols.at(0), "fn "); c(cols.at(2), "main"); "() { "
    c(cols.at(2), "println!"); "("; c(cols.at(1), "\"¡Hola, universo!\""); "); }"
  })

  // pie
  #place(bottom + right, dx: -margen, dy: -1.25cm, mayus[Alex Villanueva])
]

#portada([#centro() #satelites()], $r = a e^(b theta)$)
