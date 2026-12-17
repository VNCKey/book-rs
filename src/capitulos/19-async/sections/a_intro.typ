#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_22.typ": concurrencia-paralelismo

= Async

Pones agua a hervir. ¿Te quedas mirando la olla hasta que hierva? No: mientras tanto cortas la cebolla. Cuando el agua está lista, vuelves a ella.

Muchos programas pasan casi todo su tiempo *esperando*: la respuesta de una página web, un archivo que se lee, un mensaje de otra computadora. Mientras esperan, el procesador no hace nada. Los hilos lo resuelven con más cocineros, pero cada hilo cuesta memoria, y un servidor que atiende a miles de personas no puede tener miles de cocineros.

La _asynchronous programming_ (programación asíncrona, o _async_) enseña a un mismo cocinero a no quedarse parado. Una función #termino("async")[_async_] puede *pausarse* mientras espera y dejar que trabaje otra. Cuando lo que esperaba está listo, sigue donde lo dejó. Así, un solo hilo atiende muchas tareas a la vez.

Tiene un precio: hacen falta piezas nuevas (un _runtime_, que verás enseguida) y los errores son más difíciles de leer. Para un programa que calcula sin esperar nada, no aporta nada.

=== Concurrencia y paralelismo

Dos palabras que se confunden mucho:

- #termino("concurrencia")[_Concurrency_] (concurrencia) es *atender* varias cosas a la vez: un cocinero que salta del agua a la cebolla y vuelve.
- #termino("paralelismo")[_Parallelism_] (paralelismo) es *hacer* varias cosas a la vez: dos cocineros, cada uno con su plato.

#concurrencia-paralelismo

_Async_ da concurrencia con un solo hilo. Los hilos pueden dar paralelismo de verdad, si el procesador tiene varios _cores_ libres. Por eso _async_ brilla cuando hay que esperar, y los hilos cuando hay que trabajar.
