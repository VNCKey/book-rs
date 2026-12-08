#import "/src/config/global.typ": *
#import "/src/figuras/capitulo_01.typ": herramientas

= Instalación y herramientas

Para escribir en Rust, primero hay que instalarlo. La forma oficial es #link("https://rustup.rs")[*rustup*], un instalador que trae todo lo necesario y que, más adelante, te deja actualizar Rust o desinstalarlo con un solo comando.

== Abrir la terminal

Todo este capítulo se hace desde la #termino("terminal")[*terminal*]: una ventana donde le das órdenes a la computadora escribiendo, en lugar de hacer clic. Ábrela así:

- *Linux (Ubuntu):* pulsa `Ctrl` + `Alt` + `T`.
- *macOS:* pulsa `Cmd` + `Espacio`, escribe «Terminal» y pulsa `Intro`.
- *Windows:* abre el menú Inicio, escribe «PowerShell» y pulsa `Intro`.

Cuando veas un bloque de código como los de este capítulo, escríbelo en la terminal y pulsa `Intro`.

== Linux y macOS

Antes necesitas un #termino("enlazador")[*enlazador*] (_linker_). Cuando Rust traduce tu programa, lo hace por piezas; el enlazador es quien junta todas esas piezas en un solo programa listo para usar, como quien emplata una receta. Instálalo una sola vez:

```bash
# macOS
xcode-select --install
# Debian y Ubuntu
sudo apt install build-essential
```

En otras distribuciones de Linux, instala GCC o Clang. Después, descarga y ejecuta el instalador:

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

Las opciones `--proto '=https'` y `--tlsv1.2` obligan a que la descarga viaje cifrada.

+ El instalador presentará tres opciones. Selecciona la opción `1` para la instalación estándar, que incluye todo lo necesario para comenzar.

+ Al finalizar, el instalador mostrará el mensaje: _"Rust is installed now. Great!"_

+ Para que la terminal reconozca los nuevos comandos sin cerrarla, escribe:
```bash
source $HOME/.cargo/env
```

O, más fácil: cierra la terminal y ábrela de nuevo.

== Windows

En Windows, Rust necesita unas herramientas de Microsoft para poder crear programas: las herramientas de compilación de C++. El instalador te ayuda a conseguirlas.

+ Descarga y ejecuta `rustup-init.exe` desde
  #link("https://rust-lang.org/tools/install/")[rust-lang.org/tools/install].

+ Si te falta Visual Studio, el instalador *ofrece instalarlo por ti*. Acepta.

+ Si lo instalas a mano, selecciona *"Desktop Development with C++"*.
  Si prefieres instalar lo mínimo, ve a la pestaña _"Componentes individuales"_
  y selecciona solo:

  - MSVC — C++ x64/x86 build tools (la versión más reciente)
  - Windows 11 SDK (la versión más reciente)

+ Al finalizar, cierra y vuelve a abrir la terminal para que Windows reconozca los comandos
  #raw("rustc", lang: "bash"), #raw("cargo", lang: "bash") y #raw("rustup", lang: "bash").

Nota: Windows también puede ejecutar Linux por dentro, con una función llamada WSL (_Windows Subsystem for Linux_). Si la usas, sigue los pasos de Linux.

== Comprobar que funciona

En cualquier sistema, escribe estos dos comandos:
```bash
rustc --version
cargo --version
```

Si ves algo parecido a esto, todo está en orden:
```bash
rustc 1.xx.x (xxxxxxxxx aaaa-mm-dd)
cargo 1.xx.x (xxxxxxxxx aaaa-mm-dd)
```

Los números cambian con cada versión; lo importante es que no aparezca un error.

#error-comun[
  - *`command not found: cargo`:* la terminal aún no sabe dónde está. Ciérrala y ábrela de nuevo.
  - *`linker 'cc' not found`:* falta el enlazador. Vuelve al primer paso de Linux y macOS.
]

== Un editor para escribir

Para escribir código sirve cualquier editor de texto, pero uno pensado para programar te ayuda mucho: colorea el código, te avisa de los errores mientras escribes y completa las palabras por ti.

Te recomendamos #link("https://code.visualstudio.com")[VS Code], que es gratuito, con la extensión #termino("rust-analyzer")[*rust-analyzer*], la herramienta oficial de Rust para editores. Búscala en la pestaña de extensiones de VS Code e instálala. Si ya usas otro editor, como Zed, Helix o Neovim, casi todos funcionan también con rust-analyzer.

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
  Abriste la terminal, instalaste Rust con `rustup`, comprobaste que funciona y elegiste un editor. También sabes actualizarlo, desinstalarlo y abrir su documentación.
]

En el próximo capítulo usaremos `rustc` y `cargo`, paso a paso, para crear tu primer programa.
