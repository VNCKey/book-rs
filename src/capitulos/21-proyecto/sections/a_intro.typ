#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_25.typ": entra-y-sale

= Un programa completo

Los programas que has escrito hasta ahora llevan sus datos dentro del código, y al terminar lo olvidan todo. Los que usas cada día no son así: a `cargo` le dices qué hacer, `git` recuerda lo que guardaste ayer. ¿Qué le falta a tu código para ser uno de ellos?

Le falta hablar con el mundo de fuera. Un programa de terminal, o #termino("cli")[_CLI_ (_command line interface_, interfaz de línea de comandos)], recibe órdenes escritas detrás de su nombre, guarda sus datos en archivos y responde por la pantalla:

#entra-y-sale

El programa de este capítulo se llama `gastos`. Apunta lo que gastas y te dice cuánto llevas en cada cosa:

```bash
gastos agregar 12.50 comida
gastos agregar 3 transporte
gastos agregar 8.05 comida
gastos total
```

#salida("Guardado: 12.50 en comida\nGuardado: 3 en transporte\nGuardado: 8.05 en comida\ncomida: 20.55\ntransporte: 3.00")

Casi todas sus piezas ya las conoces: un struct, un vector, un mapa, `Result` y tests. Crea el proyecto:

```bash
cargo new gastos
cd gastos
```
