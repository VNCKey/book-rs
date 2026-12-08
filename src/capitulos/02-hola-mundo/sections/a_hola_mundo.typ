#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_03.typ": compilador, al-ejecutar

= Tu primer programa

== ¡Hola, mundo!

¡Llegó el momento de escribir tu primer programa! Casi todo el mundo empieza igual: haciendo que la computadora te salude con *«¡Hola, mundo!»* @klabnik2026rust3rd_md. Es pequeño, pero te enseña lo esencial: cómo se escribe, cómo se compila y cómo se ejecuta un programa.

Lo haremos a mano, con *`rustc`*, el #termino("compilador")[compilador] oficial de Rust, para ver paso a paso qué ocurre. Más adelante conocerás a Cargo, que hace casi todo esto por ti.

Son cinco pasos. Hazlos en orden y no te saltes ninguno.

#paso(1)[Crea la carpeta de tu proyecto]

Abre una terminal (en Windows, PowerShell) y escribe estos dos comandos. El primero crea la carpeta `proyecto`; el segundo entra en ella. Sus nombres vienen del inglés: `mkdir` es _make directory_ («crear carpeta») y `cd` es _change directory_ («cambiar de carpeta»). El símbolo `~` es tu carpeta personal.

#por-sistema("mkdir ~/proyecto\ncd ~/proyecto", "mkdir ~\\proyecto\ncd ~\\proyecto")

#paso(2)[Crea el archivo `main.rs`]

Dentro de la carpeta, crea el archivo donde irá tu código:

#por-sistema("touch main.rs", "New-Item main.rs")

En Windows, PowerShell te mostrará unos datos del archivo (fecha, tamaño…); es normal, no es un error.

Ahora tu carpeta se ve así:

#arbol((0, "proyecto/"), (1, "main.rs"))

La extensión *`.rs`* es la que usa el código fuente de Rust @klabnik2026rust3rd_md. El nombre `main.rs` es una costumbre: el archivo podría llamarse de otra forma. Lo que de verdad importa es la #termino("funcion")[_función_] `main` que vas a escribir ahora: por ahí empieza todo programa.

#paso(3)[Escribe el programa]

Abre `main.rs` con tu editor de texto y escribe esto:

#resaltado("fn main() {\n    println!(\"¡Hola, mundo!\");\n}", (

  (line: 1, start: 1, end: 9, fill: rgb("#d93d3d")),
  (line: 1, start: 11, end: 11, fill: rgb("#3d8ed9")),
  (line: 2, start: 5, end: 12, fill: rgb("#64d93d")),
  (line: 2, start: 13, end: 30, fill: rgb("#d742f5")),
  (line: 3, start: 1, end: 1, fill: rgb("#3d8ed9")),
), lang: "rust", archivo: "main.rs", rainbow: true, indent-guides: true)

Cada color del código es una pieza con su propio trabajo:

#leyenda(
  (rgb("#d93d3d"), "fn main()", [Aquí nace tu programa. `fn` declara una _función_ (un bloque de instrucciones con nombre) y `main` es el nombre que Rust busca para empezar @klabnik2026rust3rd_md. Los paréntesis vacíos dicen que no recibe nada.]),
  (rgb("#3d8ed9"), "{  }", [Las llaves encierran lo que hace la función: todo lo que va entre `{` y `}` le pertenece.]),
  (rgb("#64d93d"), "println!", [Imprime una línea de texto en pantalla. El `!` avisa que es una #termino("macro")[_macro_]: una instrucción que escribe código por ti al compilar @klabnik2026rust3rd_md.]),
  (rgb("#d742f5"), "(\"¡Hola, mundo!\");", [El texto que se imprime, entre comillas. Admite tildes y emojis. El `;` final cierra la instrucción.]),
)

#paso(4)[Compílalo]

¿Recuerdas al inspector del capítulo 2? Es el momento de conocerlo: se llama `rustc`. Revisa tu código y, si todo cuadra, lo traduce al idioma del procesador.

#compilador

Rust traduce todo tu programa _antes_ de ejecutarlo y lo guarda en un archivo nuevo: el #termino("ejecutable")[_ejecutable_]. Por eso, una vez compilado, el programa funciona solo, sin necesitar a Rust. Puedes compartirlo con alguien que no lo tenga instalado, siempre que use el mismo sistema que tú: un programa compilado en Linux no funciona en Windows, ni al revés @klabnik2026rust3rd_md.

En la carpeta de `main.rs`, ejecuta el compilador:

```bash
rustc main.rs
```

Si no hay errores, no dirá nada, pero habrá creado un ejecutable junto a tu código: `main` en Linux y macOS, `main.exe` en Windows @klabnik2026rust3rd_md. En Windows verás también un archivo `main.pdb`; puedes ignorarlo.

#paso(5)[Ejecútalo]

El `./` (o `.\` en Windows) significa «en esta carpeta»: le dice a la terminal que busque el programa aquí mismo.

#por-sistema("./main", ".\\main.exe")

Y verás el saludo:

#salida("¡Hola, mundo!")

¿Qué pasó por dentro? Lo mismo que en la cocina del capítulo 1: el programa estaba guardado en la despensa y la computadora lo sirvió.

#al-ejecutar
