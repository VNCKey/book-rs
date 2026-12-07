#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

= Asynchronous

Imagina por un instante que te pones a hervir agua para servirte una taza de café, sí, ese café que tanto te gusta, dime tú, te quedas esperando todo ese tiempo mirando a la tetera a que termine?

Lo más probable es que no, cierto? tú aprovechas ese tiempo para hacer otras cosas y ya cuando suene la tetera entonces retomas lo otro y te sirves el café.

Eso mismo es lo que hace la programación asíncrona, hace uso de los llamados threads o hilos de ejecución del procesador para que puedas ejecutar más de un proceso a la vez en tu aplicación.

Si no trabajas con programación asíncrona quiere decir entonces que tu aplicación siempre trabajará sobre un mismo hilo de ejecución y esto significa un problema, no solo de rendimiento por cuellos de botella (lentitud por convergencia de procesos), sino también de seguridad y disponibilidad, ya que es probable que tu aplicación deje de funcionar o se "crashee" debido a la demanda de procesos en ejecución al mismo tiempo.

== Conceptos clave

+ `Future`

  - Representa un valor que estará disponible en el futuro.

  - Ejemplo: “el resultado de una petición HTTP”.```rust
    use std::future::Future;

    async fn foo() -> i32 {
        42
    }

    fn main() {
        let f = foo(); // f es un Future, aún no se ejecuta
        // Necesitamos un runtime para .await
    }
    ```

+ `async` y `await`

  - `async fn` : devuelve automáticamente un `Future`.

  - `.await` : espera sin bloquear el hilo hasta que el `Future` esté listo.```rust
    async fn calcular() -> i32 {
        10 + 20
    }

    #[tokio::main] // runtime de Tokio
    async fn main() {
        let resultado = calcular().await;
        println!("Resultado = {}", resultado);
    }
    ```
  Runtimes: `Tokio` y `async-std`

  - `Tokio` : el más usado, ya que esta altamente optimizado.

  - `async-std` : similar a Node.js, API simple.

  El compilador Rust no trae runtime integrado, debes usar uno.

+ `Streams`

  - Un `Future` produce un solo valor en el futuro.

  - Un `Stream` produce múltiples valores en el tiempo.

  Ejemplo:```rust
  use futures::stream::{self, StreamExt};

  #[tokio::main]
  async fn main() {
      let numeros = stream::iter(vec![1, 2, 3]);

      numeros.for_each(|x| async move {
          println!("Número: {}", x);
      }).await;
  }
  ```

Ejemplo: Obtener datos de la API pública :
`https://jsonplaceholder.typicode.com/posts/1`

Archivo `cargo.toml`:
```bash
[package]
name = "learningrust"
version = "0.1.0"
edition = "2024"

[dependencies]
tokio = { version = "1", features = ["full"] }
reqwest = { version = "0.11", features = ["json"] }
serde = { version = "1", features = ["derive"] }
serde_json = "1"
```
Archivo `main.rs`
```rust
use reqwest;
use serde::Deserialize;

#[derive(Debug, Deserialize)]
struct Post {
    userId: i32,
    id: i32,
    title: String,
    body: String,
}

#[tokio::main] // ejecuta runtime Tokio
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Petición HTTP GET
    let resp = reqwest::get("https://jsonplaceholder.typicode.com/posts/1")
        .await?
        .json::<Post>()
        .await?;

    println!("Post recibido:\n{:#?}", resp);

    Ok(())
}
```
Aquí:

- #raw("async fn main()", lang: "rust") : el main es asincrónico gracias a #[tokio::main].

- #raw("reqwest::get().await", lang: "rust") : lanza la petición sin bloquear.

- #raw(".json::<Post>().await?", lang: "rust") : deserializa con serde el JSON en la struct Post.

Resultado:
```bash
Post recibido:
Post {
    userId: 1,
    id: 1,
    title: "sunt aut facere repellat provident occaecati excepturi optio reprehenderit",
    body: "quia et suscipit\nsuscipit..."
}
```

== Streams con API

Si la API devuelve muchos datos (ej. lista de posts), puedes consumirlos como Stream:

```rust
use reqwest::Client;
use futures::StreamExt;
use serde::Deserialize;

#[derive(Debug, Deserialize)]
struct Post {
    userId: i32,
    id: i32,
    title: String,
    body: String,
}

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new();

    let resp = client
        .get("https://jsonplaceholder.typicode.com/posts")
        .send()
        .await?
        .json::<Vec<Post>>()
        .await?;

    futures::stream::iter(resp)
        .for_each(|post| async move {
            println!("Post {}: {}", post.id, post.title);
        })
        .await;

    Ok(())
}
```
*Resumen*

- Future = valor en el futuro (1 valor).

- async convierte funciones normales en funciones asincrónicas.

- await espera el resultado sin bloquear el hilo.

- Stream = múltiples valores asincrónicos.

- Necesitas un runtime como Tokio o async-std.

- Muy útil para redes, IO y APIs.
