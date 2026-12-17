#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_22.typ": esperar-a-la-vez

== Esperar dos cosas a la vez: `join!`

El programa anterior funciona, pero tarda 500 ms: espera a que hierva el agua (300) y *después* corta la cebolla (200). Cada `.await` espera a que acabe lo anterior. Es el cocinero que mira la olla.

`tokio::join!` espera varias tareas *a la vez*, y te da sus resultados en una tupla cuando han terminado todas:

```rust
let (agua, cebolla) = tokio::join!(hervir_agua(), cortar_cebolla());
```

Ahora tarda 300 ms, lo que dura la más larga:

#esperar-a-la-vez

Las dos tareas comparten un solo hilo. Mientras `hervir_agua` espera, trabaja `cortar_cebolla`, y al revés. Con esperas de verdad (cien páginas web, mil clientes), la diferencia es enorme.

== Tareas: `tokio::spawn`

`join!` sirve cuando sabes cuántas tareas hay. Para lanzarlas de una en una, como hilos, está `tokio::spawn`. Se parece a `thread::spawn`, pero lanza una _task_ (tarea) de Tokio, mucho más ligera que un hilo: un programa puede tener miles.

```rust
let mut tareas = Vec::new();
for pedido in 1..=3 {
    tareas.push(tokio::spawn(async move {
        sleep(Duration::from_millis(100)).await;
        pedido * 10
    }));
}

let mut total = 0;
for tarea in tareas {
    total += tarea.await.unwrap();
}
println!("Total: {}", total);
```

#salida("Total: 60")

`async move { … }` es un bloque `async`: como una función `async` sin nombre, igual que un _closure_ es una función sin nombre. `move` le da la propiedad de `pedido`, como con los hilos. Esperar una tarea devuelve un `Result` (`Err` si la tarea tuvo un pánico), y de ahí el `unwrap`.

=== No pares al cocinero

Dentro de una función `async`, nunca uses `std::thread::sleep` ni nada que se quede parado mucho rato (un cálculo enorme, leer un archivo con las funciones normales). Eso para *el hilo entero*, y todas las tareas que comparten ese hilo se quedan esperando.

Lo peor es que Rust no te avisa: compila, y el programa simplemente va lento. Usa las versiones de Tokio (`tokio::time::sleep`, `tokio::fs`), que se pausan sin parar a nadie.
