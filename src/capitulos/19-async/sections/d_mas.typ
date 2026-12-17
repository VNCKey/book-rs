#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_22.typ": por-dentro

== Las tareas no terminan en orden

En una cocina con tres pedidos, sale primero el que menos tarda, no el primero que llegó. Con las tareas pasa lo mismo:

```rust
let mut tareas = Vec::new();
for (pedido, ms) in [(1, 300), (2, 100), (3, 200)] {
    tareas.push(tokio::spawn(async move {
        sleep(Duration::from_millis(ms)).await;
        println!("Terminó el pedido {}", pedido);
        pedido
    }));
}

for tarea in tareas {
    let pedido = tarea.await.unwrap();
    println!("Sirvo el pedido {}", pedido);
}
```

#salida("Terminó el pedido 2
Terminó el pedido 3
Terminó el pedido 1
Sirvo el pedido 1
Sirvo el pedido 2
Sirvo el pedido 3")

Las tareas *terminan* cuando quieren: 2, 3, 1. Pero los pedidos se *sirven* en orden, porque el segundo `for` las espera una detrás de otra. Nunca des por hecho un orden: si lo necesitas, decide tú en qué orden esperas.

== Ponerle tiempo máximo: `timeout`

A veces no puedes esperar para siempre: una página web que no contesta, un cliente que no escribe. `timeout` envuelve una tarea y le pone un límite:

```rust
match tokio::time::timeout(Duration::from_millis(100), hervir_agua()).await {
    Ok(agua) => println!("{}", agua),
    Err(_) => println!("Tardó demasiado: lo dejo"),
}
```

#salida("Tardó demasiado: lo dejo")

El agua necesita 300 ms y solo le dimos 100, así que llega un `Err`. ¿Y qué pasa con `hervir_agua`? Como un _future_ solo avanza cuando alguien lo espera, al dejar de esperarlo se queda donde estaba, y Rust lo borra: la tarea queda *cancelada*. No hace falta avisarle.

Cuidado con las tareas que hacen varias cosas seguidas: si la cancelas a medias (escribió la mitad de un archivo), se queda a medias. Que una tarea se pueda cortar en cualquier `.await` sin dejar nada roto se llama _cancel safety_ (seguridad al cancelar).

== Reintentar sin agobiar

Si un servidor está ocupado y le preguntas otra vez enseguida, lo agobias más. Lo educado es esperar, y cada vez un poco más: 100 ms, luego 200, luego 400… Se llama _backoff_ (retroceso).

```rust
let mut espera = 100;
let mut intento = 1;
let precio = loop {
    match pedir_precio(intento).await {
        Ok(precio) => break precio,
        Err(error) if intento < 5 => {
            println!("Intento {}: {}. Espero {} ms", intento, error, espera);
            sleep(Duration::from_millis(espera)).await;
            espera *= 2;
            intento += 1;
        }
        Err(error) => panic!("Me rindo: {}", error),
    }
};
println!("Precio: {}", precio);
```

#salida("Intento 1: servidor ocupado. Espero 100 ms
Intento 2: servidor ocupado. Espero 200 ms
Precio: 42")

`pedir_precio` es una función `async` que devuelve un `Result`; aquí falla las dos primeras veces. El `loop` devuelve el precio con `break`, la guarda `if intento < 5` deja de intentarlo a la quinta, y durante cada `sleep` el hilo sigue atendiendo a las otras tareas.

== ¿Qué hay debajo de un `.await`?

Rust convierte cada función `async` en una *máquina de estados*: algo parecido a un `enum` que recuerda dónde se quedó (empezando, esperando el agua, terminado) y sus variables. El _runtime_ le pregunta «¿ya terminaste?» con un método llamado `poll`, y la respuesta es otro `enum`: `Poll::Pending` («aún no») o `Poll::Ready(valor)`.

#por-dentro

Al contestar «aún no», el _future_ deja un aviso, y el _runtime_ no vuelve a preguntar hasta que alguien toca ese aviso: aquí, el temporizador cuando pasan los 300 ms. Mientras tanto no se gasta nada.

Otros lenguajes usan _callbacks_ (funciones que se llaman al terminar), que hay que guardar y buscar mientras el programa corre. En Rust, el compilador conoce el tamaño de cada máquina de estados al compilar, así que esperar cuesta muy poco: Tokio guarda cada tarea en un solo trozo de memoria.

== Tests de funciones `async`

Un test normal no puede ser `async`, porque le falta un _runtime_ que lo mueva. Escribe encima `#[tokio::test]` en lugar de `#[test]`, y Tokio pone uno para cada test:

```rust
#[tokio::test]
async fn el_agua_hierve() {
    assert_eq!(hervir_agua().await, "agua hervida");
}
```

#error-comun[
  #raw("async functions cannot be used for tests") \
  Pusiste `#[test]` encima de una función `async`: usa `#[tokio::test]`.
]
