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
  let col(nombre, comandos) = block(breakable: false, {
    block(below: 0.5em, text(8.5pt, weight: "bold", fill: rust-mid, tracking: 1.5pt, upper(nombre)))
    raw(comandos, lang: "bash", block: true)
  })
  grid(columns: (1fr, 1fr), column-gutter: 12pt,
    col("Linux y macOS", unix),
    col("Windows (PowerShell)", windows),
  )
}
