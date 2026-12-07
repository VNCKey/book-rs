export TYPST_FONT_PATHS := "fonts/fonts"
# Incluye ~/.cargo/bin por si Typst se instaló con cargo y no está en el PATH
export PATH := home_directory() / ".cargo" / "bin" + ":" + env("PATH")

# Visor web con recarga automática (http://localhost:8080/viewer.html)
default:
    ./scripts/serve.sh

# Solo compilar a output/libro.pdf
build:
    mkdir -p output
    typst compile --root . main.typ output/libro.pdf

# Abrir el PDF y recompilar al guardar.
# Sin argumento usa el visor predeterminado del sistema; también: `just view zathura`, `just view sioyek`, `just view skim`.
view visor="":
    mkdir -p output
    typst watch --root . main.typ output/libro.pdf --open {{visor}}

# Atajo para Zathura (Linux)
zathura: (view "zathura")

# Servir output/ en http://localhost:8080 sin recompilar
serve:
    python3 -m http.server "${PORT:-8080}" --directory output

# Borrar los PDF generados
clean:
    rm -f output/*.pdf
