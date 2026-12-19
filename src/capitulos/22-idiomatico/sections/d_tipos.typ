#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_23.typ": estados-puerta, tabla-patrones

== Patrones idiomáticos de Rust

Estos se apoyan en la propiedad y en los tipos, lo que hace distinto a Rust. Algunos vienen de otros lenguajes, pero aquí el compilador los vigila:

#tabla-patrones(
  ([_Newtype_], [Que dos datos no se confundan], [`Metros(f64)`], <pat-newtype>),
  ([_RAII_], [Que lo que abres se cierre solo], [`Drop`], <pat-raii>),
  ([_Parse, don't validate_], [Comprobar un dato una sola vez], [`TryFrom`, campos privados], <pat-edad>),
  ([_Typestate_], [Que no se pueda saltar un paso], [Un tipo para cada estado], <pat-typestate>),
)

Todos buscan lo mismo. Un error se puede encontrar al ejecutar, al probar o al compilar; lo mejor es que ni siquiera se pueda escribir.

=== Un enum en vez de un `bool`

#mejor(
  "pedir(\"pizza\", true, false);",
  "pedir(\n    \"pizza\",\n    Tamaño::Grande,\n    Envio::ACasa,\n);",
)

En la primera hay que ir a buscar qué era cada `bool`, y si los cambias de orden, compila igual. Con enums se lee solo, y al revés no compila.

=== Comprobar una sola vez <pat-edad>

Si una edad viaja por el programa como `u32`, cada función tiene que preguntarse si vale 200. Con un tipo que solo se puede crear bien, la pregunta se hace una vez, en la entrada:

```rust
mod edades {
    pub struct Edad(u32);

    impl Edad {
        pub fn new(numero: u32) -> Result<Edad, String> {
            if numero > 150 {
                return Err(format!("{numero} años es imposible"));
            }
            Ok(Edad(numero))
        }
    }
}
```

El número de dentro no lleva `pub`. Fuera del módulo, `Edad(200)` no compila, y `new` es la única puerta. Una función que recibe una `Edad` ya no comprueba nada: *si existe, es válida*. Es lo que hace `TryFrom`, más una puerta cerrada: no se puede crear de otra manera.

=== _Typestate_: el estado es el tipo <pat-typestate>

Una puerta cerrada no se puede cruzar. Con un campo `abierta: bool`, alguien olvidará mirarlo. ¿Y si cerrada y abierta fueran *dos tipos*?

```rust
struct PuertaCerrada;
struct PuertaAbierta;

impl PuertaCerrada {
    fn abrir(self) -> PuertaAbierta {
        PuertaAbierta
    }
}
```

```rust
impl PuertaAbierta {
    fn cruzar(&self) {
        println!("Pasas al otro lado");
    }
    fn cerrar(self) -> PuertaCerrada {
        PuertaCerrada
    }
}
```

#estados-puerta

`cruzar` solo existe en `PuertaAbierta`. Y como `abrir` recibe `self`, se queda la puerta cerrada: ya no puedes usarla, solo la abierta que te devuelve.

#comparar(
  "let puerta = PuertaCerrada;\nlet puerta = puerta.abrir();\npuerta.cruzar();",
  "let puerta = PuertaCerrada;\n\npuerta.cruzar();",
)

El segundo da #raw("no method named `cruzar` found for struct `PuertaCerrada`"). Este patrón se llama #termino("typestate")[_typestate_ (estado en el tipo)]. Sirve para todo lo que va por pasos: una conexión que hay que abrir antes de enviar, un pago que hay que aprobar antes de cobrar. No cuesta nada al ejecutar, porque todo se comprueba al compilar. El precio está en el código: más tipos que escribir. Úsalo cuando saltarse un paso sea grave.
