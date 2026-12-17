// Figuras del capítulo 20: Punteros inteligentes (hechas con el kit)
// Mismas piezas que la memoria de propiedad (capitulo_09): Stack en gris, Heap en azul claro, dueño en dorado.
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw
#import "capitulo_09.typ": zona, valor, nombre-y-tipo, flecha-c, pestana, celda, dueno, fondo-pila, fondo-heap

// Un cuadro de dueño en el stack que guarda una dirección (ptr), con su punto de salida
#let _ptr(x, y, nombre, tipo, dir: "0x5a10") = {
  nombre-y-tipo(x - 0.1, y + 0.22, nombre, tipo)
  draw.rect((x, y), (x + 1.25, y + 0.44), fill: white, stroke: 1pt + dueno, radius: 0.05)
  draw.content((x + 0.62, y + 0.22), text(8.5pt, font: kit-mono, fill: rust-dark, dir))
  draw.circle((x + 1.25, y + 0.22), radius: 0.06, fill: dueno, stroke: none)
}

// Box: el valor va al heap; en el stack queda su dirección
#let box-en-heap = figure(kind: image,
  caption: [`Box::new(25)` guarda el `25` en el heap. En el stack, `puntos` solo guarda su dirección, y es su dueño: al terminar, borra el `25`.],
  canvas(length: 1.2cm, {
    zona(0, 0, 3.6, 1.9, [Stack], fondo-pila)
    zona(4.6, 0, 7.2, 1.9, [Heap], fondo-heap)
    _ptr(1.9, 0.45, "puntos", "Box<i32>")
    flecha-c((3.15, 0.67), (5.55, 0.67), dueno)
    valor(5.6, 0.45, "25")
    pestana(5.4, 0.98, "0x5a10", dueno, ancho: 0.95)
  }))

// Un nodo de la lista: [valor | ptr]
#let _nodo(x, y, v, ultimo: false) = {
  draw.rect((x, y), (x + 1.7, y + 0.5), fill: white, stroke: 1pt + kit-dato, radius: 0.05)
  draw.line((x + 0.6, y), (x + 0.6, y + 0.5), stroke: 0.8pt + kit-dato)
  draw.content((x + 0.3, y + 0.25), text(9.5pt, font: kit-mono, weight: "bold", fill: rust-dark, v))
  draw.content((x + 1.15, y + 0.25), text(8pt, font: kit-mono, fill: kit-contexto, if ultimo { "Vacia" } else { "Box" }))
}

// Tipo recursivo: sin Box, una caja dentro de otra sin fin; con Box, cada nodo apunta al siguiente
#let tamano-infinito = figure(kind: image,
  caption: [Arriba, una `Lista` dentro de otra, sin fin: Rust no puede saber cuánto ocupa. Abajo, cada nodo guarda un `Box` (una dirección, de tamaño fijo) que apunta al siguiente.],
  {
    let si-fuera = canvas(length: 1cm, {
      // cajas una dentro de otra: cada Nodo lleva su número y, dentro, otra Lista
      for i in range(4) {
        let x0 = i * 0.95
        let y0 = i * 0.22
        draw.rect((x0, y0), (6.4 - i * 0.22, 1.7 - y0), stroke: (paint: kit-error, thickness: 0.9pt, dash: if i == 3 { "dashed" } else { none }), radius: 0.06)
        if i < 3 {
          draw.content((x0 + 0.47, 0.85), text(10pt, font: kit-mono, weight: "bold", fill: rust-dark, str(i + 1)))
        } else {
          draw.content((x0 + 1.2, 0.85), text(12pt, weight: "bold", fill: kit-error, "…"))
        }
      }
    })
    let con-box = canvas(length: 1cm, {
      _nodo(0, 0, "1")
      flecha-c((1.45, 0.25), (2.35, 0.25), kit-dato)
      _nodo(2.4, 0, "2")
      flecha-c((3.85, 0.25), (4.75, 0.25), kit-dato)
      draw.rect((4.8, 0), (5.9, 0.5), fill: kit-gris, stroke: 1pt + kit-contexto, radius: 0.05)
      draw.content((5.35, 0.25), text(8.5pt, font: kit-mono, fill: rust-dark, "Vacia"))
    })
    grid(columns: (auto,), row-gutter: 10pt, align: left,
      pildora(false, [Sin `Box`: no compila]), si-fuera,
      v(2pt),
      pildora(true, [Con `Box`]), con-box,
    )
  })

// Rc: tres dueños, un solo texto, y la cuenta de dueños
#let varios-duenos = figure(kind: image,
  caption: [`receta`, `ana` y `luis` apuntan al mismo texto. `Rc` lleva la cuenta de dueños: el texto se borra cuando la cuenta llega a 0.],
  canvas(length: 1.2cm, {
    zona(0, 0, 3.6, 3.1, [Stack], fondo-pila)
    zona(4.6, 0, 8.6, 3.1, [Heap], fondo-heap)
    for (i, n) in ("receta", "ana", "luis").enumerate() {
      let y = 1.85 - i * 0.75
      _ptr(1.9, y, n, "Rc<String>")
      flecha-c((3.15, y + 0.22), (5.15, 1.22 + (1 - i) * 0.12), dueno)
    }
    // el valor compartido, con su cuenta
    draw.rect((5.2, 0.95), (8.2, 1.55), fill: kit-dato.lighten(75%), stroke: 0.9pt + kit-dato, radius: 0.06)
    draw.content((6.7, 1.25), text(9.5pt, font: kit-mono, weight: "bold", fill: rust-dark, "\"tortilla\""))
    pestana(5.35, 1.55, "dueños: 3", dueno, ancho: 1.4)
  }))
