#import "/src/config/global.typ": *
#import "/src/figuras/capitulo_01.typ": herramientas

= Instalación y Herramientas

La forma oficial y recomendada de instalar Rust es a través de #link("https://rustup.rs")[*rustup*],
una herramienta que gestiona versiones del compilador y del ecosistema de herramientas asociadas.
A diferencia de instalaciones manuales, #raw("rustup", lang: "bash") permite actualizar, cambiar
de versión y desinstalar Rust con un solo comando.

== Linux y macOS

Antes necesitas un *enlazador* (_linker_), la pieza que une tu código compilado en un programa. Instálalo una sola vez:

```bash
# macOS
xcode-select --install
# Debian y Ubuntu
sudo apt install build-essential
```

En otras distribuciones, instala GCC o Clang. Después, descarga y ejecuta el instalador:

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

Las opciones `--proto '=https'` y `--tlsv1.2` obligan a que la descarga viaje cifrada.

+ El instalador presentará tres opciones. Selecciona la opción `1` para proceder con la instalación estándar, que incluye todo lo necesario para comenzar.

+ Al finalizar, el instalador mostrará el mensaje: _"Rust is installed now. Great!"_

+ Para que la terminal reconozca los nuevos comandos, recarga las variables de entorno
  sin necesidad de cerrarla:
```bash
source $HOME/.cargo/env
```

Alternativamente, cierra y vuelve a abrir la terminal.

== Windows

En Windows, Rust requiere las herramientas de compilación de C++ de Microsoft, ya que el
compilador las utiliza internamente para generar ejecutables nativos.

+ Descarga y ejecuta `rustup-init.exe` desde
  #link("https://rust-lang.org/tools/install/")[rust-lang.org/tools/install].

+ Si te falta Visual Studio, el instalador *ofrece instalarlo por ti*. Acepta.

+ Si lo instalas a mano, selecciona *"Desktop Development with C++"*.
  Si prefieres una instalación minimalista, ve a la pestaña _"Componentes individuales"_
  y selecciona únicamente:

  - MSVC v143 — VS 2022 C++ x64/x86 build tools
  - Windows 11 SDK (la versión más reciente)

+ Al finalizar, cierra y vuelve a abrir la terminal para que Windows reconozca los comandos
  #raw("rustc", lang: "bash"), #raw("cargo", lang: "bash") y #raw("rustup", lang: "bash").

Nota: Si prefieres trabajar en un entorno de desarrollo Unix desde Windows, puedes habilitar WSL (Windows Subsystem for Linux) y seguir las instrucciones de instalación para Linux.

Independientemente del sistema operativo, ejecuta los siguientes comandos para confirmar que la instalación fue exitosa:
```bash
rustc --version
cargo --version
```

Una salida similar a la siguiente indica que todo está en orden:
```bash
rustc 1.100.1 (xxxxxxxxx aaaa-mm-dd)
cargo 1.100.1 (xxxxxxxxx aaaa-mm-dd)
```

La versión estable a finales de noviembre de 2026 es la 1.100.1. Si ves una más nueva, perfecto.

#error-comun[
  - *`command not found: cargo`:* la terminal aún no sabe dónde está. Ciérrala y ábrela de nuevo.
  - *`linker 'cc' not found`:* falta el enlazador. Vuelve al primer paso de Linux y macOS.
]

== Actualización y desinstalación

Sale una versión estable nueva *cada seis semanas*. Para ponerte al día:

```bash
rustup update
```

Si algún día quieres desinstalar Rust y todas sus herramientas:

```bash
rustup self uninstall
```

== Documentación local

La instalación de Rust también incluye una copia local de la documentación para que puedas leerla sin conexión @klabnik2026rust3rd_md.
Ejecuta el comando en tu terminal para abrir la documentación local en tu navegador.

```bash
rustup doc --book
```

#block(breakable: false)[
== ¿Qué acabamos de instalar?

No instalaste solo un compilador, sino un equipo completo@klabnik2026rust3rd_md @matthews2024idiomatic_md:

#herramientas
]

#pruebalo[
  Ejecuta `cargo --list` y mira todo lo que `cargo` sabe hacer.
]

#ya-sabes[
  Instalaste Rust con `rustup`, comprobaste la versión y sabes actualizarlo, desinstalarlo y abrir su documentación.
]

A lo largo de los próximos apartados, aprenderemos a usar `cargo` y `rustc` paso a paso para crear nuestros primeros programas.



// HOLA
// HOLA
// HOLA
// HOLA
// HOLA
// HOLA
// HOLA
// HOLA
// HOLA
// HOLA
// HOLAHOLA55555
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
