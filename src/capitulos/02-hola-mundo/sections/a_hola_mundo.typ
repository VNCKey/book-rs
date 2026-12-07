#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_03.typ": compilador

= Tu primer programa

== Hola Mundo: Anatomía básica y compilación manual con rustc

¡Llegó el momento de escribir tu primer programa! Casi todo el mundo empieza igual: haciendo que la computadora te salude con *«¡Hola, mundo!»* @klabnik2026rust3rd_md. Es pequeño, pero te enseña lo esencial: cómo se escribe, cómo se compila y cómo se ejecuta un programa.

Lo haremos a mano, con *`rustc`*, el compilador oficial de Rust, para ver paso a paso qué ocurre. Más adelante conocerás a Cargo, que hace casi todo esto por ti.

Son cinco pasos. Hazlos en orden y no te saltes ninguno.

#paso(1)[Crea la carpeta de tu proyecto]

Abre una terminal (en Windows, PowerShell) y escribe estos dos comandos. El primero crea la carpeta `proyecto`; el segundo entra en ella:

#por-sistema("mkdir ~/proyecto\ncd ~/proyecto", "mkdir proyecto\ncd proyecto")

#paso(2)[Crea el archivo `main.rs`]

Dentro de la carpeta, crea el archivo donde irá tu código:

#por-sistema("touch main.rs", "New-Item main.rs")

Ahora tu carpeta se ve así:

#arbol((0, "proyecto/"), (1, "main.rs"))

La extensión *`.rs`* es la que usa el código fuente de Rust @klabnik2026rust3rd_md. Y *`main`* significa «punto de entrada»: por ahí empieza todo programa.

#paso(3)[Escribe el programa]

Abre `main.rs` con tu editor de texto y escribe esto:

#resaltado("fn main() {\n    println!(\"¡Hola, mundo!\");\n}", (

  (line: 1, start: 1, end: 9, fill: rgb("#d93d3d")),
  (line: 1, start: 11, end: 11, fill: rgb("#3d8ed9")),
  (line: 2, start: 5, end: 12, fill: rgb("#64d93d")),
  (line: 2, start: 13, end: 30, fill: rgb("#d742f5")),
  (line: 3, start: 1, end: 1, fill: rgb("#3d8ed9")),
), lang: "rust")

Cada color del código es una pieza con su propio trabajo:

#leyenda(
  (rgb("#d93d3d"), "fn main()", [Aquí nace tu programa. `fn` declara una _función_ (un bloque de instrucciones con nombre) y `main` es el nombre que Rust busca para empezar @klabnik2026rust3rd_md. Los paréntesis vacíos dicen que no recibe nada.]),
  (rgb("#3d8ed9"), "{  }", [Las llaves encierran lo que hace la función. Lo que declares dentro solo existe dentro: es su _ámbito_ (_scope_).]),
  (rgb("#64d93d"), "println!", [Imprime una línea de texto en pantalla. El `!` avisa que es una _macro_: una instrucción que escribe código por ti antes de compilar @klabnik2026rust3rd_md.]),
  (rgb("#d742f5"), "(\"¡Hola, mundo!\");", [El texto que se imprime, entre comillas. Admite tildes y emojis. El `;` final cierra la instrucción.]),
)

#paso(4)[Compílalo]

#en-simple[
  El procesador solo entiende ceros y unos. El *compilador* es un traductor: toma el código que escribes y lo convierte en instrucciones que el procesador sí entiende. Además, lo revisa antes y te avisa si algo está mal.
]

#compilador

Rust es un lenguaje compilado _ahead-of-time_ (AOT): el compilador traduce todo tu código a lenguaje máquina _antes_ de ejecutarlo. El resultado es un archivo independiente que puedes compartir, ¡incluso con quien no tiene Rust instalado! @klabnik2026rust3rd_md

En la carpeta de `main.rs`, ejecuta el compilador:

```bash
rustc main.rs
```

Si no hay errores, no dirá nada, pero habrá creado un ejecutable junto a tu código: `main` en Linux y macOS, `main.exe` en Windows @klabnik2026rust3rd_md.

#paso(5)[Ejecútalo]

#por-sistema("./main", ".\\main.exe")

Y verás el saludo:

```
¡Hola, mundo!
```
