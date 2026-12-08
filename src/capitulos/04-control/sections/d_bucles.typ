#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_07.typ": tres-bucles, rangos, saltar-y-parar

== Repetir: los bucles

Un _bucle_ repite un bloque de código. Cada repetición se llama _vuelta_. Rust tiene tres:

#tres-bucles

=== `loop`: repetir hasta que digas basta

`loop` repite su bloque sin fin. Para salir, usa `break`:

```rust
let mut contador = 0;

loop {
    contador += 1;
    println!("Vuelta {}", contador);
    if contador == 3 {
        break;          // sale del bucle
    }
}
```

#salida("Vuelta 1\nVuelta 2\nVuelta 3")

Si olvidas el `break`, el programa no termina nunca. Para pararlo, pulsa #raw("Ctrl + C") en la terminal.

`break` también puede devolver un valor, igual que `if`. Aquí el bucle duplica `n` hasta pasar de 100 y devuelve el resultado:

```rust
let mut n = 1;
let resultado = loop {
    n = n * 2;
    if n > 100 {
        break n;        // sale y devuelve n
    }
};
println!("{}", resultado);  // 128
```

=== `while`: repetir mientras se cumpla algo

`while` hace una pregunta *antes de cada vuelta*. Mientras dé `true`, repite; cuando dé `false`, para:

```rust
let mut cuenta = 3;

while cuenta > 0 {
    println!("{}...", cuenta);
    cuenta -= 1;        // sin esto, cuenta nunca llega a 0
}
println!("¡Despegue!");
```

#salida("3...\n2...\n1...\n¡Despegue!")

Algo dentro del bucle tiene que cambiar la respuesta; si no, la pregunta da `true` para siempre y el bucle no acaba.

=== `for`: una vuelta por cada valor

`for` es el bucle que más usarás. Recorre una lista de valores y da una vuelta por cada uno. La lista puede ser un _rango_ de números:

```rust
for i in 0..5 {
    print!("{} ", i);   // 0 1 2 3 4
}
```

#rangos

O un array, como los del capítulo anterior:

```rust
let notas = [7, 9, 10, 8];

for nota in notas {
    println!("Nota: {}", nota);
}
```

#salida("Nota: 7\nNota: 9\nNota: 10\nNota: 8")

En cada vuelta, `nota` vale el siguiente valor del array. No hace falta llevar la cuenta de la posición, y por eso es imposible salirse del array: `for` sabe dónde termina.

Si además quieres la posición, `.iter().enumerate()` te da en cada vuelta una tupla `(posición, valor)`:

```rust
for (i, nota) in notas.iter().enumerate() {
    println!("{}: {}", i, nota);    // 0: 7, 1: 9…
}
```

==== Sumar y buscar el máximo

Un uso muy común de `for`: recorrer valores y acumular algo.

```rust
let notas = [7, 9, 10, 8];
let mut suma = 0;
let mut maxima = notas[0];

for nota in notas {
    suma += nota;
    if nota > maxima {
        maxima = nota;
    }
}

println!("Suma: {}, máxima: {}", suma, maxima);
```

#salida("Suma: 34, máxima: 10")

=== Saltar o parar: `continue` y `break`

En cualquier bucle, `continue` salta el resto de la vuelta y pasa a la siguiente; `break` sale del bucle del todo:

```rust
for n in 1..=6 {
    if n % 2 == 0 {
        continue;       // los pares se saltan
    }
    print!("{} ", n);   // 1 3 5
}
```

```rust
for n in 1..=6 {
    if n == 4 {
        break;          // en el 4 se acaba
    }
    print!("{} ", n);   // 1 2 3
}
```

#saltar-y-parar

=== Bucles dentro de bucles

Un bucle puede ir dentro de otro. Por cada vuelta del de fuera, el de dentro da todas las suyas, como las filas y columnas de una tabla:

```rust
for fila in 1..=3 {
    for columna in 1..=3 {
        print!("{:3}", fila * columna);
    }
    println!();         // salto de línea al acabar cada fila
}
```

#salida("  1  2  3\n  2  4  6\n  3  6  9")

Un `break` solo sale del bucle en el que está. Para salir de los dos a la vez, ponle un nombre al de fuera (empieza con `'`) y úsalo en el `break`:

```rust
'fuera: for fila in 1..=3 {
    for columna in 1..=3 {
        if fila * columna == 4 {
            println!("Encontrado en ({}, {})", fila, columna);
            break 'fuera;   // sale de los dos bucles
        }
    }
}
```

#salida("Encontrado en (2, 2)")

=== ¿Cuál uso?

- *`for`* casi siempre: para recorrer un rango o un array.
- *`while`* cuando no sabes cuántas vueltas habrá, pero sí cuándo parar.
- *`loop`* cuando la forma de salir está en medio del bloque, o cuando quieres devolver un valor con `break`.

Recorrer un array con `while` y una posición (`notas[i]`, con `i += 1`) también funciona, pero es fácil equivocarse y salirse. `for` lo hace por ti, sin ese riesgo.

Más formas de recorrer (al revés, de dos en dos…) están en la #ver-referencia(<ref-control>).

#pruebalo[
  Escribe un programa que imprima la tabla de multiplicar del 7 (del `7 x 1` al `7 x 10`) con un `for`. Después, cambia el programa para que se pare al llegar a un resultado mayor que 50.
]

#ya-sabes[
  `if` y `else` deciden entre caminos, y `match` entre muchos casos, sin dejarse ninguno. Para repetir: `loop` hasta un `break`, `while` mientras se cumpla una condición y `for` para recorrer rangos (`0..5`, `1..=5`) y arrays. `continue` salta una vuelta y `break` sale del bucle. `if`, `match` y `loop` también pueden dar un valor.
]
