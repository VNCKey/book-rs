// Figuras del capítulo 7: Control de flujo (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

// if / else: una pregunta, dos caminos, y el programa sigue.
// El camino que sigue el código (edad = 20, true) va marcado; el otro, en claro y discontinuo.
#let bifurca(pregunta, si-sale, no-sale, final, pie) = {
  let ficha(cuerpo, trazo, fondo: white) = box(fill: fondo, radius: 4pt, inset: (x: 8pt, y: 5pt), stroke: trazo, cuerpo)
  let claro = luma(165)
  let si(a, b) = draw.line(a, b, stroke: 2pt + kit-dato, mark: (end: ">", fill: kit-dato, size: 0.2))
  let no(a, b) = draw.line(a, b, stroke: (paint: claro, thickness: 0.9pt, dash: "dashed"), mark: (end: ">", fill: claro, stroke: (dash: "solid"), size: 0.16))
  figure(kind: image,
    caption: pie,
    canvas(length: 1cm, {
      draw.content((0, 3.0), ficha([#codigo("if") #codigo(pregunta)], 0.9pt + kit-contexto, fondo: kit-gris))
      si((-0.35, 2.65), (-1.8, 1.3))
      no((0.35, 2.65), (1.8, 1.3))
      draw.content((-1.35, 2.1), anchor: "east", text(weight: "bold", codigo("true", tam: 8.5pt, color: kit-dato)))
      draw.content((1.35, 2.1), anchor: "west", codigo("false", tam: 8.5pt, color: claro.darken(15%)))
      draw.content((-1.95, 0.9), ficha(etiqueta(si-sale, color: rust-dark, peso: "bold", tam: 9.5pt), 1.6pt + kit-dato, fondo: kit-dato.lighten(85%)))
      draw.content((1.95, 0.9), ficha(etiqueta(no-sale, color: claro.darken(15%), tam: 9.5pt), (paint: claro, thickness: 0.9pt, dash: "dashed")))
      si((-1.8, 0.5), (-0.4, -0.5))
      no((1.8, 0.5), (0.4, -0.5))
      draw.content((0, -0.8), etiqueta(final, tam: 9pt))
    }))
}
#let bifurcacion = bifurca("edad >= 18", [«Puedes votar»], [«Todavía no»], [sigue el programa],
  [Como `edad` es 20, la respuesta es `true`: el programa va por el camino marcado.])

// match con rangos: la edad baja probando un brazo tras otro y entra en el primero que encaja.
// Mismo lenguaje que `bifurcacion`: azul grueso = recorrido; gris discontinuo = no elegido.
#let tramos-edad = {
  let claro = luma(165)
  let tenue = claro.darken(15%)
  let brazos = (("0..=12", [«Niño»]), ("13..=17", [«Adolescente»]), ("18..=64", [«Adulto»]), ("_", [«Mayor»]))
  let elegido = 2
  let y(k) = 3.0 - 0.95 * k
  let caja(cuerpo, trazo, fondo: white) = box(fill: fondo, radius: 4pt, inset: (x: 7pt, y: 5pt), stroke: trazo, cuerpo)
  let apagado = (paint: claro, thickness: 0.9pt, dash: "dashed")
  figure(kind: image,
    caption: [El 20 no encaja en los dos primeros brazos. Entra en el tercero y ahí se para.],
    canvas(length: 1cm, {
      // el recorrido: baja por la izquierda hasta el brazo elegido
      draw.line((0, 3.75), (0, y(elegido)), (0.55, y(elegido)), stroke: 2pt + kit-dato, mark: (end: ">", fill: kit-dato, size: 0.2))
      draw.content((-0.35, 4.0), anchor: "west", caja(codigo("edad = 20"), 0.9pt + kit-contexto, fondo: kit-gris))
      for (k, (rango, sale)) in brazos.enumerate() {
        let si = k == elegido
        if k < elegido {
          draw.circle((0, y(k)), radius: 0.2, fill: kit-contexto, stroke: none)
          for d in (1, -1) { draw.line((-0.08, y(k) - 0.08 * d), (0.08, y(k) + 0.08 * d), stroke: 1.2pt + white) }
        }
        draw.content((2.1, y(k)), anchor: "east", text(weight: if si { "bold" } else { "regular" },
          codigo(rango, color: if si { kit-dato.darken(15%) } else { tenue })))
        draw.line((2.2, y(k)), (2.8, y(k)),
          stroke: if si { 2pt + kit-dato } else { apagado },
          mark: if si { (end: ">", fill: kit-dato, size: 0.2) } else { (end: ">", fill: claro, size: 0.16) })
        draw.content((2.9, y(k)), anchor: "west", caja(
          etiqueta(sale, color: if si { rust-dark } else { tenue }, peso: if si { "bold" } else { "regular" }, tam: 9.5pt),
          if si { 1.6pt + kit-dato } else { apagado }, fondo: if si { kit-dato.lighten(85%) } else { white }))
      }
    }))
}

// Los tres bucles, con el mismo dibujo: el aro azul es la vuelta; la flecha gris, la salida.
// Lo único que cambia es dónde está la salida: en tu código (loop) o arriba (while, for).
#let tres-bucles = {
  let r = 1.15
  let caja(cuerpo, trazo, fondo) = box(fill: fondo, radius: 4pt, inset: (x: 8pt, y: 5.5pt), stroke: trazo, cuerpo)
  let arco(x, desde, hasta) = draw.arc((x + r * calc.cos(desde), r * calc.sin(desde)), start: desde, stop: hasta, radius: r,
    stroke: 2pt + kit-dato, mark: (end: ">", fill: kit-dato, size: 0.2))
  let salida(x, y, motivo) = {
    draw.line((x, y), (x + 1.5, y), stroke: 1.2pt + kit-contexto, mark: (end: ">", fill: kit-contexto, size: 0.18))
    draw.content((x + 0.68, y + 0.12), anchor: "south", motivo)
    draw.content((x + 1.6, y), anchor: "west", etiqueta([sale], color: rust-dark, peso: "bold"))
  }
  let bucle(x, nombre, arriba, dentro) = {
    draw.content((x, 1.95), text(weight: "bold", codigo(nombre, tam: 13pt)))
    arco(x, 42deg, -42deg)
    arco(x, -138deg, if arriba == none { -402deg } else { -222deg })
    draw.content((x, -r), caja(etiqueta([tu código], color: rust-dark, tam: 9.5pt), 0.9pt + kit-contexto, kit-gris))
    if arriba != none { draw.content((x, r), arriba) }
    draw.content((x, 0), align(center, dentro))
  }
  let dice(t) = etiqueta(t, color: rust-dark, tam: 9pt)
  figure(kind: image,
    caption: [Los tres dan vueltas a tu código. Lo que cambia es *cuándo salen*.],
    canvas(length: 1cm, {
      bucle(0, "loop", none, dice[vueltas \ sin fin])
      salida(1.0, -r, codigo("break", tam: 8.5pt))
      bucle(5.5, "while", caja(codigo("cuenta > 0"), 1pt + kit-dato, kit-dato.lighten(85%)), dice[mientras \ sea #codigo("true", tam: 8.5pt)])
      salida(6.9, r, codigo("false", tam: 8.5pt))
      bucle(11, "for", stack(dir: ltr, spacing: 2pt, ..("7", "9", "10", "8").map(v =>
        box(width: 0.55cm, height: 0.6cm, radius: 2pt, fill: kit-dato.lighten(85%), stroke: 1pt + kit-dato,
          align(center + horizon, codigo(v, tam: 9pt))))), dice[un valor \ por vuelta])
      salida(12.35, r, dice[no quedan])
    }))
}

// Casilla de una vuelta: "si" = se hizo, "salta" = saltada (gris y tachada),
// "para" = aquí se detiene (borde grueso), "no" = nunca se llega (discontinua).
#let _vuelta(v, estado) = {
  let trazo = if estado == "si" { 1pt + kit-dato }
    else if estado == "para" { 1.6pt + oro-oscuro }
    else { (paint: luma(165), thickness: 0.8pt, dash: if estado == "no" { "dashed" } else { none }) }
  let fondo = if estado == "si" { kit-dato.lighten(85%) }
    else if estado == "para" { oro.lighten(70%) }
    else if estado == "salta" { kit-gris } else { white }
  let tinta = if estado in ("si", "para") { rust-dark } else { luma(140) }
  let t = text(10pt, font: kit-mono, weight: if estado == "para" { "bold" } else { "regular" }, fill: tinta, str(v))
  box(width: 0.7cm, height: 0.6cm, radius: 3pt, fill: fondo, stroke: trazo,
    align(center + horizon, if estado == "salta" { strike(t) } else { t }))
}
#let _fila-vueltas(nombre, estados, nota, desde: 1) = (
  text(weight: "bold", codigo(nombre, tam: 10.5pt)),
  stack(dir: ltr, spacing: 3pt, ..estados.enumerate().map(((i, e)) => _vuelta(i + desde, e))),
  etiqueta(nota, color: rust-dark, tam: 9.5pt),
)
#let _franja(..filas) = grid(columns: 3, column-gutter: 12pt, row-gutter: 7pt,
  align: (right + horizon, left + horizon, left + horizon), ..filas.pos().flatten())

// Rangos: 0..5 no incluye el 5; 1..=5 sí.
#let rangos = figure(kind: image,
  caption: [Con `..` el último número se queda fuera; con `..=` entra.],
  _franja(
    _fila-vueltas("0..5", ("si",) * 5 + ("no",), [el 5 no entra], desde: 0),
    _fila-vueltas("1..=5", ("si",) * 5, [el 5 sí entra]),
  ))

// break y continue sobre las vueltas 1 a 6.
#let saltar-y-parar = figure(kind: image,
  caption: [`continue` se salta *una* vuelta y sigue con la siguiente; `break` sale del bucle y ya no hay más vueltas.],
  _franja(
    _fila-vueltas("continue", ("si", "salta") * 3, [imprime 1 3 5]),
    _fila-vueltas("break", ("si",) * 3 + ("para",) + ("no",) * 2, [imprime 1 2 3]),
  ))

// Sumar y buscar el máximo: se lee de izquierda a derecha, una columna por vuelta.
// Cada flecha lleva la cuenta que convierte un valor en el siguiente.
#let acumular = {
  let notas = (7, 9, 10, 8)
  let sumas = (0, 7, 16, 26, 34)
  let maximas = (7, 7, 9, 10, 10)
  let paso = 3.4
  let (y-nota, y-suma, y-max) = (3.0, 1.5, 0)
  let celda(v, estado) = {
    let nueva = estado == "cambia"
    box(width: 1.1cm, height: 0.75cm, radius: 3pt,
      fill: if nueva { oro.lighten(70%) } else if estado == "nota" { kit-gris } else { kit-dato.lighten(85%) },
      stroke: if nueva { 1.6pt + oro-oscuro } else if estado == "nota" { 1pt + kit-contexto } else { 1pt + kit-dato },
      align(center + horizon, text(11pt, font: kit-mono, weight: "bold", str(v))))
  }
  let flecha-r(k, y, sigue, t) = {
    draw.line((k * paso + 0.65, y), ((k + 1) * paso - 0.65, y),
      stroke: if sigue { 1.6pt + kit-dato } else { (paint: luma(150), thickness: 0.9pt, dash: "dashed") },
      mark: (end: ">", fill: if sigue { kit-dato } else { luma(150) }, size: 0.17))
    draw.content(((k + 1) * paso - 1.55, y + 0.12), anchor: "south", t)
  }
  figure(kind: image,
    caption: [En cada vuelta, `suma` crece con la nota, y `maxima` solo cambia (dorado) si la nota es mayor.],
    canvas(length: 1cm, {
      for (y, t) in ((y-nota, "nota"), (y-suma, "suma"), (y-max, "maxima")) {
        draw.content((-0.85, y), anchor: "east", text(weight: "bold", codigo(t, tam: 10pt)))
      }
      draw.content((0, y-nota), align(center, etiqueta([al \ empezar], color: rust-dark)))
      for k in range(5) {
        let x = k * paso
        if k > 0 {
          // el cuadro de puntos encierra todo lo que pasa en esa vuelta: la nota y sus dos cuentas
          draw.rect((x - 2.45, -0.65), (x + 0.75, y-nota + 0.65), radius: 0.12, stroke: (paint: luma(130), thickness: 0.9pt, dash: "dotted"))
          draw.content((x - 1.55, y-nota), etiqueta([vuelta #k], color: rust-dark, peso: "bold"))
          draw.content((x, y-nota), celda(notas.at(k - 1), "nota"))
        }
        draw.content((x, y-suma), celda(sumas.at(k), "dato"))
        draw.content((x, y-max), celda(maximas.at(k), if k > 0 and maximas.at(k) != maximas.at(k - 1) { "cambia" } else { "dato" }))
        if k < 4 {
          let nota = notas.at(k)
          let mayor = nota > maximas.at(k)
          flecha-r(k, y-suma, true, codigo("+ " + str(nota), tam: 9pt))
          flecha-r(k, y-max, mayor, [#codigo("¿" + str(nota) + ">" + str(maximas.at(k)) + "?", tam: 8.5pt)#etiqueta(if mayor [ *sí*] else [ no], color: rust-dark)])
        }
      }
    }))
}

// break y break 'fuera sobre la tabla de 3 x 3, que se recorre fila a fila.
#let dos-break = {
  let tabla(nombre, nota, estados) = stack(spacing: 7pt,
    align(center, text(weight: "bold", codigo(nombre, tam: 10.5pt))),
    align(center, grid(columns: 4, column-gutter: 3pt, row-gutter: 3pt, align: horizon,
      ..range(3).map(f => (
        box(width: 1.1cm, etiqueta([fila #(f + 1)], color: rust-dark)),
        ..range(3).map(c => _vuelta((f + 1) * (c + 1), estados.at(f).at(c))))).flatten())),
    align(center, etiqueta(nota, color: rust-dark, tam: 9.5pt)))
  let s = "si"
  let n = "no"
  figure(kind: image,
    caption: [Los dos paran en el 4. `break` solo deja esa fila; `break 'fuera` deja la tabla entera.],
    grid(columns: 2, column-gutter: 2cm,
      tabla("break", [sigue con la fila 3], ((s, s, s), (s, "para", n), (s, s, s))),
      tabla("break 'fuera", [se acabó todo], ((s, s, s), (s, "para", n), (n, n, n)))))
}
