// Experimento de gráfica 3D sacado de forja.typ (cap. 3), sin usar en el libro.
// #import "@preview/plotsy-3d:0.2.1": plot-3d-parametric-surface

// #let xfunc(u, v) = u * calc.cos(v)
// #let yfunc(u, v) = u * calc.sin(v)
// #let zfunc(u, v) = 2.5 * calc.cos(u * 1.5) * calc.exp(-0.2 * u)

// #let color-func(x, y, z, x-lo, x-hi, y-lo, y-hi, z-lo, z-hi) = {
//   let z-range = if z-hi == z-lo { 1.0 } else { z-hi - z-lo }
//   let factor = (z - z-lo) / z-range
//   return rgb("#00f0ff").transparentize(10%).darken((1.0 - factor) * 55%)
// }

// // -- TAMAÑO AJUSTADO AQUÍ (Punto intermedio: 0.35) --
// #let scale-factor = 0.35
// #let (xscale, yscale, zscale) = (0.3, 0.3, 0.3)
// #let scale-dim = (xscale * scale-factor, yscale * scale-factor, zscale * scale-factor)

// == Pulso Electromagnético (Onda de Propagación)
// $ x(u,v) = u cos(v), quad y(u,v) = u sin(v), quad z(u,v) = 2.5 cos(1.5u) e^(-0.2u) $

// #plot-3d-parametric-surface(
//   xfunc,
//   yfunc,
//   zfunc,
//   xaxis: (-8, 8),
//   yaxis: (-8, 8),
//   zaxis: (-3, 3),
//   color-func: color-func,
//   subdivisions: 25,
//   scale-dim: scale-dim,
//   udomain: (0, 8),
//   vdomain: (0, 7),

//   axis-step: (2, 2, 1),
//   dot-thickness: 0em,
//   front-axis-thickness: 0em,
//   front-axis-dot-scale: (0, 0),
//   rear-axis-dot-scale: (0, 0),
//   rear-axis-text-size: 0em,
//   axis-label-size: 0em,
//   xyz-colors: (rgb(0, 0, 0, 0), rgb(0, 0, 0, 0), rgb(0, 0, 0, 0)),
// )
