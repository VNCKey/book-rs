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

El `?` devuelve el error tal cual, así que tiene que ser del mismo tipo que el de tu función. Si son distintos, el `?` también puede convertirlo solo; para eso hacen falta los _traits_, y se ve con ellos.
