#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

== Recordar: guardar en un archivo

Las variables viven en la RAM y desaparecen cuando el programa termina. Para que un gasto siga ahí mañana, tiene que ir al disco. El archivo será texto normal, con un gasto en cada línea:

#en-archivo("gastos.txt")[```texto
1250 comida
300 transporte
805 comida
```]

=== Dónde está: `Path` y `PathBuf`

La dirección de un archivo se llama *ruta* (_path_). Linux y macOS separan las carpetas con `/`, y Windows, con `\`. Para no pelearte con eso, Rust tiene dos tipos que conoces por otros nombres: `PathBuf` es a `Path` lo que `String` es a `&str`. El primero es dueño de la ruta; el segundo se usa prestado, `&Path`.

#en-archivo("src/main.rs")[```rust
fn ruta_del_archivo() -> Result<PathBuf, String> {
    match env::home_dir() {
        Some(carpeta) => Ok(carpeta.join("gastos.txt")),
        None => Err(String::from("no encuentro tu carpeta personal")),
    }
}
```]

`env::home_dir()` da tu carpeta personal, y `join` le añade el nombre del archivo con el separador de tu sistema. Con la ruta completa, `gastos` encuentra siempre el mismo archivo, lo llames desde la carpeta que lo llames.

=== Escribir

`fs::write(ruta, texto)` guarda un texto de una vez, pero *borra lo que había*. Para añadir una línea al final se abre el archivo con `OpenOptions`, un _builder_ que deja elegir cómo:

#en-archivo("src/main.rs")[```rust
fn agregar(
    ruta: &Path,
    precio: &str,
    categoria: &str,
) -> Result<(), Box<dyn Error>> {
    let centimos = leer_precio(precio)?;
    let mut archivo = OpenOptions::new()
        .create(true)
        .append(true)
        .open(ruta)?;
    writeln!(archivo, "{centimos} {categoria}")?;
    println!("Guardado: {precio} en {categoria}");
    Ok(())
}
```]

#leyenda(
  (rgb("#3d8ed9"), "create(true)", [Si el archivo no existe, lo crea.]),
  (rgb("#2E7D5B"), "append(true)", [Escribe *al final*, sin tocar lo que ya había.]),
  (rgb("#d742f5"), "writeln!(archivo, …)", [Como `println!`, pero escribe en lo que le digas. Puede fallar (un disco lleno), por eso lleva `?`.]),
)

No hay que cerrar el archivo: cuando `archivo` sale de su alcance, Rust lo cierra, igual que libera la memoria.

=== Leer

Para el total, el camino es el contrario: del texto a los datos. Cada línea se convierte en un `Gasto`, o en un error si alguien estropeó el archivo:

#en-archivo("src/lib.rs")[```rust
/// De la línea "1250 comida" a un Gasto.
pub fn leer_gasto(linea: &str) -> Result<Gasto, String> {
    let error = format!("no entiendo la línea «{linea}»");

    let Some((numero, categoria)) = linea.split_once(' ') else {
        return Err(error);
    };
    let centimos = numero.parse().map_err(|_| error)?;
    Ok(Gasto { centimos, categoria: String::from(categoria) })
}
```]

`let … else` saca lo que hay dentro del `Some`; si es `None`, ejecuta el bloque, que tiene que salir de la función. Con eso, `cargar` solo recorre las líneas:

#en-archivo("src/main.rs")[```rust
fn cargar(ruta: &Path) -> Result<Vec<Gasto>, Box<dyn Error>> {
    if !ruta.exists() {
        return Ok(Vec::new());
    }
    let mut gastos = Vec::new();
    for linea in fs::read_to_string(ruta)?.lines() {
        gastos.push(leer_gasto(linea)?);
    }
    Ok(gastos)
}
```]

La primera vez el archivo aún no existe. Eso no es un error: es una lista vacía.
