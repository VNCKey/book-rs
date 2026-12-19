#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_24.typ": acepta-mas

== Escribir como un _rustacean_

=== Pide prestado lo más general

Una función que solo lee un texto debería recibir `&str`, no `&String`. Las dos prestan, pero `&str` acepta mucho más:

```rust
fn saludar(nombre: &str) {
    println!("Hola, {nombre}");
}
```

#acepta-mas

Con `&String`, `saludar("Luis")` no compila: #raw("expected `&String`, found `&str`"). Pasa lo mismo con las listas: pide `&[u32]`, no `&Vec<u32>`.

=== Nombres que avisan

Hay palabras que en Rust significan siempre lo mismo. Al leer el nombre de un método ya sabes cuánto cuesta y qué pasa con tu valor:

#figure(
  table(
    columns: (auto, 1fr, auto),
    [Empieza por], [Qué promete], [Ejemplo],
    [`as_`], [Presta lo mismo, visto de otra forma. No cuesta nada], [`texto.as_bytes()`],
    [`to_`], [Crea un valor nuevo. Puede costar, y el tuyo sigue ahí], [`texto.to_uppercase()`],
    [`into_`], [Se queda tu valor y lo convierte], [`texto.into_bytes()`],
    [`is_`], [Responde `true` o `false`], [`texto.is_empty()`],
    [`new`], [Crea uno. No es una palabra especial, solo costumbre], [`String::new()`],
  ),
  caption: [Lo que dicen los nombres.],
  supplement: [Tabla],
)

Para leer un campo, el método se llama como el campo: `libro.titulo()`, no `libro.get_titulo()`.

=== Valores por defecto: `Default`

Si un struct tiene muchos campos y casi siempre empiezan igual, deriva `Default`. Cada campo toma su valor «vacío»: `0`, `false`, un texto sin letras:

```rust
#[derive(Debug, Default)]
struct Partida {
    nombre: String,
    nivel: u32,
    sonido: bool,
}

let partida = Partida {
    nombre: String::from("Ana"),
    ..Default::default()
};
println!("{partida:?}");
```

#salida("Partida { nombre: \"Ana\", nivel: 0, sonido: false }")

Los dos puntos, `..`, quieren decir «los demás campos, sácalos de aquí». Escribes solo lo que cambia. Si el valor vacío no te sirve (un juego que empieza con sonido), escribe tú el `impl Default`.

=== Sacar un valor sin clonarlo: `mem::take`

Un buzón entrega sus mensajes y se queda vacío. Con `&mut self`, devolver `self.mensajes` no compila: #raw("cannot move out of `self.mensajes`"). Dejarías un hueco en un valor que solo te prestaron. `mem::take` se lleva el valor y pone uno vacío en su sitio:

```rust
impl Buzon {
    fn vaciar(&mut self) -> Vec<String> {
        std::mem::take(&mut self.mensajes)
    }
}
```

No copia ningún mensaje: solo cambia de dueño. El valor vacío es el de `Default`. Si quieres dejar otro, usa `mem::replace`.

=== `mut` solo un rato

A veces un valor cambia mientras lo preparas y después ya no. Un bloque lo deja claro:

```rust
let notas = {
    let mut notas = vec![7, 4, 9];
    notas.sort();
    notas
};
```

Fuera del bloque, `notas` ya no lleva `mut`: nadie la cambiará por error, y quien lea el código lo sabe.
