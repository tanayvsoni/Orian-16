#!/usr/bin/env python3
"""Find how early each input group may change (hold) and how late it may become valid (setup)
before the register module stops working, at each delay corner."""
import subprocess, sys

def run(corner, **kw):
    args = ["vvp", "-n", "sim_%s.vvp" % corner, "+NCYC=2000", "+QUIET=1"] + ["+%s=%s" % (k, v) for k, v in kw.items()]
    out = subprocess.run(args, capture_output=True, text=True).stdout
    line = [l for l in out.splitlines() if l.startswith("RESULT")][-1]
    return line.endswith("PASS")

def boundary(corner, name, lo, hi, good_is_high, others=None):
    """binary search to 0.1 ns for the pass/fail boundary of parameter `name`"""
    others = others or {}
    ok = lambda v: run(corner, **{name: "%.2f" % v}, **others)
    g, b = (hi, lo) if good_is_high else (lo, hi)
    if not ok(g): return None
    if ok(b): return b
    while abs(g - b) > 0.1:
        m = (g + b) / 2
        if ok(m): g = m
        else: b = m
    return g

print("Earliest change allowed after the clock edge (hold), ns")
print("%-28s %6s %6s %6s" % ("input group", "MIN", "TYP", "MAX"))
for name, label, val in (("T_CTL_INV", "WSEL, WEN, HOLD", "T_CTL_VAL"), ("T_W_INV", "W (write data)", None), ("T_SEL_INV", "ASEL, AEN, BSEL, BEN", None)):
    row = []
    for c in ("MIN", "TYP", "MAX"):
        # keep the valid time late enough that the search only moves the earliest-change time
        row.append(boundary(c, name, 0.0, 15.0, True, {val: "25"} if val else {}))
    print("%-28s %6s %6s %6s" % (label, *["%.1f" % v if v is not None else "n/a" for v in row]))
print()
print("Latest valid time allowed after the clock edge (setup), ns")
print("%-28s %6s %6s %6s" % ("input group", "MIN", "TYP", "MAX"))
for name, label, lo, hi in (("T_CTL_VAL", "WSEL, WEN, HOLD", 20.0, 105.0), ("T_W_VAL", "W (write data)", 60.0, 105.0), ("T_SEL_VAL", "ASEL, AEN, BSEL, BEN", 60.0, 105.0)):
    row = [boundary(c, name, lo, hi, False) for c in ("MIN", "TYP", "MAX")]
    print("%-28s %6s %6s %6s" % (label, *["%.1f" % v if v is not None else "n/a" for v in row]))
print()
print("Clock skew the module tolerates with the CPU timing in the testbench, ns")
print("%-44s %6s %6s %6s" % ("", "MIN", "TYP", "MAX"))
row = [boundary(c, "SKEW", 0.0, 30.0, False) for c in ("MIN", "TYP", "MAX")]
print("%-44s %6s %6s %6s" % ("this module's clock later than the senders'", *["%.1f" % v if v is not None else "n/a" for v in row]))
row = [boundary(c, "S_LATE", 0.0, 30.0, False) for c in ("MIN", "TYP", "MAX")]
print("%-44s %6s %6s %6s" % ("senders' clock later than this module's", *["%.1f" % v if v is not None else "n/a" for v in row]))
