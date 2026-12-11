// Figuras del capítulo 11: Structs (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

// Un valor: "dato" (azul claro), "nuevo" (dorado: acaba de cambiar) o "fin" (gris discontinuo: ya no está)
#let _valor(t, estado: "dato", ancho: 3.6cm) = box(width: ancho, height: 0.6cm, radius: 3pt,
  fill: if estado == "nuevo" { oro.lighten(70%) } else if estado == "fin" { white } else { kit-dato.lighten(85%) },
  stroke: if estado == "nuevo" { 1.6pt + oro-oscuro } else if estado == "fin" { (paint: luma(165), thickness: 0.9pt, dash: "dashed") } else { 1pt + kit-dato },
  align(center + horizon, if estado == "fin" { etiqueta(t, color: luma(120)) } else { codigo(t, tam: 9pt) }))

// La ficha de un struct: su nombre arriba y una fila por campo, (campo, valor, estado)
#let _ficha(nombre, filas, ancho: 3.6cm, fin: false) = box(radius: 5pt, inset: 8pt, fill: if fin { white } else { luma(250) },
  stroke: if fin { (paint: luma(165), thickness: 0.9pt, dash: "dashed") } else { 0.9pt + kit-contexto },
  stack(spacing: 7pt,
    align(center, text(weight: "bold", codigo(nombre, tam: 10pt, color: if fin { luma(140) } else { rust-dark }))),
    grid(columns: 2, column-gutter: 7pt, row-gutter: 4pt, align: (right + horizon, left + horizon),
      ..filas.map(((c, v, e)) => (codigo(c, tam: 9pt, color: if fin { luma(140) } else { rust-dark }), _valor(v, estado: e, ancho: ancho))).flatten())))

// El struct recién definido: una ficha de papel con las líneas sin rellenar
#let ficha-en-blanco = align(center, box(width: 5.2cm, radius: 5pt, clip: true, fill: white, stroke: 0.9pt + kit-contexto, {
  set block(spacing: 0pt)
  block(width: 100%, inset: 7pt, fill: kit-dato.lighten(85%), stroke: (bottom: 0.9pt + kit-contexto),
    align(center, text(weight: "bold", codigo("Libro", tam: 10pt))))
  block(width: 100%, inset: (x: 10pt, top: 14pt, bottom: 12pt),
    grid(columns: (auto, 1fr), column-gutter: 6pt, row-gutter: 13pt, align: left + bottom,
      ..("titulo:", "autor:", "año:").map(c => (codigo(c, tam: 9.5pt), line(length: 100%, stroke: 0.8pt + kit-contexto))).flatten()))
}))

// De tres variables sueltas a una sola ficha
#let juntar = {
  let datos = (("titulo", "\"Domina Rust\"", "dato"), ("autor", "\"Alex Villanueva\"", "dato"), ("año", "2025", "dato"))
  figure(kind: image,
    caption: [Tres datos sueltos pasan a ser uno solo: un `Libro`.],
    grid(columns: 3, column-gutter: 16pt, align: horizon,
      grid(columns: 2, column-gutter: 7pt, row-gutter: 12pt, align: (right + horizon, left + horizon),
        ..datos.map(((c, v, e)) => (codigo(c, tam: 9pt), _valor(v, estado: e))).flatten()),
      flecha(largo: 1.4cm, color: kit-dato),
      _ficha("Libro", datos)))
}

// struct e impl: dos piezas de rompecabezas que encajan
#let piezas-impl = {
  import draw: *
  let (w, h, r) = (5.8, 2.1, 0.34)
  // lados: abajo, derecha, arriba, izquierda; 1 = saliente, -1 = hueco
  let pieza(x, lados, fondo, borde) = merge-path(fill: fondo, stroke: 1.5pt + borde, close: true, {
    let esquinas = ((x, 0), (x + w, 0), (x + w, h), (x, h), (x, 0))
    for (k, lado) in lados.enumerate() {
      let (a, b) = (esquinas.at(k), esquinas.at(k + 1))
      let fuera = -90deg + k * 90deg
      let (ux, uy) = (calc.cos(fuera + 90deg), calc.sin(fuera + 90deg))
      let (mx, my) = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
      let p = (mx - 0.8 * r * ux, my - 0.8 * r * uy)
      line(a, p)
      if lado == 1 { arc(p, start: fuera - 126.87deg, delta: 253.74deg, radius: r) } else { arc(p, start: fuera - 53.13deg, delta: -253.74deg, radius: r) }
      line((mx + 0.8 * r * ux, my + 0.8 * r * uy), b)
    }
  })
  figure(kind: image,
    caption: [Los campos van dentro del `struct`; los métodos, dentro del `impl`.],
    std.scale(75%, reflow: true, canvas({
      // el saliente del struct tapa el hueco del impl: se dibuja después
      pieza(w, (1, 1, 1, -1), oro.lighten(75%), oro-oscuro)
      pieza(0, (1, 1, 1, -1), kit-dato.lighten(85%), kit-dato)
      // dentro del struct van los campos; dentro del impl, los métodos
      for (k, (clave, dentro, borde)) in (("struct", "campo", kit-dato), ("impl", "método", oro-oscuro)).enumerate() {
        let x = k * w + w / 2 + (0.05, 0.15).at(k)
        content((x, 1.5), text(weight: "bold", codigo(clave, tam: 16pt)))
        for lado in (-1, 1) {
          content((x + lado * 1.05, 0.68), box(width: 1.95cm, height: 0.62cm, radius: 3pt, fill: white, stroke: 1pt + borde,
            align(center + horizon, text(12pt, fill: rust-dark, dentro))))
        }
      }
    })))
}

// Un libro de 1.3 × 1.7 centrado en (x, y): "dato" (azul), "nuevo" (año en dorado) o "fin" (solo el hueco)
#let _libro(x, y, anio: "2025", estado: "dato") = {
  import draw: *
  group({
    translate((x, y))
    if estado == "fin" {
      rect((-0.65, -0.85), (0.65, 0.85), radius: 0.08, stroke: (paint: luma(150), thickness: 1pt, dash: "dashed"))
    } else {
      rect((-0.65, -0.85), (0.65, 0.85), radius: 0.08, fill: kit-dato.lighten(80%), stroke: 1.1pt + kit-dato)
      rect((-0.65, -0.85), (-0.43, 0.85), radius: (west: 0.08), fill: kit-dato, stroke: 1.1pt + kit-dato) // lomo
      line((-0.2, 0.5), (0.45, 0.5), stroke: 1.6pt + kit-dato) // título
      line((-0.2, 0.28), (0.25, 0.28), stroke: 1pt + kit-dato)
      let nuevo = estado == "nuevo"
      rect((-0.31, -0.55), (0.53, -0.1), radius: 0.06, fill: if nuevo { oro.lighten(70%) } else { white },
        stroke: if nuevo { 1.6pt + oro-oscuro } else { 0.6pt + kit-dato })
      content((0.11, -0.325), codigo(anio, tam: 9pt))
    }
  })
}
// Llamar al método con dos libros: self señala al de antes del punto, y de él sale la respuesta
#let metodo = figure(kind: image,
  caption: [El mismo método con dos libros: `self` es el que va antes del punto.],
  scale(90%, reflow: true, canvas({
  import draw: *
  let azul = kit-dato.darken(25%)
  let gris = luma(190)
  let si-va = (stroke: 1.8pt + kit-dato, mark: (end: "stealth", fill: kit-dato))
  let no-va = (stroke: (paint: luma(165), thickness: 1pt, dash: "dashed"), mark: (end: "stealth", fill: luma(165), stroke: (dash: none)))
  for k in (0, 1) {
    let x = k * 8.5
    let cx = x + 2.2
    let nombres = ("libro1", "libro2")
    rect((x - 0.3, -4.5), (x + 7.8, 2.4), radius: 0.12, stroke: (paint: luma(130), thickness: 0.9pt, dash: "dotted"))
    content((x + 3.75, 1.7), anchor: "base", { text(weight: "bold", codigo(nombres.at(k), tam: 13pt, color: azul)); codigo(".es_reciente()", tam: 13pt) })
    // el método
    rect((x, -4.2), (x + 4.4, 1.3), radius: 0.12, fill: luma(246), stroke: 1pt + kit-contexto)
    content((cx, 0.95), codigo("es_reciente", tam: 11pt))
    rect((cx - 1, -0.2), (cx + 1, 0.55), radius: 0.08, fill: white, stroke: 1.3pt + kit-dato)
    content((cx - 0.2, 0.17), text(weight: "bold", codigo("self", tam: 13pt, color: azul)))
    circle((cx + 0.7, 0.17), radius: 0.1, fill: kit-dato, stroke: none)
    line((cx, -0.2), (cx, -0.72), ..si-va)
    // la pregunta
    line((cx, -0.78), (cx + 1.85, -1.75), (cx, -2.72), (cx - 1.85, -1.75), close: true, fill: white, stroke: 1.2pt + rust-dark)
    content((cx, -1.75), align(center, { set par(leading: 0.4em); text(10.5pt, fill: rust-dark)[¿año 2020 \ o más?] }))
    // las dos salidas
    for (n, (lado, t)) in ((-1, "true"), (1, "false")).enumerate() {
      let si = n == k
      let px = cx + lado * 1.25
      line((cx + lado * 0.85, -2.27), (px, -3.2), ..(if si { si-va } else { no-va }))
      content((px, -3.6), box(fill: if si { kit-dato.lighten(80%) } else { white }, radius: 3pt, inset: (x: 6pt, y: 4pt),
        stroke: if si { 1.6pt + kit-dato } else { (paint: luma(165), thickness: 1pt, dash: "dashed") },
        text(weight: if si { "bold" } else { "regular" }, codigo(t, tam: 11pt, color: if si { rust-dark } else { luma(140) }))))
      content((px + lado * 0.2, -2.72), text(10.5pt, fill: if si { rust-dark } else { luma(140) }, ([sí], [no]).at(n)))
    }
    // los libros
    for (n, y) in (0.2, -2.6).enumerate() {
      let si = n == k
      let (t, b) = if si { (kit-dato, 1.2pt + kit-dato) } else { (gris, 1pt + gris) }
      let l = x + 5.6
      rect((l, y - 0.8), (l + 1.3, y + 0.8), radius: 0.08, fill: t.lighten(80%), stroke: b)
      rect((l, y - 0.8), (l + 0.22, y + 0.8), radius: (west: 0.08), fill: t, stroke: b)
      line((l + 0.42, y + 0.45), (l + 1.1, y + 0.45), stroke: 1.5pt + t)
      line((l + 0.42, y + 0.22), (l + 0.85, y + 0.22), stroke: 1pt + t)
      rect((l + 0.32, y - 0.55), (l + 1.2, y - 0.1), radius: 0.06, fill: white, stroke: 0.7pt + t)
      content((l + 0.76, y - 0.325), codigo(("2025", "1605").at(n), tam: 9pt, color: if si { rust-dark } else { luma(140) }))
      content((l + 0.65, y - 1.1), text(weight: if si { "bold" } else { "regular" }, codigo(nombres.at(n), tam: 11pt, color: if si { azul } else { luma(140) })))
      if si { line((cx + 0.7, 0.17), (l - 0.05, y), ..si-va) }
    }
  }
})))

#let _ojo(x, y) = {
  import draw: *
  let trazo = 1.2pt + rust-dark
  merge-path(fill: white, stroke: trazo, close: true, {
    bezier((x - 0.42, y), (x + 0.42, y), (x - 0.15, y + 0.4), (x + 0.15, y + 0.4))
    bezier((x + 0.42, y), (x - 0.42, y), (x + 0.15, y - 0.4), (x - 0.15, y - 0.4))
  })
  circle((x, y), radius: 0.17, fill: kit-dato, stroke: none)
  circle((x, y), radius: 0.08, fill: rust-dark, stroke: none)
}
// self apunta a la instancia, y por ella se llega a sus campos
#let mirar-self = figure(kind: image,
  caption: [`&self` toma prestado `libro`, y así el método llega a todos sus campos.],
  canvas({
  import draw: *
  let azul = kit-dato.darken(25%)
  let flecha-azul = (stroke: 1.5pt + kit-dato, mark: (end: "stealth", fill: kit-dato, scale: 0.8))
  let caja(x, t, ancho, color) = {
    rect((x, -0.42), (x + ancho, 0.42), radius: 0.1, fill: kit-dato.lighten(85%), stroke: 1.3pt + kit-dato)
    content((x + ancho / 2, 0), text(weight: "bold", codigo(t, tam: 14pt, color: color)))
  }
  caja(0, "self", 2, azul)
  // el préstamo, discontinuo como en todo el libro
  line((2, 0), (4.3, 0), stroke: (paint: kit-dato, thickness: 1.8pt, dash: "dashed"), mark: (end: "stealth", fill: kit-dato, scale: 0.8, stroke: (dash: "solid")))
  content((3.1, 0.25), anchor: "base", text(weight: "bold", codigo("&", tam: 16pt, color: azul)))
  content((3.1, -0.5), anchor: "base", text(11pt, fill: rust-dark, style: "italic")[prestado])
  caja(4.35, "libro", 2.2, rust-dark)
  for (k, (campo, valor)) in (("titulo", "\"Domina Rust\""), ("autor", "\"Alex Villanueva\""), ("año", "2025")).enumerate() {
    let y = 1 - k
    line((6.55, 0), (7.2, 0), (7.2, y), (7.9, y), ..flecha-azul)
    content((8.05, y), anchor: "west", codigo(campo, tam: 11pt))
    content((9.8, y), anchor: "west", _valor(valor))
  }
}))

// Lápiz con la punta en (x, y)
#let _lapiz(x, y) = {
  import draw: *
  group({
    translate((x, y))
    rotate(-40deg)
    let trazo = 0.9pt + rust-dark
    line((0, 0), (-0.13, 0.3), (0.13, 0.3), close: true, fill: white, stroke: trazo)
    line((0, 0), (-0.05, 0.12), (0.05, 0.12), close: true, fill: rust-dark, stroke: trazo)
    rect((-0.13, 0.3), (0.13, 0.95), fill: oro.lighten(40%), stroke: trazo)
    rect((-0.13, 0.95), (0.13, 1.13), fill: luma(200), stroke: trazo)
  })
}

// &self, &mut self y self: qué hace el método con el libro y cómo queda después
#let tres-self = {
  import draw: *
  figure(kind: image,
    caption: [Qué le pasa al libro según cómo reciba `self` el método.],
    canvas({
      let ancho = 5.4
      let paso = ancho + 0.2
      let casos = (("&self", "lo mira", "sigue igual"), ("&mut self", "lo cambia", "ha cambiado"), ("self", "se lo queda", none))
      for (k, (firma, hace, queda)) in casos.enumerate() {
        let x = k * paso
        rect((x - ancho / 2, -1.65), (x + ancho / 2, 2.4), radius: 0.12, stroke: (paint: luma(130), thickness: 0.9pt, dash: "dotted"))
        content((x, 1.95), anchor: "base", text(weight: "bold", codigo(firma, tam: 11pt)))
        content((x, 1.45), anchor: "base", text(10.5pt, fill: rust-dark, hace))
        line(..(if k == 2 { ((x - 0.5, 0), (x + 0.4, 0)) } else { ((x + 0.2, 0), (x + 0.85, 0)) }), stroke: 1.4pt + kit-dato, mark: (end: "stealth", fill: kit-dato, scale: 0.7))
        content((x + 1.6, -1.35), anchor: "base", text(10.5pt, fill: rust-dark, style: "italic", queda))
      }
      // lo mira: un ojo
      _ojo(-2.15, 0)
      line((-1.68, 0), (-1.22, 0), stroke: (paint: rust-dark, thickness: 1pt, dash: "dashed"), mark: (end: "stealth", fill: rust-dark, scale: 0.6))
      _libro(-0.55, 0)
      _libro(1.6, 0)
      // lo cambia: un lápiz junto al año
      _libro(paso - 1.2, 0)
      _lapiz(paso - 0.67, -0.4)
      _libro(paso + 1.6, 0, anio: "2026", estado: "nuevo")
      // se lo queda: el libro se va de tu lado y acaba dentro del método
      let x = 2 * paso
      _libro(x - 1.25, 0, estado: "fin")
      content((x - 1.25, 1), anchor: "base", codigo("libro", tam: 10.5pt))
      content((x - 1.25, -1.35), anchor: "base", text(10.5pt, fill: rust-dark, style: "italic")[ya no se puede usar])
      rect((x + 0.5, -1.45), (x + 2.55, 1.15), radius: 0.1, fill: luma(240), stroke: 1.2pt + kit-contexto)
      _libro(x + 1.52, 0.15)
      content((x + 1.52, -1.25), anchor: "base", text(10.5pt, fill: rust-dark)[el método])
    }))
}

// ..libro: el título es nuevo, el autor se mueve y el año se copia
#let mover-campos = {
  let pasa(t) = stack(spacing: 2pt, align(center, etiqueta(t, color: rust-dark)), flecha(largo: 2cm, color: kit-dato))
  let nombre(t) = text(weight: "bold", codigo(t, tam: 10.5pt))
  figure(kind: image,
    caption: [El autor es un `String` y se mueve; el año es un número y se copia.],
    grid(columns: 4, column-gutter: 10pt, row-gutter: 7pt, align: (right + horizon, center + horizon, center + horizon, center + horizon),
      [], nombre("libro"), [], nombre("segundo"),
      codigo("titulo"), _valor("\"Domina Rust\""), [], _valor("\"Domina Rust II\"", estado: "nuevo"),
      codigo("autor"), _valor([se movió], estado: "fin"), pasa([se mueve]), _valor("\"Alex Villanueva\""),
      codigo("año"), _valor("2025"), pasa([se copia]), _valor("2025"),
    ))
}
