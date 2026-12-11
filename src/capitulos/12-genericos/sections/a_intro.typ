#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_15.typ": hueco

= Genéricos

Esta función recibe dos números enteros y los devuelve cambiados de orden. ¿Y si quieres hacer lo mismo con dos decimales?

```rust
fn intercambiar_enteros(a: i32, b: i32) -> (i32, i32) {
    (b, a)
}

fn intercambiar_decimales(a: f64, b: f64) -> (f64, f64) {
    (b, a)
}
```

Las dos funciones son iguales: solo cambia el tipo. Y harían falta más, para `char`, para `bool`… Copiar código así es fácil, pero si un día cambias una, tienes que acordarte de cambiar todas.

Los #termino("generico")[_generics_ (genéricos)] lo resuelven: escribes el código *una vez*, con un hueco en lugar del tipo, y sirve para todos.

== Funciones genéricas

```rust
fn intercambiar<T>(a: T, b: T) -> (T, T) {
    (b, a)
}
```

`<T>`, justo después del nombre, anuncia el hueco: «esta función usa un tipo que llamaré `T`». Después, `T` va donde antes iba `i32`. El nombre `T` (de _type_, tipo) es una costumbre; puede ser cualquier otro.

Al llamar a la función, Rust mira los valores que le pasas y rellena el hueco:

#hueco

```rust
println!("{:?}", intercambiar(1, 2));
println!("{:?}", intercambiar('a', 'b'));
```

#salida("(2, 1)\n('b', 'a')")

Todos los `T` son el *mismo* tipo. `intercambiar(1, 2.5)` no compila: el `1` dice que `T` es un entero, y el `2.5` es un decimal.

#error-comun[
  #raw("mismatched types") con #raw("expected integer, found floating-point number"): pasaste valores de dos tipos donde la función pide el mismo `T`. Si de verdad son distintos, usa dos huecos: `fn par<T, U>(a: T, b: U)`.
]
