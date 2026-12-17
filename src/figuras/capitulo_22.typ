// Figuras del capítulo 22: Async (hechas con el kit)
#import "/src/config/tema.typ": *
#import "kit.typ": *
#import "@preview/cetz:0.3.4": canvas, draw

// Una barra de tiempo: de `desde` a `hasta` (en ms), en el carril y
#let _ms = 0.02   // cm por milisegundo: 500 ms = 10 cm
#let _barra(desde, hasta, y, t, color) = {
  draw.rect((desde * _ms, y), (hasta * _ms, y + 0.5), radius: 0.08, fill: color.lighten(80%), stroke: 1pt + color)
  draw.content(((desde + hasta) / 2 * _ms, y + 0.25), text(9pt, fill: rust-dark, t))
}

// La regla de tiempo, de 0 a 500 ms, con una marca donde termina todo
#let _regla(y, fin) = {
  draw.line((0, y), (500 * _ms, y), stroke: 0.8pt + kit-contexto)
  for t in (0, 100, 200, 300, 400, 500) {
    draw.line((t * _ms, y), (t * _ms, y - 0.1), stroke: 0.8pt + kit-contexto)
    draw.content((t * _ms, y - 0.18), anchor: "north", text(7.5pt, fill: kit-contexto, str(t) + " ms"))
  }
  draw.line((fin * _ms, y + 1.45), (fin * _ms, y), stroke: (paint: kit-bien, thickness: 1.4pt, dash: "dashed"))
}

// Con .await, una cosa detrás de otra; con join!, las dos esperas a la vez
#let esperar-a-la-vez = figure(kind: image,
  caption: [Arriba, cada `.await` espera a que acabe lo anterior: 500 ms. Abajo, con `join!` las dos esperas van a la vez: lo que dura la más larga, 300 ms.],
  {
    let fila(etiqueta, barras, fin) = canvas(length: 1cm, {
      for (desde, hasta, y, t, c) in barras { _barra(desde, hasta, y, t, c) }
      _regla(-0.25, fin)
    })
    grid(columns: (auto, auto), column-gutter: 14pt, row-gutter: 16pt, align: (right + horizon, left + horizon),
      codigo(".await, .await", tam: 9.5pt),
      fila([], ((0, 300, 0.35, [hervir agua], kit-importante), (300, 500, 0.35, [cortar cebolla], kit-dato)), 500),
      codigo("join!", tam: 9.5pt),
      fila([], ((0, 300, 0.65, [hervir agua], kit-importante), (0, 200, 0.05, [cortar cebolla], kit-dato)), 300),
    )
  })

// Debajo de un .await: el runtime pregunta (poll), el future contesta «aún no» (Pending)
// y deja un aviso; cuando el temporizador avisa, el runtime vuelve a preguntar y recibe Ready.
#let _flecha-v(x, y0, y1, c, t, lado: "east") = {
  draw.line((x, y0), (x, y1), stroke: 1.1pt + c, mark: (end: "stealth", fill: c))
  draw.content((x + (if lado == "east" { 0.12 } else { -0.12 }), (y0 + y1) / 2), anchor: if lado == "east" { "west" } else { "east" }, t)
}
#let por-dentro = figure(kind: image,
  caption: [El _runtime_ pregunta (`poll`). El _future_ avanza hasta su espera y contesta «aún no» (`Pending`). Mientras, el hilo atiende otras tareas. Cuando el temporizador avisa, el _runtime_ vuelve a preguntar y recibe el valor (`Ready`).],
  canvas(length: 1cm, {
    let (arriba, abajo) = (1.6, 0)
    for (y, n) in ((arriba, "runtime"), (abajo, "hervir_agua()")) {
      draw.content((-0.3, y), anchor: "east", codigo(n, tam: 9.5pt, color: rust-dark))
      draw.line((0, y), (11.2, y), stroke: 0.6pt + luma(205))
    }
    let pq(t) = codigo(t, tam: 8.5pt, color: kit-contexto)
    // primera pregunta
    _flecha-v(0.6, arriba - 0.1, abajo + 0.25, kit-dato, pq("poll"))
    draw.rect((0.4, abajo - 0.22), (2.6, abajo + 0.22), radius: 0.08, fill: kit-importante.lighten(80%), stroke: 0.9pt + kit-importante)
    draw.content((1.5, abajo), text(8.5pt, fill: rust-dark, [hasta el `sleep`]))
    _flecha-v(2.4, abajo + 0.25, arriba - 0.1, kit-contexto, pq("Pending"), lado: "east")
    // el hilo atiende otras tareas; el future espera
    draw.rect((3.7, arriba - 0.22), (7.5, arriba + 0.22), radius: 0.08, fill: kit-gris, stroke: 0.8pt + kit-contexto)
    draw.content((5.6, arriba), text(8.5pt, style: "italic", fill: rust-dark, [otras tareas]))
    draw.line((2.8, abajo), (7.9, abajo), stroke: (paint: kit-contexto, thickness: 1.4pt, dash: "dashed"))
    draw.content((5.35, abajo - 0.3), anchor: "north", text(8.5pt, style: "italic", fill: kit-contexto, [espera 300 ms sin gastar nada]))
    // el aviso
    _flecha-v(8.1, abajo + 0.25, arriba - 0.1, kit-importante, pq("¡listo!"), lado: "west")
    // segunda pregunta y respuesta
    _flecha-v(8.7, arriba - 0.1, abajo + 0.25, kit-dato, pq("poll"))
    _flecha-v(10.2, abajo + 0.25, arriba - 0.1, kit-bien, codigo("Ready", tam: 8.5pt, color: kit-bien))
    draw.rect((9.6, abajo - 0.22), (10.8, abajo + 0.22), radius: 0.08, fill: kit-bien.lighten(80%), stroke: 1.4pt + kit-bien)
    draw.content((10.2, abajo), text(8.5pt, fill: rust-dark, [valor]))
  }))

// Concurrencia frente a paralelismo: un cocinero que alterna dos platos, o dos cocineros, cada uno con el suyo
#let _tramo(x0, x1, y, t, c) = {
  draw.rect((x0, y - 0.25), (x1, y + 0.25), radius: 0.08, fill: c.lighten(80%), stroke: 1pt + c)
  draw.content(((x0 + x1) / 2, y), text(8.5pt, fill: rust-dark, t))
}
#let concurrencia-paralelismo = figure(kind: image,
  caption: [Concurrencia: un cocinero *atiende* los dos platos y salta de uno a otro. Paralelismo: dos cocineros *hacen* un plato cada uno, al mismo tiempo.],
  {
    let carril(filas) = canvas(length: 1cm, {
      for (k, (nombre, tramos)) in filas.enumerate() {
        let y = -k * 0.7
        draw.content((-0.3, y), anchor: "east", codigo(nombre, tam: 9pt, color: kit-contexto))
        draw.line((0, y), (8.4, y), stroke: 0.6pt + luma(205))
        for (x0, x1, t, c) in tramos { _tramo(x0, x1, y, t, c) }
      }
    })
    let (a, c) = (kit-importante, kit-dato)
    grid(columns: (auto,), row-gutter: 8pt, align: left,
      text(9.5pt, weight: "bold", fill: rust-dark)[Concurrencia (_async_): un hilo],
      carril((("cocinero", ((0, 1.6, [agua], a), (1.7, 3.6, [cebolla], c), (3.7, 5.3, [agua], a), (5.4, 7.3, [cebolla], c), (7.4, 8.4, [agua], a))),)),
      v(4pt),
      text(9.5pt, weight: "bold", fill: rust-dark)[Paralelismo (hilos en varios _cores_)],
      carril((("cocinero 1", ((0, 4.2, [agua], a),)), ("cocinero 2", ((0, 3.8, [cebolla], c),)))),
    )
  })
