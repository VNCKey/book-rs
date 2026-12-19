// Figuras del capítulo 3: Tu primer programa
#import "@preview/fletcher:0.5.8": diagram, node, edge
#import "/src/config/tema.typ": *

#let compilador = {
  let pieza(pos, titulo, idea, fondo: rgb("#F4F2EF"), tinta: rust-dark) = node(
    pos, width: 4.2cm, height: 1.9cm, fill: fondo, inset: 6pt, {
      set par(justify: false, leading: 0.4em, spacing: 0.6em)
      set text(fill: tinta, hyphenate: false)
      par(text(13pt, weight: "bold", titulo))
      text(9.5pt, idea)
    })
  figure(
    caption: [El compilador traduce tu código a algo que la máquina entiende, y antes lo revisa.],
    diagram(
      spacing: (22pt, 16pt),
      node-corner-radius: 7pt,
      edge-stroke: 1.2pt + rust-mid,
      pieza((0, 0), [main.rs], [tu código: texto que entiendes tú]),
      pieza((1, 0), [rustc], [el compilador: revisa y traduce], fondo: rust-orange, tinta: white),
      pieza((2, 0), [main], [el ejecutable: lo entiende la máquina], fondo: noche.lighten(7%), tinta: white),
      edge((0, 0), (1, 0), "-|>"),
      edge((1, 0), (2, 0), "-|>"),
      node((1, 1), inset: 4pt, text(9.5pt, fill: rust-orange, weight: "bold", [Si hay un error, te lo dice])),
      edge((1, 0), (1, 1), "--", stroke: 1pt + rust-orange),
    ),
  )
}

// Qué pasa al ejecutar ./main: la cocina del capítulo 1 (dibujo libre con cetz)
#import "@preview/cetz:0.3.4": canvas, draw
#let al-ejecutar = {
  let mono = ("JetBrains Mono", "IBM Plex Mono")
  // rótulo debajo de cada pieza: nombre y su papel en la cocina
  let rotulo(x, nombre, papel) = draw.content((x, -0.45), anchor: "north", box(width: 3cm, align(center, {
    set par(leading: 0.35em, spacing: 0.3em)
    text(10pt, weight: "bold", fill: rust-dark, nombre)
    linebreak()
    text(8.5pt, style: "italic", fill: rust-mid, papel)
  })))
  // flecha numerada entre dos piezas
  let paso(x1, x2, n, texto) = {
    draw.line((x1, 1.1), (x2, 1.1), stroke: 1.2pt + rust-mid, mark: (end: ">", fill: rust-mid))
    let xm = (x1 + x2) / 2
    draw.circle((xm, 1.75), radius: 0.22, fill: rust-orange, stroke: none)
    draw.content((xm, 1.75), text(8pt, weight: "bold", fill: white, str(n)))
    draw.content((xm, 0.75), anchor: "north", text(7.5pt, fill: rust-mid, texto))
  }
  figure(kind: image,
    caption: [Al ejecutar `./main`, el programa pasa de la despensa a la mesa, el cocinero sigue sus instrucciones y el saludo aparece en pantalla.],
    canvas(length: 1cm, {
      import draw: *
      // 1. disco: el archivo main guardado
      rect((0, 0), (2.6, 2.2), radius: 0.15, fill: fondo-codigo, stroke: 0.8pt + luma(200))
      line((0.85, 0.45), (0.85, 1.75), (1.5, 1.75), (1.75, 1.5), (1.75, 0.45), close: true,
        fill: white, stroke: 0.8pt + rust-dark)
      content((1.3, 0.95), text(8pt, font: mono, fill: rust-dark)[main])
      rotulo(1.3, [Disco], [la despensa])
      paso(2.75, 4.05, 1, [se copia])
      // 2. RAM: casilleros, los naranjas son el programa ya copiado
      rect((4.2, 0), (7.2, 2.2), radius: 0.15, fill: fondo-codigo, stroke: 0.8pt + luma(200))
      for fila in range(3) {
        for col in range(4) {
          let ocupado = fila * 4 + col < 5
          rect((4.45 + col * 0.65, 0.3 + fila * 0.55), (4.95 + col * 0.65, 0.7 + fila * 0.55), radius: 0.05,
            fill: if ocupado { rust-orange.lighten(35%) } else { white }, stroke: 0.5pt + luma(190))
        }
      }
      rotulo(5.7, [RAM], [la mesa])
      paso(7.35, 8.65, 2, [lee y obedece])
      // 3. CPU: el chip con sus patas
      for i in range(4) {
        let t = 0.55 + i * 0.37
        line((8.8 + t, 0.1), (8.8 + t, 2.1), stroke: 1pt + luma(150))
        line((8.8, 0.1 + t), (10.8, 0.1 + t), stroke: 1pt + luma(150))
      }
      rect((9.1, 0.4), (10.5, 1.8), radius: 0.1, fill: noche.lighten(10%), stroke: none)
      content((9.8, 1.1), text(9pt, weight: "bold", fill: white)[CPU])
      rotulo(9.8, [Procesador], [el cocinero])
      paso(10.95, 12.25, 3, [muestra])
      // 4. pantalla: la terminal con el saludo
      rect((12.4, 0.35), (15.4, 2.2), radius: 0.12, fill: noche.lighten(5%), stroke: 1.5pt + luma(120))
      content((12.6, 1.75), anchor: "west", text(7pt, weight: "bold", fill: rust-orange, font: mono)[>\_])
      content((13.9, 1.15), text(8pt, fill: luma(240), font: mono)[¡Hola, mundo!])
      line((13.9, 0.35), (13.9, 0.1), stroke: 2pt + luma(120))
      line((13.4, 0.08), (14.4, 0.08), stroke: 2pt + luma(120))
      rotulo(13.9, [Pantalla], [el plato servido])
    }),
  )
}

// rust-analyzer en el editor: «Run | Debug» encima de main y el error subrayado mientras escribes
#let editor-analyzer = {
  import "@preview/cetz:0.3.4": canvas, draw
  import "kit.typ": kit-mono, kit-error, kit-contexto
  let mono(t, tam: 9pt, color: rust-dark) = text(tam, font: kit-mono, fill: color, ligatures: false, t)
  let cw = 9 * 0.6 * 0.03528   // ancho de una letra de 9pt, en cm
  let x0 = 1.0
  figure(kind: image,
    caption: [rust-analyzer subraya el error en cuanto lo escribes, y al pasar el ratón muestra el mensaje del compilador. Encima de `main`, _Run_ lo ejecuta.],
    canvas(length: 1cm, {
      import draw: *
      // la ventana
      rect((0, 0), (11, 4.4), radius: 0.15, fill: white, stroke: 0.8pt + luma(200))
      rect((0, 3.9), (11, 4.4), radius: (north: 0.15), fill: luma(242), stroke: none)
      line((0, 3.9), (11, 3.9), stroke: 0.6pt + luma(215))
      for (i, c) in (luma(200), luma(200), luma(200)).enumerate() { circle((0.3 + i * 0.25, 4.15), radius: 0.07, fill: c, stroke: none) }
      content((1.2, 4.15), anchor: "west", mono([main.rs], tam: 8pt, color: kit-contexto))
      // Run | Debug, encima de main
      line((x0, 3.47), (x0, 3.63), (x0 + 0.14, 3.55), close: true, fill: luma(130), stroke: none)
      content((x0 + 0.22, 3.55), anchor: "west", text(7.5pt, fill: luma(120))[Run | Debug])
      // el código, con los números de línea
      for (n, (y, t)) in ((3.1, "fn main() {"), (2.5, "    printn!(\"Hola, Rust\");"), (1.9, "}")).enumerate() {
        content((0.55, y), anchor: "east", mono(str(n + 1), tam: 8pt, color: luma(170)))
        content((x0, y), anchor: "west", mono(t))
      }
      // subrayado ondulado bajo printn
      let (a, b) = (x0 + 4 * cw, x0 + 10 * cw)
      let pasos = 18
      line(..range(pasos + 1).map(k => (a + (b - a) * k / pasos, 2.3 + if calc.even(k) { 0.0 } else { -0.06 })), stroke: 0.8pt + kit-error)
      // el mensaje, al pasar el ratón
      rect((x0 + 4 * cw, 0.35), (10.6, 1.35), radius: 0.08, fill: luma(248), stroke: 0.7pt + luma(200))
      content((x0 + 4 * cw + 0.2, 1.05), anchor: "west", text(7.5pt, weight: "bold", fill: kit-error)[error])
      content((x0 + 4 * cw + 0.2, 0.65), anchor: "west", mono("cannot find macro `printn` in this scope", tam: 8pt))
    }))
}

// Quién revisa qué: rustc mira si el código es correcto; Clippy, si se puede escribir mejor
#let quien-revisa = {
  import "@preview/cetz:0.3.4": canvas, draw
  import "kit.typ": kit-mono, kit-error, kit-contexto, kit-gris, kit-importante, pildora, etiqueta
  let kit-aviso = rgb("#B7791F")
  let mono(t, tam: 9.5pt, color: rust-dark, peso: "regular") = text(tam, font: kit-mono, fill: color, weight: peso, ligatures: false, t)
  figure(kind: image,
    caption: [`cargo clippy` hace las dos revisiones. Un error no deja compilar; un aviso sí, pero te enseña una forma mejor.],
    canvas(length: 1cm, {
      import draw: *
      let flecha(a, b, color: luma(140)) = line(a, b, stroke: 1pt + color, mark: (end: ">", fill: color, scale: 0.8))
      let caja(a, b, borde, titulo, pregunta) = {
        rect(a, b, radius: 0.12, fill: white, stroke: 1.2pt + borde)
        let cx = (a.at(0) + b.at(0)) / 2
        content((cx, b.at(1) - 0.38), mono(titulo, tam: 10.5pt, peso: "bold"))
        content((cx, a.at(1) + 0.36), text(9pt, fill: kit-contexto, pregunta))
      }
      // tu código
      rect((0, 1.6), (2.4, 2.8), radius: 0.12, fill: kit-gris, stroke: none)
      content((1.2, 2.42), mono("main.rs", tam: 9pt))
      content((1.2, 1.95), etiqueta[tu código])
      flecha((2.45, 2.2), (3.55, 2.2))
      // rustc
      caja((3.6, 1.6), (7.6, 2.8), kit-importante, "rustc", [el inspector: ¿es correcto?])
      flecha((7.65, 2.2), (8.75, 2.2), color: kit-error)
      content((8.2, 2.45), etiqueta(color: kit-error)[no])
      content((8.85, 2.2), anchor: "west", pildora(false, [Error: no compila]))
      flecha((5.6, 1.55), (5.6, 0.45))
      content((5.75, 1.0), anchor: "west", etiqueta[sí])
      // Clippy
      caja((3.6, -0.8), (7.6, 0.4), kit-aviso, "Clippy", [¿se puede escribir mejor?])
      flecha((7.65, -0.2), (8.75, -0.2), color: kit-aviso)
      content((8.2, 0.05), etiqueta(color: kit-aviso)[sí])
      // aviso: la misma píldora que el error, en naranja y con un triángulo
      content((8.85, -0.2), anchor: "west", box(fill: kit-aviso.lighten(88%), radius: 20pt, inset: (left: 6pt, right: 9pt, y: 4pt), {
        box(baseline: 18%, width: 12pt, height: 11pt, {
          place(std.polygon(fill: kit-aviso, stroke: (paint: kit-aviso, thickness: 1pt, join: "round"), (6pt, 1pt), (11.5pt, 10.5pt), (0.5pt, 10.5pt)))
          place(center + bottom, dy: -1.2pt, text(7.5pt, weight: "bold", fill: white, top-edge: "bounds", bottom-edge: "bounds")[!])
        })
        h(4pt)
        text(9.5pt, weight: "bold", fill: kit-aviso.darken(10%))[Aviso: hay una forma mejor]
      }))
    }))
}

// cargo fmt: dos maneras de escribir lo mismo, un solo formato
#let un-formato = {
  import "@preview/cetz:0.3.4": canvas, draw
  import "kit.typ": kit-mono, kit-contexto, kit-importante, etiqueta
  let mono(t, tam: 9pt, peso: "regular") = text(tam, font: kit-mono, fill: rust-dark, weight: peso, ligatures: false, t)
  figure(kind: image,
    caption: [Cada persona escribe a su manera; `cargo fmt` lo deja todo con el mismo formato.],
    canvas(length: 1cm, {
      import draw: *
      // una hoja de código: nombre encima y tres o cuatro líneas
      let hoja(x, y, ancho, alto, nombre, lineas, borde: luma(200)) = {
        rect((x, y), (x + ancho, y + alto), radius: 0.12, fill: white, stroke: 1pt + borde)
        content((x + 0.05, y + alto + 0.22), anchor: "west", etiqueta(nombre))
        for (i, t) in lineas.enumerate() {
          content((x + 0.25, y + alto - 0.35 - i * 0.45), anchor: "west", mono(t))
        }
      }
      let trazo = 1pt + luma(140)
      hoja(0, 2.6, 4.5, 2.05, [Ana], ("fn main()", "{", "println!( \"Hola\" );", "}"))
      hoja(0, 0, 4.5, 1.6, [Luis], ("fn main(){", "  println!(\"Hola\") ;", "      }"))
      // las dos hojas entran en cargo fmt
      line((4.55, 3.6), (5.2, 3.6), (5.2, 0.8), (4.55, 0.8), stroke: trazo)
      line((5.2, 2.2), (5.95, 2.2), stroke: trazo, mark: (end: ">", fill: luma(140), scale: 0.8))
      rect((6, 1.6), (8.7, 2.8), radius: 0.12, fill: white, stroke: 1.2pt + kit-importante)
      content((7.35, 2.42), mono("cargo fmt", tam: 10.5pt, peso: "bold"))
      content((7.35, 1.96), etiqueta[ordena el código])
      line((8.75, 2.2), (9.75, 2.2), stroke: 1pt + kit-importante, mark: (end: ">", fill: kit-importante, scale: 0.8))
      hoja(9.8, 1.4, 4.9, 1.6, [Los dos archivos quedan igual], ("fn main() {", "    println!(\"Hola\");", "}"), borde: kit-importante)
    }))
}

// Versiones (una cada seis semanas) y ediciones (cada tres años, siempre con una versión)
#let versiones-ediciones = {
  import "@preview/cetz:0.3.4": canvas, draw
  import "kit.typ": codigo, etiqueta, kit-importante, kit-contexto, kit-gris
  figure(kind: image,
    caption: [Cada marca pequeña es una versión. Las ediciones llegan siempre con una de ellas.],
    canvas(length: 1cm, {
      import draw: *
      let x(v) = v * 0.14
      line((x(0), 0), (x(100), 0), stroke: 1.2pt + luma(130))
      for v in range(0, 101) { line((x(v), -0.1), (x(v), 0.1), stroke: 0.5pt + luma(170)) }
      for (v, ed) in ((0, "2015"), (31, "2018"), (56, "2021"), (85, "2024")) {
        line((x(v), 0.1), (x(v), 0.9), stroke: 1.2pt + kit-importante)
        circle((x(v), 0), radius: 0.1, fill: kit-importante, stroke: none)
        content((x(v), 1.3), box(fill: kit-importante.lighten(88%), stroke: 1pt + kit-importante, radius: 3pt,
          inset: (x: 6pt, y: 4pt), text(9.5pt, weight: "bold", fill: kit-importante.darken(25%))[Edición #ed]))
        content((x(v), -0.6), codigo("1." + str(v), tam: 9pt))
      }
      circle((x(100), 0), radius: 0.1, fill: rust-dark, stroke: none)
      content((x(100), -0.6), codigo("1.100", tam: 9pt))
      content((x(100), -1.05), etiqueta[hoy])
      content((x(15.5), -1.05), etiqueta[una versión cada seis semanas])
    }))
}
