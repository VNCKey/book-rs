import re, sys, math
src, out = sys.argv[1], sys.argv[2]
s = open(src).read()
grads = {}
for m in re.finditer(r'<(linearGradient|radialGradient) id="([^"]+)"([^>]*)>(.*?)</\1>', s, re.S):
    kind, gid, attrs, body = m.groups()
    a = dict(re.findall(r'(\w[\w-]*)="([^"]*)"', attrs))
    stops = []
    for st in re.finditer(r'<stop([^>]*)/>', body):
        sa = dict(re.findall(r'([\w-]+)="([^"]*)"', st.group(1)))
        c = sa['stop-color']; c = '#FFFFFF' if c == 'white' else c
        stops.append((float(sa.get('offset', 0)), c))
    grads[gid] = (kind, a, stops)

def nums(t): return [float(x) for x in re.findall(r'-?\d*\.?\d+(?:e-?\d+)?', t)]
def parse(d):
    toks = re.findall(r'[MLCHVZ]|[^MLCHVZ]+', d)
    segs, cur, start, i = [], None, None, 0
    while i < len(toks):
        c = toks[i]; arg = nums(toks[i+1]) if i+1 < len(toks) and toks[i+1] not in 'MLCHVZ' else []
        i += 2 if arg or (i+1 < len(toks) and toks[i+1] not in 'MLCHVZ') else 1
        if c == 'M': cur = start = (arg[0], arg[1])
        elif c == 'L':
            for k in range(0, len(arg), 2): segs.append(('l', cur, (arg[k], arg[k+1]))); cur = (arg[k], arg[k+1])
        elif c == 'H': n = (arg[-1], cur[1]); segs.append(('l', cur, n)); cur = n
        elif c == 'V': n = (cur[0], arg[-1]); segs.append(('l', cur, n)); cur = n
        elif c == 'C':
            for k in range(0, len(arg), 6):
                c1, c2, e = (arg[k], arg[k+1]), (arg[k+2], arg[k+3]), (arg[k+4], arg[k+5])
                segs.append(('c', cur, e, c1, c2)); cur = e
        elif c == 'Z':
            if cur != start: segs.append(('l', cur, start))
            cur = start
    return segs

def bbox(segs):
    xs, ys = [], []
    for sg in segs:
        for p in sg[1:]: xs.append(p[0]); ys.append(p[1])
    return min(xs), min(ys), max(xs), max(ys)

def lerp_color(stops, t):
    if t <= stops[0][0]: return stops[0][1]
    if t >= stops[-1][0]: return stops[-1][1]
    for (o1, c1), (o2, c2) in zip(stops, stops[1:]):
        if o1 <= t <= o2:
            f = (t - o1) / (o2 - o1) if o2 > o1 else 0
            h = lambda c: [int(c[i:i+2], 16) for i in (1, 3, 5)]
            a, b = h(c1), h(c2)
            return '#%02X%02X%02X' % tuple(round(a[j] + (b[j]-a[j])*f) for j in range(3))

def linear(gid, bb):
    _, a, stops = grads[gid]
    x1, y1, x2, y2 = (float(a[k]) for k in ('x1', 'y1', 'x2', 'y2'))
    dx, dy = x2 - x1, y2 - y1; L = math.hypot(dx, dy); ux, uy = dx / L, dy / L
    # Typst mide el degradado sobre la caja del dibujo: proyectar sus esquinas
    corners = [(bb[0], bb[1]), (bb[2], bb[1]), (bb[0], bb[3]), (bb[2], bb[3])]
    pr = [(cx - x1) * ux + (cy - y1) * uy for cx, cy in corners]
    p0, p1 = min(pr), max(pr)
    ts = sorted(set([0.0, 1.0] + [min(max((o * L - p0) / (p1 - p0), 0), 1) for o, _ in stops]))
    st = ', '.join('(rgb("%s"), %.1f%%)' % (lerp_color(stops, (p0 + t * (p1 - p0)) / L), t * 100) for t in ts)
    ang = math.degrees(math.atan2(dy, dx))
    return 'gradient.linear(%s, angle: %.1fdeg)' % (st, ang)

def radial(gid):
    _, a, stops = grads[gid]
    return 'gradient.radial(%s)' % ', '.join('(rgb("%s"), %.0f%%)' % (c, o * 100) for o, c in stops)

def paint(v, bb):
    m = re.match(r'url\(#(.+)\)', v)
    if not m: return 'rgb("%s")' % v
    return linear(m.group(1), bb) if grads[m.group(1)][0] == 'linearGradient' else radial(m.group(1))

P = lambda p: '(%.2f, %.2f)' % (p[0], -p[1])
lines = ['// Logo VNC dibujado con cetz (generado desde src/assets/logo.svg con scripts/svg2cetz.py).',
         '// `logo-vnc(ancho: 3cm)` lo dibuja; `letras: false` lo deja sin «VNC».',
         '#import "@preview/cetz:0.3.4": canvas, draw', '',
         '#let logo-vnc(ancho: 3cm, letras: true) = {',
         '  let u = ancho / 215',
         '  canvas(length: u, {', '    import draw: *']
for m in re.finditer(r'<(path|circle)([^>]*)/>', s):
    tag, attrs = m.groups()
    d = re.search(r' d="([^"]+)"', attrs)
    a = dict(re.findall(r'([\w-]+)="([^"]*)"', re.sub(r' d="[^"]+"', '', attrs)))
    if tag == 'path':
        segs = parse(d.group(1)); bb = bbox(segs)
    else:
        cx, cy, r = float(a['cx']), float(a['cy']), float(a['r']); bb = (cx-r, cy-r, cx+r, cy+r)
    fill = paint(a['fill'], bb) if a.get('fill', 'none') != 'none' else 'none'
    if 'stroke' in a:
        col = paint(a['stroke'], bb)
        if 'stroke-opacity' in a: col = '%s.transparentize(%d%%)' % (col, round((1 - float(a['stroke-opacity'])) * 100))
        stroke = '(paint: %s, thickness: %s * u)' % (col, a.get('stroke-width', '1'))
    else: stroke = 'none'
    letra = tag == 'path' and bb[1] > 260
    pre = '    if letras { ' if letra else '    '
    post = ' }' if letra else ''
    if tag == 'circle':
        lines.append('%scircle(%s, radius: %.3f, fill: %s, stroke: %s)%s' % (pre, P((cx, cy)), r, fill, stroke, post))
        continue
    body = []
    for sg in segs:
        if sg[0] == 'l': body.append('line(%s, %s)' % (P(sg[1]), P(sg[2])))
        else: body.append('bezier(%s, %s, %s, %s)' % (P(sg[1]), P(sg[2]), P(sg[3]), P(sg[4])))
    lines.append('%smerge-path(close: true, fill: %s, stroke: %s, {%s})%s' % (pre, fill, stroke, '; '.join(body), post))
lines += ['  })', '}', '']
open(out, 'w').write('\n'.join(lines))
