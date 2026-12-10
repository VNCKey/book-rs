#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_10.typ": mapa-edades, contar-palabras

== `HashMap`: buscar por una clave

En un `Vec` buscas por posición: `notas[0]`. Pero a veces lo natural es buscar por un nombre: «¿cuántos años tiene Ana?». Para eso está `HashMap`, que guarda pares *clave → valor*:

#mapa-edades

`HashMap` no viene cargado de serie como `Vec` y `String`: hay que traerlo de la biblioteca de Rust con `use`, al principio del archivo.

```rust
use std::collections::HashMap;

fn main() {
    let mut edades = HashMap::new();
    edades.insert("Ana", 30);
    edades.insert("Luis", 25);
    edades.insert("Eva", 41);
}
```

`insert` guarda un par. Si la clave ya estaba, cambia su valor: `edades.insert("Ana", 31)` deja a Ana con 31. Las claves no se repiten.

=== Leer un valor

`get` busca por la clave y devuelve un `Option`, porque la clave puede no estar:

```rust
match edades.get("Ana") {
    Some(edad) => println!("Ana tiene {} años", edad),
    None => println!("No conozco a Ana"),
}
```

#salida("Ana tiene 30 años")

También existe `edades["Ana"]`, más corto, pero si la clave no está, el programa se detiene. Para preguntar sin leer, `contains_key("Ana")` devuelve `true` o `false`, y `remove("Luis")` quita un par.

=== Recorrer un `HashMap`

Con `for` recorres los pares. Cada vuelta te da la clave y el valor juntos:

```rust
for (nombre, edad) in &edades {
    println!("{} tiene {} años", nombre, edad);
}
```

Ojo: el orden en que salen *no* es el orden en que los guardaste, y puede cambiar de una ejecución a otra. Un `HashMap` está hecho para buscar rápido, no para mantener un orden.

=== Ejemplo: contar palabras

Contar cuántas veces aparece cada palabra es el uso clásico de un `HashMap`:

```rust
use std::collections::HashMap;

fn main() {
    let texto = "el gato y el perro";
    let mut cuenta = HashMap::new();
    for palabra in texto.split_whitespace() {
        let veces = cuenta.entry(palabra).or_insert(0);
        *veces += 1;
    }
    println!("{:?}", cuenta.get("el"));
}
```

#contar-palabras

#salida("Some(2)")

`entry(palabra).or_insert(0)` dice: «busca esta palabra; si no está, guárdala con un 0». Devuelve un préstamo `&mut` al número, y con `*veces += 1` lo subes.

Si guardas un `String` en un `HashMap`, el mapa pasa a ser su dueño: el valor se *mueve* dentro, igual que al pasarlo a una función. Más métodos (cambiar un valor, recorrer solo las claves…) están en la #ver-referencia(<ref-hashmap>).
