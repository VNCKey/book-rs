# Extrae la referencia de funciones desde los comentarios /// de typst-library.
import sys, pathlib, re
src, out = map(pathlib.Path, sys.argv[1:])
out.mkdir(parents=True)
mods = {}
for f in sorted((src / "crates/typst-library/src").rglob("*.rs")):
    rel = f.relative_to(src / "crates/typst-library/src")
    buf, doc, attr = [], False, 0
    for line in f.read_text().splitlines():
        t = line.strip()
        if t.startswith("///"):
            buf.append(t[4:]); doc = True
        elif attr or t.startswith("#["):
            attr += t.count("[") - t.count("]")
            if doc or re.match(r"#\[(elem|func|ty|scope)\b", t): buf.append("    " + t)
        elif doc:
            buf += ["    " + t, ""]; doc = False
    if buf:
        mod = rel.parts[0].removesuffix(".rs")
        mods.setdefault(mod, []).append(f"\n## {rel}\n\n" + "\n".join(buf))
for m, parts in mods.items():
    (out / f"{m}.md").write_text(f"# Referencia: {m}\n" + "\n".join(parts) + "\n")
