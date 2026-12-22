#!/usr/bin/env python3
"""eureka-lean.zip: the project authors write proofs in, with the checker's Lean, Mathlib and EurekaLib.
   make-kit.py <lean dir with check/ and eureka_lib/> <out.zip>"""
import os, re, sys, zipfile
lean, out = sys.argv[1], sys.argv[2]
P, L = os.path.join(lean, "check"), os.path.join(lean, "eureka_lib")
tool = open(os.path.join(P, "lean-toolchain")).read().strip()
lake = open(os.path.join(P, "lakefile.toml")).read()
m = re.search(r'name = "mathlib"\ngit = "([^"]+)"\nrev = "([^"]+)"', lake)
root = f'''name = "eureka_proof"
defaultTargets = ["Proof"]

[[require]]
name = "eureka_lib"
path = "eureka_lib"

[[require]]
name = "mathlib"
git = "{m.group(1)}"
rev = "{m.group(2)}"

[[lean_lib]]
name = "Proof"

# for the checkers' comparison (`node eureka.mjs check Proof.lean --problem <id> --lean .`): it writes these two files
[[lean_lib]]
name = "Challenge"

[[lean_lib]]
name = "Solution"
'''
readme = f'''# Eureka: write a proof

The same Lean ({tool.split(":")[-1]}), Mathlib ({m.group(2)}) and EurekaLib that the checkers run.

1. Install Lean: https://lean-lang.org/install/
2. In this folder: `lake exe cache get` (downloads built Mathlib, a few GB), then `lake build eureka_lib/EurekaLib`.
3. Open a problem on Eureka, press "copy file" on the side you want to prove and paste it into `Proof.lean`.
4. Replace the `sorry` at the end with your proof. Do not change the definitions or the theorem above it.
5. `lake build`. No errors and no `sorry` warning: `Proof.lean` is the file to commit.
6. Before you commit, run what the checkers run (Node 20 or newer):
   `curl -O https://eurekadotfun.xyz/eureka.mjs && node eureka.mjs check Proof.lean --problem <id> --lean .`

You may add your own lemmas above the theorem. Not allowed: `sorry`, new axioms, `native_decide`.

EurekaLib is Formal Conjectures' library of definitions (google-deepmind/formal-conjectures, Apache-2.0, see
eureka_lib/LICENSE), unchanged except that modules which do not build with this Lean are not imported.
'''
with zipfile.ZipFile(out + ".tmp", "w", zipfile.ZIP_DEFLATED) as z:
    def add(name, text): z.writestr("eureka-lean/" + name, text)
    add("lean-toolchain", tool + "\n"); add("lakefile.toml", root); add("README.md", readme)
    add("Proof.lean", "import Mathlib\n\n-- paste a problem's file here and replace its `sorry`\n")
    for d, dirs, fs in os.walk(L):
        dirs[:] = sorted(x for x in dirs if x != ".lake")
        for f in sorted(fs):
            if f.startswith(".") or f == "lake-manifest.json": continue
            full = os.path.join(d, f); z.write(full, "eureka-lean/eureka_lib/" + os.path.relpath(full, L))
os.replace(out + ".tmp", out)
print(f"{out}: {os.path.getsize(out) // 1024} KB")
