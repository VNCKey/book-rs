# Diviértete con Rust 🦀

> **[LEER PRIMERO: Nuestra Visión y Misión (Enfoque TDAH/Neurodivergente)](./docs/VISION.md)**

Un libro sobre programación en Rust, escrito en [Typst](https://typst.app/).


## Requisitos

- **Rust + Cargo**: [rustup.rs](https://rustup.rs/)
- **Typst**: `cargo install --locked typst-cli`
- **Just**: `cargo install just`
- **entr**: necesario para `just` (visor web)
- **Zathura** (opcional): para `just zathura`
- **Zed** (opcional, recomendado): [zed.dev](https://zed.dev/)

## Inicio rápido

```bash
git clone https://github.com/VNCKey/book-rs.git
cd book-rs
just
```

Abre **http://localhost:8080/** en tu navegador.

## Comandos

| Comando | Descripción |
|---------|-------------|
| `just` | Compila + sirve en http://localhost:8080 + auto-refresh |
| `just build` | Solo compilar a `output/libro.pdf` |
| `just clean` | Limpiar PDFs generados |

## Workflow

1. Ejecuta `just` - abre el visor en el navegador
2. Edita archivos `.typ` en tu editor
3. Guarda (`Ctrl+S`) - el navegador se actualiza automáticamente
4. ¡Escribe!

## Estructura

```
book-rs/
├── main.typ          # Entrada del libro
├── justfile          # Comandos (just)
├── src/
│   ├── config/       # Estilo global
│   ├── portada/      # Portada y sus dibujos
│   ├── preliminares/ # Créditos, dedicatoria, prefacio...
│   ├── capitulos/    # Un directorio por capítulo
│   ├── final/        # Sobre la portada y sobre el autor
│   └── assets/       # Imágenes
├── archivo/          # Material antiguo (no se publica)
├── docs/             # Visión, plan y documentación de Typst
└── output/libro.pdf  # PDF compilado
```

## Editor recomendado

[Zed](https://zed.dev/) tiene soporte nativo para Typst con auto-compile:

1. Instala la extensión "typst" (`Ctrl+Shift+X`)
2. Configura en `settings.json`:

```json
{
  "lsp": {
    "tinymist": {
      "settings": {
        "exportPdf": "onSave"
      }
    }
  }
}
```
