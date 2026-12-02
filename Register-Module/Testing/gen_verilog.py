#!/usr/bin/env python3
"""Turn the KiCad netlist of the register module into a Verilog netlist of chip models.
The simulation therefore tests the wiring that is actually in the schematic."""
import sys, os, re, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sexp

NET, OUTDIR = sys.argv[1], sys.argv[2]
t = sexp.parse(open(NET).read())
comps, nets = {}, {}
for sec in t:
    if isinstance(sec, list) and sec[0] == "components":
        for c in sec[1:]:
            d = {x[0]: x for x in c[1:] if isinstance(x, list)}
            comps[d["ref"][1].strip('"')] = d["value"][1].strip('"')
    if isinstance(sec, list) and sec[0] == "nets":
        for n in sec[1:]:
            name = [x for x in n if isinstance(x, list) and x[0] == "name"][0][1].strip('"')
            for x in n:
                if isinstance(x, list) and x[0] == "node":
                    d = {y[0]: y[1].strip('"') for y in x[1:]}
                    nets.setdefault(name, []).append((d["ref"], d["pin"]))
pin_net = {(r, p): n for n, lst in nets.items() for (r, p) in lst}


def vname(n):
    if n in ("VCC", "GND"):
        return n
    s = n.lstrip("/").replace("#", "_n")
    s = re.sub(r"[^A-Za-z0-9_]", "_", s)
    return s if re.match(r"[A-Za-z_]", s) else "n_" + s


MODEL = {"74AC377SC": ("ac377", 20), "MC74AC245DWG": ("ac245", 20), "74AC138SC": ("ac138", 16)}
ports, internal = [], set()
for n, lst in nets.items():
    if n in ("VCC", "GND"):
        continue
    refs = {r for r, _ in lst}
    if any(r.startswith("J") for r in refs):
        ports.append(n)
    elif any(r.startswith("U") for r in refs):
        internal.add(n)
INPUTS = [p for p in ports if not re.match(r"/[AB]\d+$", p)]
OUTPUTS = [p for p in ports if re.match(r"/[AB]\d+$", p)]
key = lambda s: [int(x) if x.isdigit() else x for x in re.split(r"(\d+)", s)]
INPUTS.sort(key=key); OUTPUTS.sort(key=key)

L = ['`include "ac_timing.vh"',
     "// Generated from the KiCad netlist by gen_verilog.py. Do not edit by hand.",
     "module register_module (",
     ",\n".join(["  input  " + vname(p) for p in INPUTS] + ["  inout  " + vname(p) for p in OUTPUTS]),
     ");",
     "  supply1 VCC;", "  supply0 GND;"]
for n in sorted(internal, key=key):
    L.append("  wire %s;" % vname(n))
stats = []
natkey = lambda r: (r[0], int(r[1:]))
for ref in sorted(comps, key=natkey):
    val = comps[ref]
    if val in MODEL:
        mod, npin = MODEL[val]
        conns = []
        for p in range(1, npin + 1):
            n = pin_net.get((ref, str(p)))
            assert n is not None, (ref, p)
            conns.append(".p%d(%s)" % (p, vname(n)))
        # buffers that drive the A or B bus see a heavy load
        drives_bus = mod == "ac245" and any(re.match(r"/[AB]\d+$", pin_net[(ref, str(p))]) for p in range(11, 19))
        par = " #(.LOAD(`BUS_LOAD_EXTRA))" if drives_bus else ""
        L.append("  %s%s %s (%s);" % (mod, par, ref, ", ".join(conns)))
        if mod == "ac377":
            stats.append(ref)
    elif val == "33R":
        a, b = pin_net[(ref, "1")], pin_net[(ref, "2")]
        src, dst = (a, b) if "CKB" in a else (b, a)
        assert "CKB" in src and "CK" in dst
        L.append("  assign #(`T_RSERIES) %s = %s;   // %s, 33R series resistor" % (vname(dst), vname(src), ref))
    elif val == "10k":
        a, b = pin_net[(ref, "1")], pin_net[(ref, "2")]
        assert b == "GND", (ref, b)
        L.append("  pulldown (%s);   // %s, 10k" % (vname(a), ref))
    elif val in ("1k", "680", "100nF", "10uF", "LTA-1000HR") or ref.startswith("J"):
        pass
    else:
        raise SystemExit("unhandled part %s %s" % (ref, val))
L.append("endmodule")
open(os.path.join(OUTDIR, "register_module.v"), "w").write("\n".join(L) + "\n")

# testbench helpers: port hookup and statistics collection
hook = []
for p in INPUTS + OUTPUTS:
    v = vname(p)
    m = re.match(r"([A-Za-z]+?)(\d+)$", v)
    if m and m.group(1) in ("W", "A", "B", "WSEL", "ASEL", "BSEL"):
        hook.append(".%s(%s[%s])" % (v, m.group(1).lower(), m.group(2)))
    else:
        hook.append(".%s(%s)" % (v, v.lower()))
H = ["register_module uut (" + ", ".join(hook) + ");", "task collect; begin",
     "  n_viol = 0; min_su_d = 1e9; min_h_d = 1e9; min_su_e = 1e9; min_h_e = 1e9;"]
for r in stats:
    H.append("  n_viol = n_viol + uut.%s.n_viol;" % r)
    for s in ("min_su_d", "min_h_d", "min_su_e", "min_h_e"):
        H.append("  if (uut.%s.%s < %s) %s = uut.%s.%s;" % (r, s, s, s, r, s))
H.append("end endtask")
open(os.path.join(OUTDIR, "tb_hookup.vh"), "w").write("\n".join(H) + "\n")
cnt = collections.Counter(MODEL[v][0] for v in comps.values() if v in MODEL)
print("ports in:", len(INPUTS), "out:", len(OUTPUTS), "internal nets:", len(internal), "chips:", dict(cnt))
