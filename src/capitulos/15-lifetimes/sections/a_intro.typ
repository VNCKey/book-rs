#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_18.typ": colgante

= Lifetimes

Cada variable vive un tiempo: desde la línea donde se crea hasta la `}` que cierra su bloque, donde se borra. Ese trozo del programa es su #termino("lifetime")[_lifetime_ (tiempo de vida)].

Un préstamo (`&`) tiene su propia vida, y Rust exige una regla: *un préstamo no puede vivir más que su dueño*. Si pudiera, apuntaría a un sitio de la memoria que ya se borró, y leería basura.

== Un préstamo que vive demasiado

`r` toma prestado `x`, pero `x` se borra en la `}`, y después se usa `r`:

#colgante

Rust no compila esto:

#error-comun[
  #raw("`x` does not live long enough") (`x` no vive lo suficiente). El mensaje marca las tres líneas clave: dónde se presta (#raw("borrowed value")), dónde se borra (#raw("`x` dropped here while still borrowed")) y dónde se usa después (#raw("borrow later used here")).
]

La solución es que el dueño viva más: crear `x` fuera de las llaves, o usar `r` dentro de ellas.

Quien hace esta comprobación es una parte del compilador, el _borrow checker_ (comprobador de préstamos). Compara las vidas de todas las variables antes de que el programa funcione. Casi siempre lo hace solo, sin que escribas nada.
