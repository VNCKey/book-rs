#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *
#import "/src/figuras/capitulo_12.typ": estados

= Enums y Patrones

Un #termino("enum")[_enum_] (de _enumeration_, enumeración) es un *tipo de dato que creas tú* con una *lista de opciones*. Cada valor de ese tipo es *una sola* de ellas.

Por ejemplo, el pedido que haces en una tienda está pendiente, enviado o entregado. Nunca está en dos estados a la vez:

#estados

Se parece a un struct en que el tipo lo inventas tú. La diferencia: un struct tiene *todos* sus campos; un enum es *una* de sus opciones.
