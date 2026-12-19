#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_20.typ": orden-drop

== `Drop`: el momento de borrar <pat-raii>

Cuando un dueño termina, Rust borra su valor. Casi siempre pasa en silencio, pero puedes verlo: si un tipo cumple el _trait_ #termino("drop")[`Drop`] (soltar), Rust llama a su método `drop` *justo antes* de borrarlo. Dentro va lo que quieras hacer al final:

```rust
struct Puerta(String);

impl Drop for Puerta {
    fn drop(&mut self) {
        println!("Se cierra la puerta de {}", self.0);
    }
}
```

En este `main` nadie cierra nada:

```rust
fn main() {
    let _cocina = Puerta(String::from("la cocina"));
    let _sala = Puerta(String::from("la sala"));
    println!("Dentro de casa");
}
```

#salida("Dentro de casa\nSe cierra la puerta de la sala\nSe cierra la puerta de la cocina")

El `_` delante del nombre le dice a Rust que no vas a leer esa variable, y así no avisa. Las dos puertas se cierran solas al llegar a la última llave de `main`, y *en orden inverso*: la última en abrirse es la primera en cerrarse.

#orden-drop

Con esto se hace algo más que liberar memoria. Un archivo abierto se cierra en su `drop`, y lo mismo una conexión a internet. No hay que acordarse de cerrarlos, aunque la función termine antes de tiempo por un `?`. Es un patrón de diseño, y se llama #termino("raii")[_RAII_]: lo que abres va unido a un dueño, y se cierra cuando el dueño termina.

=== Soltar antes de tiempo

Si quieres cerrar una puerta ya, sin esperar al final, usa la función `drop`:

```rust
let cocina = Puerta(String::from("la cocina"));
drop(cocina);
println!("Sigo en casa");
```

#salida("Se cierra la puerta de la cocina\nSigo en casa")

No tiene truco: `drop` recibe el valor y se convierte en su dueña. Como termina enseguida, el valor se borra ahí. Después ya no puedes usar `cocina`, igual que con cualquier valor que has movido.

#error-comun[
  #raw("explicit use of destructor method"): escribiste `cocina.drop()`. Ese método solo lo llama Rust, para que nada se borre dos veces. La función es `drop(cocina)`.
]
