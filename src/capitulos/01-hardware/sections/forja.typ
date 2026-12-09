#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_01.typ": herramientas, mapa-instalacion, terminal, enlazador, camino-ferris

= Instalación y herramientas

Ya sabes qué es Rust y por qué tantas empresas confían en él. ¿Qué necesitas en tu computadora para empezar a usarlo?

Un equipo de herramientas que se instala de una vez con #link("https://rustup.rs")[*rustup*], el instalador oficial. rustup trae el compilador y todo lo que lo rodea, y más adelante te deja actualizar Rust o desinstalarlo con un solo comando@klabnik2026rust3rd_md@matthews2024idiomatic_md:

#herramientas

Para tenerlo listo son cuatro pasos:

#mapa-instalacion

== Instalar Rust paso a paso

#paso(1)[Abre la terminal]

Todo se hace desde la #termino("terminal")[*terminal*]: una ventana donde le das órdenes a la computadora escribiendo, en lugar de hacer clic.

#terminal

Ábrela así:

- *Linux (Ubuntu):* pulsa `Ctrl` + `Alt` + `T`.
- *macOS:* pulsa `Cmd` + `Espacio`, escribe «Terminal» y pulsa `Intro`.
- *Windows:* abre el menú Inicio, escribe «PowerShell» y pulsa `Intro`.

Cada bloque de comandos que veas a partir de aquí se escribe en la terminal, y se pulsa `Intro` al final de cada línea.

#paso(2)[Instala Rust]

Los pasos cambian según tu sistema.

#sistema([Linux y macOS], aviso: [¿Usas Windows? Ve a la página], destino: <instalar-windows>)

Primero necesitas un #termino("enlazador")[*linker*] (enlazador). El compilador traduce tu programa por piezas, y el linker las junta en un solo programa listo para usar, como quien emplata una receta:

#enlazador

Instálalo una sola vez:

```sh
# macOS
xcode-select --install
# Debian y Ubuntu
sudo apt install build-essential
```

En otras distribuciones de Linux, instala GCC o Clang. Después, descarga y ejecuta el instalador:

```sh
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

Las opciones `--proto '=https'` y `--tlsv1.2` obligan a que la descarga viaje cifrada.

+ El instalador te ofrece tres opciones. Elige la `1`, la instalación estándar: trae todo lo necesario para empezar.
+ Al terminar verás el mensaje «_Rust is installed now. Great!_».
+ Cierra la terminal y ábrela de nuevo, para que reconozca los comandos nuevos. Si prefieres no cerrarla, escribe:
  ```sh
  source $HOME/.cargo/env
  ```

#sistema([Windows], aviso: [¿Ya lo instalaste en Linux o macOS? Comprueba en la página], destino: <comprobar>) <instalar-windows>

En Windows, el linker viene con unas herramientas de Microsoft: las herramientas de compilación de C++. El instalador te ayuda a conseguirlas.

+ Descarga y ejecuta `rustup-init.exe` desde #link("https://rust-lang.org/tools/install/")[rust-lang.org/tools/install].
+ Si te falta Visual Studio, el instalador *ofrece instalarlo por ti*. Acepta.
+ Si lo instalas a mano, elige «*Desktop development with C++*». Para instalar lo mínimo, ve a la pestaña «_Componentes individuales_» y marca solo:
  - MSVC: C++ x64/x86 build tools (la versión más reciente)
  - Windows 11 SDK (la versión más reciente)
+ Al terminar, cierra la terminal y ábrela de nuevo, para que Windows reconozca `rustc`, `cargo` y `rustup`.

Si usas WSL (_Windows Subsystem for Linux_), una forma de tener Linux dentro de Windows, sigue los pasos de Linux.

#paso(3)[Comprueba que funciona] <comprobar>

En cualquier sistema, escribe:

```bash
rustc --version
cargo --version
```

Si ves algo parecido a esto, todo está en orden:

#salida("rustc 1.xx.x (xxxxxxxxx aaaa-mm-dd)\ncargo 1.xx.x (xxxxxxxxx aaaa-mm-dd)")

Los números cambian con cada versión; lo importante es que no aparezca un error.

#pruebalo[
  Ejecuta `cargo --list` y mira todo lo que `cargo` sabe hacer.
]

#error-comun[
  - *`command not found: cargo`:* la terminal aún no sabe dónde está. Ciérrala y ábrela de nuevo.
  - *`linker 'cc' not found`:* falta el linker. Vuelve al principio del paso 2.
]

#paso(4)[Elige un editor]

Para escribir código sirve cualquier editor de texto, pero uno pensado para programar te ayuda mucho: colorea el código, te avisa de los errores mientras escribes y completa las palabras por ti.

Te recomendamos #link("https://code.visualstudio.com")[VS Code], que es gratuito, con la extensión #termino("rust-analyzer")[*rust-analyzer*], la herramienta oficial de Rust para editores. Búscala en la pestaña de extensiones de VS Code e instálala. Si ya usas otro editor, como Zed, Helix o Neovim, casi todos funcionan también con rust-analyzer.

== Mantener Rust al día

Sale una versión estable nueva *cada seis semanas*. Para ponerte al día:

```bash
rustup update
```

Si algún día quieres desinstalar Rust y todas sus herramientas:

```bash
rustup self uninstall
```

#block(breakable: false)[
Y la documentación viene incluida: este comando la abre en tu navegador, sin necesidad de internet@klabnik2026rust3rd_md.

```bash
rustup doc --book
```
]

#ya-sabes[
  Abriste la terminal, instalaste Rust con `rustup`, comprobaste que funciona y elegiste un editor. También sabes actualizarlo, desinstalarlo y abrir su documentación.
]

#v(1fr)
#camino-ferris(([Tu computadora], [¿Por qué Rust?], [Instalar Rust]), [Tu primer programa])
