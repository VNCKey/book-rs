#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_16.typ": contrato

= Traits

La función `mayor<T: PartialOrd>` acepta cualquier tipo `T`… que se pueda comparar. Ese `PartialOrd` es un _trait_.

Un #termino("trait")[_trait_ (rasgo)] es una lista de métodos que un tipo *promete tener*. Si un tipo cumple el _trait_ `PartialOrd`, sabe compararse con `<` y `>`; si cumple `Debug`, sabe imprimirse con `{:?}`. Ya los usabas: `#[derive(Debug)]` le pide a Rust que escriba ese método por ti.

Con un _trait_, distintos tipos responden a la *misma pregunta*, cada uno a su manera. Y una función puede aceptar cualquier tipo que sepa responderla.

== Crear un trait

Un círculo y un rectángulo son tipos distintos, pero de los dos se puede saber el área. Este _trait_ lo dice:

```rust
trait Area {
    fn area(&self) -> f64;
}
```

Dentro solo va la *firma* del método, la primera línea, terminada en `;`, sin cuerpo. Es la promesa: «quien cumpla `Area` tiene un método `area` que devuelve un `f64`». El cuerpo lo escribe cada tipo.

== Cumplir un trait: `impl … for`

```rust
struct Circulo {
    radio: f64,
}

struct Rectangulo {
    ancho: f64,
    alto: f64,
}
```

`impl Area for Circulo` se lee «así cumple `Circulo` el _trait_ `Area`». Dentro va el método, ahora con su cuerpo:

```rust
impl Area for Circulo {
    fn area(&self) -> f64 {
        3.14 * self.radio * self.radio
    }
}

impl Area for Rectangulo {
    fn area(&self) -> f64 {
        self.ancho * self.alto
    }
}
```

#contrato

Desde ahora, los dos tienen el método `area`, y se llama como cualquier otro:

```rust
let circulo = Circulo { radio: 2.0 };
let rectangulo = Rectangulo { ancho: 3.0, alto: 4.0 };

println!("{} y {}", circulo.area(), rectangulo.area());
```

#salida("12.56 y 12")

#error-comun[
  #raw("not all trait items implemented, missing: `area`"): escribiste `impl Area for Circulo` pero te faltó el método `area`. Quien cumple un _trait_ tiene que cumplirlo entero.
]
