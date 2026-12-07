#!/usr/bin/env python3
"""Compila los ejemplos de Rust de uno o más .typ.

Uso: python3 scripts/probar-ejemplos.py src/capitulos/04-x/sections/a.typ ...
- Bloques ```rust: deben compilar, salvo los que contienen "// ERROR" (deben fallar).
- #comparar("bien", "mal"): el primero debe compilar y el segundo fallar.
- Si no hay `fn main`, el bloque se envuelve en una.
"""
import json, re, subprocess, sys, tempfile, pathlib

def literal(s, i):
    """Lee un literal "..." de Typst desde s[i]; devuelve (texto, siguiente)."""
    while s[i] in " \n\t,": i += 1
    assert s[i] == '"', "se esperaba una cadena"
    j = i + 1
    while s[j] != '"':
        j += 2 if s[j] == "\\" else 1
    return json.loads(s[i:j + 1]), j + 1

def ejemplos(texto):
    for m in re.finditer(r"```rust\n(.*?)```", texto, re.S):
        c = m.group(1)
        if c.startswith("// src/"): continue   # fragmento de varios archivos: se prueba con cargo
        yield c, "// ERROR" not in c
    for m in re.finditer(r"#comparar\(", texto):
        bien, i = literal(texto, m.end())
        mal, _ = literal(texto, i)
        yield bien, True
        yield mal, False

def compila(codigo, tmp):
    if "fn main" not in codigo:
        codigo = "fn main() {\n" + codigo + "\n}\n"
    f = tmp / "e.rs"
    f.write_text("#![allow(warnings)]\n" + codigo)
    r = subprocess.run(["rustc", "--edition", "2024", "-o", str(tmp / "e"), str(f)],
                       capture_output=True, text=True)
    return r.returncode == 0, r.stderr

def main(archivos):
    malos = total = 0
    with tempfile.TemporaryDirectory() as d:
        tmp = pathlib.Path(d)
        for a in archivos:
            for codigo, debe_compilar in ejemplos(pathlib.Path(a).read_text()):
                total += 1
                ok, err = compila(codigo, tmp)
                if ok != debe_compilar:
                    malos += 1
                    print(f"✗ {a}: {'no compila' if debe_compilar else 'compila pero debía fallar'}\n{codigo}\n{err[:400]}")
    print(f"{total - malos}/{total} ejemplos correctos")
    return 1 if malos else 0

if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
