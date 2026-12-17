// Dibujos de la portada: galaxia, esporas de la roya (ángulo de oro) y curva de Hilbert en 3D
#import "/src/config/tema.typ": *

#let cols = (rust-orange, oro, azul)

// Dibuja una polilínea; puntos en cm respecto al centro del arte
#let linea(pts, s) = place(curve(stroke: s,
  curve.move((pts.first().at(0) * 1cm, pts.first().at(1) * 1cm)),
  ..pts.slice(1).map(p => curve.line((p.at(0) * 1cm, p.at(1) * 1cm)))))


#let fino = 0.6pt + oro.transparentize(30%)
#let tau = 2 * calc.pi
#let curva(n, f, s: fino) = linea(range(n + 1).map(i => f(i / n)), s)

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

#let satelites() = {
  let rust = rust-orange

  // 1. esporas de la roya (el hongo que dio nombre a Rust): filotaxis con el ángulo de oro
  let (ex, ey, n-esporas) = (3.6, 13.7, 230)
  let oro-ang = tau * (1 - 1 / 1.6180339887)   // 137,5°
  let espora(n) = { let r = 0.092 * calc.sqrt(n); (ex + r * calc.cos(n * oro-ang), ey + r * calc.sin(n * oro-ang)) }
  // las espirales de Fibonacci (21 y 34 brazos) que salen solas
  for (salto, color) in ((21, rust), (34, azul)) {
    for k in range(salto) {
      linea(range(k + salto, n-esporas, step: salto).map(espora), 0.45pt + color.transparentize(25%))
    }
  }
  let tono-esporas = gradient.linear(white, oro, rust)
  for n in range(1, n-esporas) {
    let (px, py) = espora(n)
    nodo(px, py, 0.012 + 0.03 * n / n-esporas, color: tono-esporas.sample(n / n-esporas * 100%))
  }

  // 2. curva de Hilbert en 3D: recorre los 64 casilleros de un cubo de memoria
  // una sola vez, sin cruzarse (puntos calculados con el algoritmo de Skilling)
  let cubo = ((0,0,0), (0,1,0), (1,1,0), (1,0,0), (1,0,1), (1,1,1), (0,1,1), (0,0,1), (0,0,2), (0,0,3), (1,0,3), (1,0,2), (1,1,2), (1,1,3), (0,1,3), (0,1,2), (0,2,2), (0,2,3), (0,3,3), (0,3,2), (1,3,2), (1,3,3), (1,2,3), (1,2,2), (1,2,1), (0,2,1), (0,3,1), (1,3,1), (1,3,0), (0,3,0), (0,2,0), (1,2,0), (2,2,0), (3,2,0), (3,3,0), (2,3,0), (2,3,1), (3,3,1), (3,2,1), (2,2,1), (2,2,2), (2,2,3), (2,3,3), (2,3,2), (3,3,2), (3,3,3), (3,2,3), (3,2,2), (3,1,2), (3,1,3), (2,1,3), (2,1,2), (2,0,2), (2,0,3), (3,0,3), (3,0,2), (3,0,1), (3,1,1), (2,1,1), (2,0,1), (2,0,0), (2,1,0), (3,1,0), (3,0,0))
  let (hx, hy, esc) = (17.3, 13.75, 0.74)
  let (giro, alzado) = (33deg, 22deg)
  // (x, y, z) del cubo → punto en la hoja y profundidad (más grande = más lejos)
  let proy3((x, y, z)) = {
    let (u, v, w) = (x - 1.5, y - 1.5, z - 1.5)
    let xr = u * calc.cos(giro) - v * calc.sin(giro)
    let yr = u * calc.sin(giro) + v * calc.cos(giro)
    ((hx + xr * esc, hy - (w * calc.cos(alzado) + yr * calc.sin(alzado)) * esc), yr * calc.cos(alzado) - w * calc.sin(alzado))
  }
  // resplandor suave debajo del cubo (sin bordes, para que siga flotando en el espacio)
  let ((bx, by), _) = proy3((1.5, 1.5, -0.4))
  let (rw, rh) = (2.1, 0.75)
  place(dx: (bx - rw) * 1cm, dy: (by - rh) * 1cm, ellipse(width: 2 * rw * 1cm, height: 2 * rh * 1cm, stroke: none,
    fill: gradient.radial((oro.transparentize(78%), 0%), (azul.transparentize(88%), 45%), (azul.transparentize(100%), 100%))))
  let tono-hilbert = gradient.linear(rust, oro, azul)
  let tramos = range(cubo.len() - 1).map(d => {
    let (a, pa) = proy3(cubo.at(d))
    let (b, pb) = proy3(cubo.at(d + 1))
    (d, a, b, (pa + pb) / 2)
  })
  // de atrás hacia delante: lo lejano más apagado
  for (d, a, b, prof) in tramos.sorted(key: t => -t.at(3)) {
    let lejos = calc.clamp((prof + 2.2) / 4.4, 0, 1)
    linea((a, b), (thickness: 1.5pt, cap: "round", join: "round", paint: tono-hilbert.sample(d / cubo.len() * 100%).transparentize(lejos * 45%)))
    nodo(..b, 0.028, color: white.transparentize(30% + lejos * 50%))
  }
  nodo(..proy3(cubo.first()).at(0), 0.065, color: white)
  nodo(..proy3(cubo.last()).at(0), 0.065, color: white)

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

