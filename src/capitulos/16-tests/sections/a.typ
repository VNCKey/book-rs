#import "/src/config/global.typ": *
#import "/src/componentes/mod.typ": *

= Test
Un test es simplemente una función especial que verifica si una parte de tu programa funciona como debería.

En Rust es especialmente crítico porque el lenguaje busca seguridad y precisión, y los tests refuerzan esa filosofía.

Esto es clave porque Rust tiene un sistema de pruebas integrado en el lenguaje y en su herramienta oficial cargo, lo cual lo hace muy sólido para desarrollar software confiable.

Los tests en Rust son importantes porque:

- Garantizan confiabilidad evitando bugs antes de desplegar.

- Documentan comportamiento.

- Facilitan refactorizar, esto permite cambiar la implementación sin miedo, si los tests siguen pasando.

- Un bug corregido se puede convertir en un test, para que nunca vuelva a ocurrir.

Se marcan con el atributo `#[test]` y se ejecutan con el comando: #raw("cargo test", lang: "bash")

Ejemplo básico:
```rust
#[test]
fn suma_basica() {
    assert_eq!(2 + 2, 4);
}
```
Cuando corres cargo test, Rust compila tu proyecto y ejecuta automáticamente todas las funciones con #[test].

== Herramientas de test en Rust

Rust incluye macros de aserción para comprobar condiciones:

+ #raw("assert!(condición)", lang: "rust"), falla si la condición es falsa.

+ #raw("assert_eq!(a, b)", lang: "rust"), falla si a != b.

+ #raw("assert_ne!(a, b)", lang: "rust"), falla si a == b.

Ejemplo:

```rust
#[test]
fn pruebas_de_aserciones() {
    let x = 5;
    assert!(x > 0);              // OK
    assert_eq!(x + 1, 6);        // OK
    assert_ne!(x * 2, 9);        // OK
}
```

== Tipos de tests en Rust

Rust organiza las pruebas en tres categorías principales:

+ Unit tests (pruebas unitarias)

  - Verifican funciones pequeñas, en aislamiento.

  - Se suelen escribir en el mismo archivo del código, dentro de un módulo especial mod `tests`.```rust
    pub fn sumar(a: i32, b: i32) -> i32 {
        a + b
    }

    #[cfg(test)] // solo se compila en modo test
    mod tests {
        use super::*;

        #[test]
        fn test_sumar() {
            assert_eq!(sumar(2, 3), 5);
        }
    }
    ```

+ Integration tests (pruebas de integración)

  - Se colocan en la carpeta `tests/`.

  - Usan el paquete como si fuera una librería externa, probando cómo interactúan las partes juntas.

  Ejemplo (tests/integration.rs):```rust
  use mi_crate; // se importa como un crate normal

  #[test]
  fn suma_integra() {
      assert_eq!(mi_crate::sumar(2, 2), 4);
  }
  ```

+ Doc tests (tests en documentación)

  - Rust permite incluir tests directamente en la documentación.

  - Se escriben en comentarios `///` y se ejecutan con `cargo test`.```rust
    /// Suma dos números.
    ///
    /// # Ejemplo
    ///
    /// use mi_crate::sumar;
    /// assert_eq!(sumar(2, 3), 5);
    ///
    pub fn sumar(a: i32, b: i32) -> i32 {
        a + b
    }
    ```

== Tests avanzados

- Esperar un pánico```rust
  #[test]
  #[should_panic]
  fn prueba_panic() {
      panic!("esto debe fallar");
  }
  ```
- Tests con `Result`

  En vez de `assert!`, puedes devolver `Result<(), String>`:```rust
  #[test]
  fn prueba_resultado() -> Result<(), String> {
      if 2 + 2 == 4 {
          Ok(())
      } else {
          Err("Error matemático".to_string())
      }
  }
  ```

- Tests paralelos

  Por defecto, `cargo test` corre tests en paralelo,esto es más rápido.

  Si quieres forzar secuencial: #raw("cargo test -- --test-threads=1", lang: "bash")

- Filtrar tests

  Puedes correr solo algunos tests: #raw("cargo test suma", lang: "bash")

*Beneficios de hacer tests en Rust*

+ Integración nativa : No necesitas frameworks externos, cargo test ya está integrado.

+ Velocidad : Los tests se compilan a binarios rápidos, no a intérpretes.

+ Paralelismo automático : Tests corren en múltiples hilos.

+ Documentación ejecutable : Los ejemplos en la documentación son tests reales.

+ Confianza : Rust + tests = software muy seguro y confiable.
