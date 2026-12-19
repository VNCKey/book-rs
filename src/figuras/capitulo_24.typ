// Figuras del capítulo 24: Un programa completo (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

#let _caja(a, b, borde, titulo, nota: none, fondo: white, trazo: 1.1pt) = {
  import draw: *
  rect(a, b, radius: 0.12, fill: fondo, stroke: trazo + borde)
  let (cx, cy) = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
  content((cx, cy + if nota == none { 0 } else { 0.2 }), codigo(titulo, tam: 10pt))
  if nota != none { content((cx, cy - 0.25), etiqueta(nota)) }
}
#let _flecha(..puntos, color: luma(120), dos: false, guion: none) = draw.line(..puntos,
  stroke: (paint: color, thickness: 1.1pt, dash: guion),
  mark: (end: ">", start: if dos { ">" } else { none }, fill: color, scale: 0.8))

// Todo lo que entra y sale de un programa de terminal
#let entra-y-sale = figure(kind: image,
  caption: [Por dónde habla un programa con el mundo de fuera. Los argumentos entran; el resultado, los errores y un número final salen. El archivo va y viene.],
  canvas(length: 1cm, {
    import draw: *
    _caja((-0.8, 1.0), (3.9, 2.2), luma(190), "agregar 12.50 comida", nota: [argumentos], fondo: kit-gris)
    _flecha((4.0, 1.6), (5.3, 1.6))
    _caja((5.4, 0.9), (8.2, 2.3), kit-importante, "gastos", nota: [tu programa], trazo: 1.6pt)
    _caja((5.4, -1.4), (8.2, -0.3), kit-dato, "gastos.txt", nota: [en el disco])
    _flecha((6.8, 0.8), (6.8, -0.2), color: kit-dato, dos: true)
    let y0 = 1.6
    for (dy, color, t, n, guion) in (
      (1.25, kit-bien, "stdout", [resultados], none),
      (0, kit-error, "stderr", [errores], "dashed"),
      (-1.25, kit-contexto, "0 o 1", [código de salida], "dotted"),
    ) {
      _flecha((8.3, y0), (9.0, y0), (9.0, y0 + dy), (9.9, y0 + dy), color: color, guion: guion)
      _caja((10, y0 + dy - 0.5), (13, y0 + dy + 0.5), color, t, nota: n)
    }
  }))

// gastos total > informe.txt: stdout va al archivo, stderr sigue en la pantalla
#let dos-canales = figure(kind: image,
  caption: [Con `>`, solo stdout va al archivo. Lo que sale por stderr sigue llegando a la pantalla.],
  canvas(length: 1cm, {
    import draw: *
    _caja((0, 0.4), (2.8, 1.8), kit-importante, "gastos", nota: [tu programa], trazo: 1.6pt)
    for (y, color, canal, macro, destino, nota, guion) in (
      (1.85, kit-bien, "stdout", "println!", "informe.txt", [el archivo], none),
      (0.35, kit-error, "stderr", "eprintln!", "Error: …", [la pantalla], "dashed"),
    ) {
      _flecha((2.9, 1.1), (3.6, 1.1), (3.6, y), (8.2, y), color: color, guion: guion)
      content((5.8, y + 0.27), codigo(canal, tam: 9.5pt, color: color))
      content((5.8, y - 0.27), etiqueta(codigo(macro, tam: 8pt, color: kit-contexto)))
      _caja((8.3, y - 0.55), (11.5, y + 0.55), color, destino, nota: nota)
    }
  }))
