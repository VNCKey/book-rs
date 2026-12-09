// Paso numerado, sobrio: etiqueta pequeña "PASO 1" y título con línea fina
#import "/src/config/tema.typ": *

#let paso(n, titulo) = block(above: 1.7em, below: 0.9em, sticky: true, // pegado a lo que sigue
  grid(columns: 1fr, row-gutter: 7pt,
    text(8.5pt, weight: "bold", fill: rust-orange, tracking: 2pt)[PASO #n],
    grid.cell(stroke: (bottom: 0.5pt + luma(215)), inset: (bottom: 7pt),
      text(14pt, weight: "bold", fill: rust-dark, titulo)),
  ))

// Los mismos pasos en dos columnas: Linux y macOS a la izquierda, Windows a la derecha
#let por-sistema(unix, windows) = {
  let col(nombre, comandos, lang) = block(breakable: false, {
    block(below: 0.5em, text(8.5pt, weight: "bold", fill: rust-mid, tracking: 1.5pt, upper(nombre)))
    raw(comandos, lang: lang, block: true)
  })
  grid(columns: (1fr, 1fr), column-gutter: 12pt,
    col("Linux y macOS", unix, "sh"),
    col("Windows (PowerShell)", windows, "powershell"),
  )
}

// Cabecera de un sistema dentro de un paso (Linux y macOS, Windows): una franja con barra naranja
// a la izquierda, el nombre del sistema y, a la derecha, a qué página saltar si usas el otro
#let sistema(nombre, aviso: none, destino: none) = block(above: 1.4em, below: 1em, sticky: true, width: 100%,
  fill: fondo-codigo, radius: (right: 5pt), inset: (x: 12pt, y: 8pt),
  stroke: (left: 3pt + rust-orange, rest: 0.5pt + luma(225)),
  grid(columns: (1fr, auto), align: horizon,
    text(12pt, weight: "bold", fill: rust-dark, nombre),
    if aviso != none {
      context {
        let pagina = if destino != none { str(locate(destino).page()) } else { "" }
        let t = text(8.5pt, fill: rust-mid, [#aviso #pagina #sym.arrow.r])
        if destino != none { link(destino, t) } else { t }
      }
    },
  ))
