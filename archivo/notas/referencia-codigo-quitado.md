# Bloques quitados de la Referencia rápida (dic. 2026)

El autor no quiere bloques de código ni de terminal en la Referencia rápida. Estos ejemplos quedaron resumidos en una frase; aquí el código, por si va a un capítulo.

```rust
// Lo que escribe #[derive(PartialEq)] por ti
struct Punto { x: i32, y: i32 }
impl PartialEq for Punto {
    fn eq(&self, otro: &Self) -> bool {
        self.x == otro.x && self.y == otro.y
    }
}
```

```rust
macro_rules! cuadrado {
    ($x:expr) => { $x * $x };
}
fn main() { println!("{}", cuadrado!(5)); } // 25
```

Backtrace (ahora en la tabla de errores): `RUST_BACKTRACE=1 cargo run` (Linux y macOS), `$env:RUST_BACKTRACE=1; cargo run` (Windows).
