#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

= Seguridad de Memoria en Rust

La seguridad de memoria de Rust garantiza que un programa nunca acceda a memoria inválida ni cometa errores peligrosos al manejar recursos. En lenguajes como C y C++, esta responsabilidad recae por completo en el programador, lo que abre la puerta a vulnerabilidades como desbordamientos de búfer, use-after-free, double free o data races.

Rust elimina estos problemas desde su diseño.

Mediante tres conceptos fundamentales ownership, borrowing y lifetimes, el compilador verifica en tiempo de compilación que:

- Cada dato tiene exactamente un único propietario.

- Solo puede existir una referencia mutable, o múltiples referencias inmutables, pero nunca ambas al mismo tiempo.

- Ninguna referencia puede sobrevivir al dato al que apunta.

Y todo esto se valida estáticamente, sin garbage collector y sin costo adicional en tiempo de ejecución.

Este enfoque permite escribir software de sistemas drivers, motores de renderizado, servidores altamente concurrentes o firmware con un nivel de seguridad similar al de lenguajes de alto nivel, pero manteniendo el rendimiento y el control fino característicos de C/C++.

Por ello Rust se ha convertido en la opción preferida para proyectos donde la fiabilidad es crítica: desde partes del kernel de Android y componentes del navegador Firefox, hasta sistemas embebidos, blockchain y aplicaciones WebAssembly.

===== Stack & Heap

Rust divide la memoria en dos grandes regiones: *stack* y *heap*.

Comprender su diferencia es esencial para entender ownership, borrowing y por qué Rust evita errores como use-after-free, double free, dangling pointers, o data races sin necesidad de un garbage collector.

+ Stack

  Funciona como una torre de platos:

  - El último que entra es el primero que sale (LIFO).

  - Añadir o quitar datos es extremadamente rápido.

  - No se busca espacio: el compilador sabe exactamente cuántos bytes ocupa cada variable.

  El stack almacena:

  - Tipos primitivos: i32, u8, bool, f64, char

  - Referencias: &T, &mut T

  - Metadatos de estructuras "dinámicas" (como String o Vec)

  - Variables locales y parámetros de funciones

  ```rust
  fn main() {
      let x: i32 = 10;   // Se guarda en el stack porque es de tamaño fijo
      let y: f64 = 3.14; // También en el stack
  }
  ```
  ```bash
    Stack (función main)                      Heap
  ----------------------------------------    ------------------
  Dirección de memoria   Valor     Tipo       (vacío)
  0x0010                  10       i32 (x)
  0x0018                 3.14      f64 (y)
  ----------------------------------------    ------------------
  ```
  Cuando termina main():

  - Rust libera todo el stack automáticamente.

  - No se necesita heap para este código.

  *Funciones y el stack*

  Cada vez que llamas una función, Rust crea un stack frame para ella:

  - parámetros

  - variables locales

  - direcciones de retorno

  Ejemplo:
  ```rust
  fn suma(a: i32, b: i32) -> i32 {
      let resultado = a + b; // Todo está en el stack
      resultado
  }
  ```
  Cuando suma termina, su stack frame completo desaparece.
+ Heap

  El heap se usa para datos cuyo tamaño no es conocido en tiempo de compilación o que puede crecer dinámicamente.

  Cuando un valor necesita espacio dinámico, Rust:

  - Solicita una región libre en el heap.

  - Obtiene una dirección (puntero).

  - Guarda ese puntero (más metadatos) en el stack.

  Analogía del restaurante:

  Pides una mesa para un grupo. El anfitrión busca una libre y te da un número de mesa (puntero).
  El número se guarda contigo (stack), pero la mesa real está en el comedor (heap).

  Ejemplo con String:

  ```rust
  fn main() {
      let s: String = String::from("Hola");
      println!("{}", s);
  }
  ```
  El String almacena:

  - En el stack:

    - un puntero (ptr)

    - la longitud (len)

    - la capacidad (cap)

  - En el heap:

    - los bytes reales: "Hola"

  ```bash
  Stack (main)                            Heap
  ------------------------------------    -----------------------------
  Variable   Contenido                    Dirección     Datos reales
  s.ptr      0xABCD                       0xABCD        "Hola"
  s.len      4
  s.cap      4
  ------------------------------------    -----------------------------
  ```

¿Qué pasa al terminar main()?

Rust ejecuta automáticamente el método drop de String:

- Libera la memoria en el heap exactamente una vez.

- Elimina el stack frame completo.

- Garantiza que ninguna referencia siga apuntando a memoria inválida.
```bash
Stack (main - liberado)         Heap
---------------------------     ---------------------------
s → (inaccesible)               (vacío)
---------------------------     ---------------------------
```

#figure(
  table(
    columns: (1fr, 1fr, 1fr),
    align: (left, left, left),
    [Tipo], [Ejemplo], [Descripción],
    [i8, i16, i32, i64, i128, isize], [let x: i32 = 5;], [Enteros con tamaño fijo.],
    [u8, u16, u32, u64, u128, usize], [let y: u64 = 42;], [Enteros sin signo (solo positivos).],
    [f32, f64], [let pi: f64 = 3.14;], [Números de punto flotante.],
    [bool], [let activo = true;], [Valor lógico (true o false).],
    [char], [let letra = 'A';], [Caracter Unicode (4 bytes).],
    [Tuplas de tamaño fijo], [let t = (1, 2.0, true);], [Todos los elementos tienen tamaño fijo.],
    [Arreglos de tamaño fijo], [let arr = [1, 2, 3];], [Longitud conocida en tiempo de compilación.],
    [Referencias (&T, &mut T)], [let r = &x;], [Guardan solo una dirección de memoria.],
    [Structs con campos fijos],
    [struct Punto {x: i32, y: i32}],
    [Se almacenan en stack si todos los campos son de tamaño conocido.],
  ),
  caption: [Tipos en el Stack],
  supplement: [Tabla],
)

#figure(
  table(
    columns: (1fr, 1fr, 1fr),
    align: (left, left, left),
    [Tipo], [Ejemplo], [Descripción],
    [String], [String::from("Hola")], [Texto dinámico; contenido en el heap.],
    [`Vec<T>`], [vec![1, 2, 3]], [Arreglo dinámico cuyo contenido vive en el heap.],
    [`Box<T>`], [Box::new(10)], [Guarda datos explícitamente en el heap.],
    [`HashMap<K, V>`], [HashMap::new()], [Mapa de clave–valor almacenado en el heap.],
    [HashSet<T>], [HashSet::new()], [Conjunto sin elementos duplicados.],
    [`Rc<T> / Arc<T>`], [Rc::new(String::from("x"))], [Punteros con conteo de referencias; datos compartidos en heap.],
    [`Cow<'a, T>`], [Cow::from("texto")], [Copia en escritura: usa stack o heap según se modifique.],
  ),
  caption: [Tipos en el Heap],
  supplement: [Tabla],
)

== Ownership

Ownership en Rust es un conjunto de reglas que determinan quién es el dueño de un valor en memoria.

Estas reglas permiten que Rust garantice seguridad de memoria en tiempo de compilación, sin garbage collector.

Reglas del Ownership

- Cada valor en Rust tiene un único propietario "owner".

- Solo puede existir un propietario a la vez.

- Cuando el propietario sale de su scope, el valor se destruye automáticamente "drop".

Esto asegura que nunca haya dos dueños del mismo dato en el heap.

Ejemplo básico:

```rust
let s1 = String::from("hello");
let s2 = s1.clone();
```
Aquí, clone() duplica el contenido del heap, creando dos Strings totalmente independientes.

clone() es costoso porque copia cada byte.

```rust
let s1 = String::from("hello");
let s2 = s1;
```

Esto no copia el heap, solo mueve "transfiere" los metadatos del stack. Rust marca s1 como inválido después del move. Si intentas usar s1:

```rust
error[E0382]: borrow of moved value: `s1`
```

#a-fondo[
Este comportamiento se llama move semantics.
  Rust mueve la propiedad (puntero, len, cap) sin copiar el heap, evitando costos innecesarios y garantizando seguridad.
]

===== ¿Qué hace realmente let s2 = s1;?

```bash
Antes del movimiento              Después del movimiento
=====================            =========================

Stack                             Stack
----------------------           --------------------------
s1.ptr → 0x1234                  (s1 inválido)
s1.len = 5                       s2.ptr → 0x1234
s1.cap = 5                       s2.len = 5
                                 s2.cap = 5
----------------------           --------------------------

Heap                             Heap
----------------------           --------------------------
0x1234 → "hello"                 0x1234 → "hello"
----------------------           --------------------------
```

- No copia los datos del heap.

- Solo mueve los metadatos del stack.

- Después del movimiento, s1 queda marcado como “invalidado” para evitar dos dueños del mismo heap.

#a-fondo[
Imagina que s1 es el dueño de una casa *"heap"*.

  Cuando haces `let s2 = s1;`, le entregas las llaves a s2.

  Desde ese momento, *"s1"* ya no puede entrar a la casa porque el compilador se lo prohíbe.
]

===== Move: Transferencia de Ownership

En Rust, la mayoría de los tipos no se copian automáticamente.
Al asignarlos o pasarlos a funciones, ocurre un move:

- El ownership se transfiere.

- El valor original queda inválido.

- Se evita la doble liberación de memoria.

```rust
fn main() {
    let s1 = String::from("hola");  // "s1" es el owner inicial de "hola"

    let s2 = s1;  // Move: ownership pasa a "s2" y "s1" ya no es válido

    // println!("{}", s1);  // ¡Error en compilación! "use of moved value: `s1`"

    println!("{}", s2);  // Ok: s2 imprime "hola"

}  // s2 sale de scope: "hola" se libera automáticamente
```

Qué pasa en *move*:

- Transferencia: *"s2"* hereda el puntero, longitud y capacidad de *"s1"*.
- "s1" queda inutilizable y Rust te obliga a no usar s1, ya que previene double free.
- El heap no se copia, solo se mueve el puntero.

```bash
Stack (s1)        |   Stack (s1 - inválido)   |  Stack (s2)
----------------- |   -----------------       |  -----------------
ptr → 0x1234      |   (ya no accesible)       |  ptr → 0x1234
len = 5           |                           |  len = 5
cap = 5           |                           |  cap = 5
                  |                           |
Heap              |                           |  Heap
----------------- |                           |  -----------------
"hello"           |                           |  "hello"
----------------- |                           |  -----------------
```
===== Tipos Copy

Algunos tipos implementan el trait Copy, por lo que no se mueven, se copian:

- El valor original sigue siendo válido.

- No hay invalidación.

- No hay ownership estricto.

Ejemplo:

```rust
fn main() {
    let x = 5;
    let y = x;   // Se copia, no se mueve
    println!("x = {}, y = {}", x, y); // Ok
}
```

¿Por qué estos tipos se copian?

- Son pequeños.

- Tienen tamaño fijo.

- Viven completamente en el stack.

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #text(14pt)[Tipos que implementan Copy]

    - Enteros: i32, u8, …

    - Flotantes: f32, f64

    - bool

    - char

    - Tuplas que contengan solo tipos Copy

      - (i32, bool) es Copy

      - (i32, String) NO es Copy
  ],
  [
    #text(14pt)[Tipos que NO pueden ser Copy]

    Todo tipo que tenga datos en el heap:

    - String

    - `Vec<T>`

    - `HashMap<K, V>`

    - `Box<T>`

    - `Rc<T>, Arc<T>`
  ],
)

== References & Borrowing

En Rust, cada variable es dueña de los datos que contiene. Controla su tiempo de vida y libera la memoria al salir del scope.

Sin embargo, muchas veces queremos acceder a un valor sin apropiarnos de él.

Ahí entran las referencias.

Una referencia &T permite acceder temporalmente a un valor sin moverlo ni copiarlo.

Es un puntero seguro que no toma ownership.

```rust
fn main() {
    let name = String::from("Rust");

    let ref_name = &name; // referencia inmutable

    println!("El nombre es: {}", ref_name);
}
```

Aquí:

- *`name`* es el dueño del texto "Rust".

- *`ref_name`* referencia temporal que solo observa el dato.

- Como no movimos la propiedad, todavía podemos usar "`name`".

#text(
  16pt,
  [Borrowing],
)

Crear una referencia se llama borrowing "préstamo".

Cuando haces &x, le dices al compilador:

“Solo quiero usar este valor un momento; sigue siendo de otro.”

Rust permite dos tipos de préstamo:

- Préstamo inmutable: &T puedes leer, pero no modificar.

- Préstamo mutable: &mut T puedes leer y modificar, pero con restricciones especiales.

Préstamo inmutable vs mutable

===== Préstamo inmutable vs mutable

```rust
let mut numero = 10;

let r1 = &numero;   // referencia inmutable
```

r1 puede leer el valor, pero no modificarlo.

```rust
let mut numero = 10;

let r1 = &numero;   // referencia inmutable
```

r2 puede modificar el valor: ahora numero vale 15.

===== Reglas del Borrowing

Las reglas del borrowing son el corazón de la seguridad de memoria en Rust.

+ Puedes tener múltiples referencias inmutables &T

  ```rust
  let x = 10;
  let r1 = &x;
  let r2 = &x;
  ```
+ No puedes mezclar referencias mutables e inmutables activas
  ```rust
  let mut x = 10;

  let r1 = &x;
  let r2 = &mut x; // ERROR
  ```

+ Solo puede existir una referencia mutable a la vez
  ```rust
  let mut x = 10;

  let r1 = &mut x;
  let r2 = &mut x; // ERROR
  ```Rust no permite dos referencias mutables simultáneas.
```rust
let mut x = 10;

{
    let r1 = &mut x;
    *r1 += 5;
} // r1 muere aquí

let r2 = &mut x;
*r2 += 10;
```

===== Desreferenciación y el fin de un préstamo mutable

Cuando trabajamos con referencias mutables en Rust, a veces verás el operador "`*`" delante de una referencia. Este operador se llama desreferenciación y sirve para acceder al valor real al que apunta una referencia.

Por ejemplo:

```rust
let mut x = 10;

let r1 = &mut x;  // r1 apunta a x

*r1 += 1;         // desreferenciamos r1 y modificamos a x
```

En este caso:

- r1 es una referencia mutable &mut i32

- `*`r1 significa “el valor al que apunta r1”

- `*`r1 += 1 incrementa directamente el valor de x

El operador `*` solo se necesita cuando quieres modificar el valor.

===== Finalización automática de un préstamo mutable

Considera este código:
```rust
fn main() {
    let mut x = 10;

    let r1 = &mut x;
    *r1 += 1;
    println!("{}", r1); // r1 deja de usarse aquí

    let r2 = &mut x;
    *r2 += 2;
    println!("{}", r2);
}
```

A primera vista, podría parecer que esto debería dar error porque:

- No puede haber dos referencias mutables activas sobre el mismo valor.

- Aun así el código compila sin problemas.

Rust detecta automáticamente cuándo dejas de usar una referencia

- r1 se usa por última vez en el println!(…)

- Después de esa línea, ya no vuelves a usar r1

- Por lo tanto, Rust considera ese préstamo mutable como terminado en ese punto

- Esto permite crear una nueva referencia mutable: r2

===== Resumen conceptual

- Ownership:

  “¿Quién es el dueño del valor?”

- Move:

  “Te paso el valor y dejo de tenerlo.”

- Referencia (&):

  “Te presto el valor, pero sigue siendo mío.”

- eferencia mutable (&mut):

  “Te presto el valor para que lo modifiques, pero nadie más puede usarlo mientras tanto.”

== Lifetimes

Un lifetime “tiempo de vida” describe qué tan larga es la vida de una referencia, es decir, durante cuánto tiempo esa referencia es válida en memoria.

Rust no tiene garbage collector.
Por eso, necesita asegurarse en tiempo de compilación de que:

Ninguna referencia pueda seguir existiendo cuando el dato original ya fue destruido.

Este análisis lo hace el "borrow checker", usando lifetimes.

Ejemplo de referencia que queda apuntando a memoria destruida:
```rust
fn main() {
    let r;

    {
        let x = 10;
        r = &x;   // r apunta a x
    } // x se destruye aquí

    println!("{}", r); // ERROR: r apunta a un valor que ya no existe
}
```
Rust lo rechaza:

- El valor x vive solo dentro del bloque interno.

- La referencia r intenta sobrevivir más allá de x.

- El compilador detecta el desbalance de tiempos de vida y lo prohíbe.

Esto evita los famosos dangling pointers, muy comunes en C/C++.

Ejemplo correcto: la referencia vive menos que el valor original:

```rust
fn main() {
    let x = 10;
    let r = &x; // r apunta a x, y ambos viven en este mismo scope

    println!("{}", r); // válido
}
```

Aquí:

- x vive durante toda la función.

- r está dentro del mismo ámbito.

- La referencia nunca supera la vida del valor original.
