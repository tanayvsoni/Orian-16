#!/usr/bin/env python3
"""Draw a timing picture of a few clock cycles from the simulation's VCD file."""
import sys, re
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

vcd, out, t0, t1 = sys.argv[1], sys.argv[2], float(sys.argv[3]), float(sys.argv[4])
WANT = [("tb.clka", "CLKA, CLKB"), ("tb.asel", "ASEL (next step)"),
        ("tb.aen", "AEN (next step)"), ("tb.a", "A bus"), ("tb.wsel", "WSEL"), ("tb.wen", "WEN"),
        ("tb.hold", "HOLD"), ("tb.w", "W (write data)"), ("tb.b", "B bus")]
scope, ids, width = [], {}, {}
vals = {}
t = 0.0
tscale = 1e-3   # 1ps -> ns
with open(vcd) as f:
    header = True
    for line in f:
        line = line.strip()
        if header:
            if line.startswith("$scope"):
                scope.append(line.split()[2])
            elif line.startswith("$upscope"):
                scope.pop()
            elif line.startswith("$var"):
                p = line.split()
                name = ".".join(scope + [p[4]])
                for w, _ in WANT:
                    if name == w:
                        ids.setdefault(p[3], []).append(w); width[w] = int(p[2]); vals[w] = []
            elif line.startswith("$enddefinitions"):
                header = False
            continue
        if not line:
            continue
        if line[0] == "#":
            t = int(line[1:]) * tscale
        elif line[0] in "01xz":
            for w in ids.get(line[1:], []):
                vals[w].append((t, line[0]))
        elif line[0] == "b":
            v, i = line[1:].split()
            for w in ids.get(i, []):
                vals[w].append((t, v))

def fmt(v, w):
    if set(v) <= {"z"}: return "off"
    if "x" in v or "z" in v: return "?"
    return "%0*X" % ((w + 3) // 4, int(v, 2)) if w > 3 else str(int(v, 2))

rows = [(w, lab) for w, lab in WANT if w in vals]
fig, ax = plt.subplots(figsize=(13, 0.62 * len(rows) + 1.0))
for r, (w, lab) in enumerate(rows):
    y = len(rows) - 1 - r
    ev = vals[w]
    segs = []
    for k, (tt, v) in enumerate(ev):
        te = ev[k + 1][0] if k + 1 < len(ev) else t1
        if te <= t0 or tt >= t1: continue
        segs.append((max(tt, t0), min(te, t1), v))
    for (a, b, v) in segs:
        if width[w] == 1:
            if v == "1":   ax.plot([a, b], [y + 0.7, y + 0.7], color="#1f4e8c", lw=1.4)
            elif v == "0": ax.plot([a, b], [y + 0.1, y + 0.1], color="#1f4e8c", lw=1.4)
            else:          ax.fill_between([a, b], y + 0.1, y + 0.7, color="#d9d9d9", lw=0)
        else:
            unknown = ("x" in v) or (("z" in v) and not set(v) <= {"z"})
            off = set(v) <= {"z"}
            if off:
                ax.plot([a, b], [y + 0.4, y + 0.4], color="#888888", lw=1.0, ls=":")
            else:
                ax.fill_between([a, b], y + 0.1, y + 0.7, color="#d9d9d9" if unknown else "#dbe8f7", lw=0)
                ax.plot([a, b], [y + 0.1, y + 0.1], color="#1f4e8c", lw=1.0)
                ax.plot([a, b], [y + 0.7, y + 0.7], color="#1f4e8c", lw=1.0)
            if b - a > 14:
                ax.text((a + b) / 2, y + 0.4, fmt(v, width[w]), ha="center", va="center", fontsize=8)
    if width[w] == 1:
        for (a, b, v), (a2, b2, v2) in zip(segs, segs[1:]):
            if v in "01" and v2 in "01" and v != v2:
                ax.plot([b, b], [y + 0.1, y + 0.7], color="#1f4e8c", lw=1.4)
    else:
        for (a, b, v) in segs[:-1]:
            ax.plot([b, b], [y + 0.1, y + 0.7], color="#1f4e8c", lw=0.8)
    ax.text(t0 - 4, y + 0.4, lab, ha="right", va="center", fontsize=9)
k = int(t0 // 100) + 1
while k * 100 <= t1:
    x = k * 100
    if x >= t0: ax.axvline(x, color="#c0392b", lw=0.6, ls="--", zorder=0)
    k += 1
ax.set_xlim(t0, t1); ax.set_ylim(-0.2, len(rows))
ax.set_yticks([]); ax.set_xlabel("time, ns   (dashed lines: rising clock edge; grey: value not yet valid)")
for s in ("left", "right", "top"): ax.spines[s].set_visible(False)
plt.subplots_adjust(left=0.16, right=0.99, top=0.97, bottom=0.14)
fig.savefig(out, dpi=130)
print("wrote", out)
