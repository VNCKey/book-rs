// Palabras del glosario (paquete glossarium). En el texto: #termino("clave")[palabra]
// La "key" va sin tildes para que el orden alfabético salga bien.
#let terminos = (
  (key: "bit", short: "bit", description: [La unidad más pequeña de información: un 0 o un 1, como un interruptor apagado o encendido.]),
  (key: "bufer", short: "búfer", description: [Espacio reservado en la memoria para guardar datos, como un vaso para el agua.]),
  (key: "byte", short: "byte", description: [Grupo de 8 bits. Puede tomar 256 valores distintos, por ejemplo un número del 0 al 255.]),
  (key: "cargo", short: "Cargo", description: [La herramienta de Rust que crea, compila y ejecuta proyectos. La usarás casi siempre.]),
  (key: "compilador", short: "compilador", description: [Programa que revisa tu código y lo traduce al idioma del procesador. El de Rust se llama `rustc`.]),
  (key: "crate", short: "crate", description: [Librería de Rust: código que otras personas escribieron y que puedes usar en tu proyecto. Se descargan de crates.io.]),
  (key: "desbordamiento", short: "desbordamiento de búfer", description: [Error en el que un programa escribe más datos de los que caben en un búfer y pisa lo que hay al lado. Rust lo impide.]),
  (key: "direccion", short: "dirección de memoria", description: [El número único de cada casillero de la memoria. Con él, el procesador encuentra un dato.]),
  (key: "disco", short: "disco", description: [Guarda tus archivos y programas aunque apagues la computadora. En la cocina del libro, la despensa.]),
  (key: "ejecutable", short: "ejecutable", description: [El archivo que resulta de compilar: tu programa listo para funcionar, sin necesitar Rust.]),
  (key: "enlazador", short: "enlazador", description: [Programa que junta las piezas que produce el compilador en un solo ejecutable. En inglés, _linker_.]),
  (key: "funcion", short: "función", description: [Bloque de instrucciones con nombre. Todo programa de Rust empieza en la función `main`.]),
  (key: "git", short: "Git", description: [Programa que guarda el historial de los cambios de tu código.]),
  (key: "macro", short: "macro", description: [Instrucción que escribe código por ti al compilar. Se reconoce por el `!`, como en `println!`.]),
  (key: "procesador", short: "procesador (CPU)", description: [La pieza que hace los cálculos y sigue las instrucciones de los programas. En la cocina del libro, el cocinero.]),
  (key: "ram", short: "RAM", description: [La memoria donde está lo que se usa ahora mismo: muy rápida, pero se borra al apagar. En la cocina del libro, la mesa.]),
  (key: "recolector", short: "recolector de basura", description: [Ayudante de lenguajes como Java o Python que libera la memoria que ya no se usa mientras el programa funciona. Rust no lo necesita.]),
  (key: "rust-analyzer", short: "rust-analyzer", description: [Extensión para tu editor que te avisa de los errores y completa el código mientras escribes.]),
  (key: "terminal", short: "terminal", description: [Ventana donde le das órdenes a la computadora escribiendo, en lugar de hacer clic.]),
  (key: "transistor", short: "transistor", description: [Interruptor diminuto que se enciende y se apaga solo con electricidad. Una computadora tiene millones.]),
)
