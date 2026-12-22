#!/usr/bin/env python3
"""EurekaLib.lean: imports Mathlib and every library module that builds and does not clash with it. Run as eureka.
   make-root.py <eureka_lib dir> <Lake project dir>
A module may build on its own and still repeat a name that this Mathlib already has (the library was written for an
older one). Mathlib's version wins: the module, and whatever imports it, is left out, and the root is built again."""
import os, re, subprocess, sys

L, P = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2])
TOP = "FormalConjecturesForMathlib"


def quoted(mod):
    return ".".join(p if re.match(r"[A-Za-z_]", p) else f"«{p}»" for p in mod.split("."))


mods, deps = set(), {}
for d, dirs, fs in os.walk(os.path.join(L, TOP)):
    for f in fs:
        if not f.endswith(".lean"): continue
        rel = os.path.relpath(os.path.join(d, f), L)[:-5]; m = rel.replace(os.sep, ".")
        text = open(os.path.join(d, f), encoding="utf-8").read()
        deps[m] = {x.replace("«", "").replace("»", "") for x in re.findall(r"^\s*(?:public\s+)?(?:meta\s+)?import\s+(?:all\s+)?(" + TOP + r"\.\S+)", text, re.M)}
        if os.path.isfile(os.path.join(L, ".lake", "build", "lib", "lean", rel + ".olean")): mods.add(m)
total, built, dropped = len(deps), len(mods), []


def drop(m):
    out, todo = set(), [m]
    while todo:
        x = todo.pop()
        if x in out: continue
        out.add(x); todo += [y for y in deps if x in deps[y]]
    out &= mods; mods.difference_update(out)
    return sorted(out)


for turn in range(total + 1):
    with open(os.path.join(L, "EurekaLib.lean"), "w", encoding="utf-8") as f:
        f.write("module\n\npublic import Mathlib\n" + "".join(f"public import {quoted(m)}\n" for m in sorted(mods)))
    r = subprocess.run(["lake", "build", "EurekaLib"], cwd=P, capture_output=True, text=True); log = r.stdout + r.stderr
    if r.returncode == 0: break
    m = re.search(r"import (\S+) failed, environment already contains '([^']+)' from (\S+)", log)
    pair = [x.replace("«", "").replace("»", "").rstrip(".,;") for x in (m.group(1), m.group(3))] if m else []
    bad = next((x for x in pair if x in mods), None)
    if not bad: print(log[-2500:]); print("!!! EurekaLib fails for a reason this script does not know"); sys.exit(1)
    gone = drop(bad); dropped += gone
    print(f"{m.group(2)} is in Mathlib already: left out {', '.join(x[len(TOP) + 1:] for x in gone)}", flush=True)
else: sys.exit("!!! EurekaLib does not settle")
print(f"library: {built} of {total} modules build, {len(dropped)} repeat Mathlib, {len(mods)} are in")
if not mods: sys.exit("!!! no module is in")
