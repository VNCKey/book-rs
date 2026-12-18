#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_13.typ": interrogacion

== Pasar el error: el operador `?`

A veces una función recibe un error y no le toca a ella resolverlo. Entonces lo *devuelve a quien la llamó*. Se llama _propagate_ (propagar) el error.

Por ejemplo, `con_propina` llama a `repartir` y suma 1 € a cada parte. Si `repartir` falla, solo puede devolver ese mismo error:

```rust
fn con_propina(total: u32, personas: u32) -> Result<u32, String> {
    let parte = match repartir(total, personas) {
        Ok(valor) => valor,
        Err(error) => return Err(error),
    };
    Ok(parte + 1)
}
```

Esto se repite tanto que Rust tiene un atajo: el signo `?`. Esta función hace lo mismo:

```rust
fn con_propina(total: u32, personas: u32) -> Result<u32, String> {
    let parte = repartir(total, personas)?;
    Ok(parte + 1)
}
```

El `?` mira el `Result`. Si es un `Ok`, saca el valor y la función sigue. Si es un `Err`, la función termina ahí y lo devuelve:

#interrogacion

#error-comun[
  #raw("the `?` operator can only be used in a function that returns `Result` or `Option`"): usaste `?` en una función que no devuelve un `Result`, así que no tiene cómo devolver el error.
]

=== `?` también en `main`

`main` también puede devolver un `Result`, y así puedes usar `?` dentro:

```rust
fn main() -> Result<(), String> {
    let parte = repartir(90, 3)?;
    println!("Cada uno paga {}", parte);
    let otra = repartir(90, 0)?;
    println!("Cada uno paga {}", otra);
    Ok(())
}
```

#salida("Cada uno paga 30\nError: \"no hay nadie para pagar\"")

Si todo sale bien, `main` no tiene nada que devolver: por eso termina con `Ok(())`, un `Ok` con `()`, la «nada» de las funciones sin `->`. Si llega un `Err`, el programa termina ahí, muestra el error con `Error:` delante y avisa al sistema de que algo falló.

El `?` devuelve el error tal cual, así que tiene que ser del mismo tipo que el de tu función. Si son distintos, el `?` también puede convertirlo solo; para eso hacen falta los _traits_, y se ve con ellos.
