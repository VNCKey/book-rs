// Nebulosa: nubes de gas (cientos de círculos que se desvanecen, apilados),
// zonas oscuras de polvo, un cúmulo de estrellas jóvenes en el hueco y una estrella con rayos
#import "/src/config/tema.typ": *
#import "arte.typ": azar, nodo, linea, tau

#let nebulosa(cx, cy, tam: 6, semilla: 0) = {
  let az(n) = azar(n + semilla)
  let nube(x, y, r, color, opacidad) = place(dx: (x - r) * 1cm, dy: (y - r) * 1cm,
    circle(radius: r * 1cm, stroke: none, fill: gradient.radial(color.transparentize(100% - opacidad), color.transparentize(100%))))
  let rojo = rgb("#C8402E")
  let magenta = rgb("#B0407E")
  let violeta = rgb("#7A5BB5")
  let naranja = rgb("#E8834A")
  let rosa = rgb("#F2B8C6")
  // 1. resplandor de fondo
  nube(cx, cy, tam * 0.95, violeta, 22%)
  nube(cx - tam * 0.15, cy + tam * 0.05, tam * 0.75, rojo, 18%)
  // 2. nubes en racimos alrededor de un hueco central (la cáscara que soplan las estrellas)
  for g in range(26) {
    let a = az(g + 70000) * tau
    let d = tam * (0.32 + 0.45 * az(g + 71000))
    let (gx, gy) = (cx + d * calc.cos(a), cy + d * calc.sin(a) * 0.78)
    let color = (rojo, magenta, violeta, naranja, rojo, magenta).at(calc.rem(g, 6))
    for k in range(22) {
      let r = tam * (0.04 + 0.13 * calc.pow(az(g * 50 + k + 72000), 2))
      let e = tam * 0.22 * (az(g * 50 + k + 73000) + az(g * 50 + k + 74000) - 1)
      let f = tam * 0.22 * (az(g * 50 + k + 75000) + az(g * 50 + k + 76000) - 1)
      nube(gx + e, gy + f, r, color, 14% + 16% * az(g * 50 + k + 77000))
    }
  }
  // 3. filamentos claros (gas iluminado)
  for k in range(60) {
    let a = az(k + 78000) * tau
    let d = tam * (0.25 + 0.3 * az(k + 79000))
    nube(cx + d * calc.cos(a), cy + d * calc.sin(a) * 0.78, tam * (0.03 + 0.05 * az(k + 80000)), rosa, 25%)
  }
  // 4. polvo oscuro que tapa partes
  for k in range(30) {
    let a = az(k + 81000) * tau
    let d = tam * (0.45 + 0.5 * az(k + 82000))
    nube(cx + d * calc.cos(a), cy + d * calc.sin(a) * 0.78, tam * (0.08 + 0.12 * az(k + 83000)), noche, 45%)
  }
  // 5. cúmulo de estrellas jóvenes, más denso en el centro
  for k in range(420) {
    let a = az(k + 84000) * tau
    let d = tam * 0.55 * calc.pow(az(k + 85000), 1.6)
    let brillo = calc.pow(az(k + 86000), 6)
    let color = if az(k + 87000) < 0.5 { white } else { rgb("#BFD8FF") }
    nodo(cx + d * calc.cos(a), cy + d * calc.sin(a) * 0.8, 0.008 + 0.03 * brillo, color: color.transparentize(30% - brillo * 30%))
  }
  // 6. la estrella más brillante, con resplandor y rayos en cruz
  let (sx, sy) = (cx + tam * 0.06, cy - tam * 0.02)
  nube(sx, sy, tam * 0.18, rgb("#9FC4FF"), 55%)
  nube(sx, sy, tam * 0.06, white, 85%)
  for (ang, largo) in ((0deg, 1.0), (90deg, 0.75), (180deg, 1.0), (270deg, 0.75)) {
    let n = 14
    for i in range(n) {
      let (t0, t1) = (i / n, (i + 1) / n)
      let l = tam * 0.38 * largo
      linea(((sx + calc.cos(ang) * t0 * l, sy + calc.sin(ang) * t0 * l), (sx + calc.cos(ang) * t1 * l, sy + calc.sin(ang) * t1 * l)),
        (thickness: (1.1 - 0.9 * t0) * 1pt, cap: "round", paint: white.transparentize(10% + 88% * t0)))
    }
  }
  nodo(sx, sy, 0.05, color: white)
}
