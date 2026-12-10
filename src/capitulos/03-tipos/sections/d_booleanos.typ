#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_06.typ": tablas-verdad

== Verdadero o falso: `bool`

Un `bool` (de _boolean_, booleano) solo tiene dos valores posibles: `true` (verdadero) o `false` (falso). Es como un interruptor: encendido o apagado. Sirve para que tu programa tome decisiones, como verás en el próximo capítulo.

```rust
let es_mayor_de_edad = true;
let lloviendo: bool = false;
let aprobado = 7 > 5;        // la comparación da true
```

=== Comparar

Las comparaciones siempre dan un `bool`:

#figure(
  table(
    columns: (auto, 1fr, auto, auto),
    [Operador], [Pregunta], [Ejemplo], [Resultado],
    [`==`], [¿Son iguales?], [```rs 5 == 5```], [`true`],
    [`!=`], [¿Son distintos?], [```rs 5 != 3```], [`true`],
    [`<`], [¿Es menor?], [```rs 3 < 5```], [`true`],
    [`>`], [¿Es mayor?], [```rs 3 > 5```], [`false`],
    [`<=`], [¿Es menor o igual?], [```rs 5 <= 5```], [`true`],
    [`>=`], [¿Es mayor o igual?], [```rs 4 >= 5```], [`false`],
  ),
  caption: [Operadores de comparación.],
  supplement: [Tabla],
)

Ojo con el `=`: uno solo *guarda* un valor (`let x = 5`); dos *comparan* (`x == 5`).

=== Combinar: `!`, `&&` y `||`

Con tres operadores puedes darle la vuelta a un `bool` o juntar dos:

#tablas-verdad

```rust
let lloviendo = false;
let puedo_salir = !lloviendo;                         // true (al revés)

let edad = 25;
let tiene_licencia = true;
let puede_conducir = edad >= 18 && tiene_licencia;    // true (las dos)

let es_fin_de_semana = false;
let es_feriado = true;
let puede_descansar = es_fin_de_semana || es_feriado; // true (basta una)
```

#error-comun[
  `comparison operators cannot be chained`: `10 < edad < 20` no vale. Une dos comparaciones: `edad > 10 && edad < 20`.
]

Rust deja de mirar en cuanto conoce la respuesta: en `false && …` ya sabe que el resultado es `false`, así que no revisa lo de la derecha. A eso se le llama _short-circuit_ (cortocircuito).

Cuando mezcles varios, usa paréntesis aunque no hagan falta: `(a && b) || c` se lee mucho mejor que `a && b || c`. El orden exacto de los operadores está en la #ver-referencia(<ref-booleanos>).
