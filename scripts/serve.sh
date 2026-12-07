#!/usr/bin/env bash
# Visor web: compila el libro, lo sirve en http://localhost:8080/viewer.html
# y lo recompila al guardar. Funciona en Linux y macOS.
set -euo pipefail
export PATH="$HOME/.cargo/bin:$PATH"

export TYPST_FONT_PATHS="${TYPST_FONT_PATHS:-fonts/fonts}"
PORT="${PORT:-8080}"   # otro puerto: PORT=8081 just

mkdir -p output
typst compile --root . main.typ output/libro.pdf

# Servidor (también visible desde otros equipos de tu red)
python3 -m http.server "$PORT" --bind 0.0.0.0 --directory output >/dev/null 2>&1 &
SERVIDOR=$!
trap 'kill "$SERVIDOR" 2>/dev/null || true' EXIT INT TERM
sleep 1
if ! kill -0 "$SERVIDOR" 2>/dev/null; then
    echo "No se pudo abrir el puerto $PORT (¿ya está en uso?). Prueba con otro: PORT=8081 just" >&2
    exit 1
fi

URL="http://localhost:$PORT/viewer.html"
echo ""
echo "============================================"
echo "  Libro en: $URL"
echo "  (desde otro equipo de tu red: http://<IP-de-este-equipo>:$PORT/viewer.html)"
echo "  Ctrl+C para detener"
echo "============================================"
echo ""

# Abrir el navegador: xdg-open en Linux, open en macOS
if command -v xdg-open >/dev/null 2>&1; then
    xdg-open "$URL" >/dev/null 2>&1 || true
elif command -v open >/dev/null 2>&1; then
    open "$URL" >/dev/null 2>&1 || true
fi

# Recompilar al guardar (viewer.html recarga el PDF solo)
typst watch --root . main.typ output/libro.pdf
