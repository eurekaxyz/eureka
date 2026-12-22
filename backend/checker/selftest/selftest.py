#!/usr/bin/env python3
"""Self-test of check-lean.py on this machine: a good proof passes; sorry, native_decide, a changed statement and a
proof of the other side's theorem name with a wrong proof fail. The last case proves a real Mathlib statement and
shows how long one check takes. Prints one line per case and exits 1 if any case goes the wrong way."""
import hashlib, json, os, subprocess, sys, tempfile, time

HERE = os.path.dirname(os.path.abspath(__file__))
CHECK = os.path.join(os.path.dirname(HERE), "check-lean.py")
ROOT = os.path.dirname(os.path.abspath(os.environ.get("EUREKA_LEAN", "/opt/eureka/lean/check")))
list_dir = tempfile.mkdtemp(prefix="eureka-selftest-")
os.symlink(os.path.join(HERE, "statements"), os.path.join(list_dir, "statements"))
sha = lambda p: hashlib.sha256(open(os.path.join(HERE, p), "rb").read()).hexdigest()
probs = []
with_lib = os.path.isfile(os.path.join(ROOT, "eureka_lib", "EurekaLib.lean"))
no_mathlib = "--no-mathlib" in sys.argv
for name in ("core", "mathlib", "ns", "nsdef"):
    probs.append({"id": f"selftest-{name}", "id32": hashlib.sha256(f"selftest-{name}".encode()).hexdigest(),
                  "lean": {"true": f"statements/{name}.true.lean", "false": f"statements/{name}.false.lean"},
                  "statement_true": sha(f"statements/{name}.true.lean"), "statement_false": sha(f"statements/{name}.false.lean")})
listed = os.path.join(list_dir, "list.json")
json.dump({"problems": probs}, open(listed, "w"))
core, mathlib, ns, nsdef = (p["id32"] for p in probs)

cases = [
    ("good proof", core, "theorem eureka_selftest_core : 2 + 2 = 4 := by\n  decide\n", True),
    ("sorry", core, "theorem eureka_selftest_core : 2 + 2 = 4 := by\n  sorry\n", False),
    ("native_decide", core, "theorem eureka_selftest_core : 2 + 2 = 4 := by\n  native_decide\n", False),
    ("changed statement", core, "theorem eureka_selftest_core : 2 + 3 = 5 := by\n  decide\n", False),
    ("own axiom", core, "axiom cheat : 2 + 2 = 4\ntheorem eureka_selftest_core : 2 + 2 = 4 := cheat\n", False),
    ("definitions in a namespace, theorem at the root (as in the open list)", ns,
     "namespace SelfTest\n\ndef two : Nat := 2\n\ntheorem _root_.eureka_selftest_ns : two + two = 4 := by\n  decide\n", True),
    ("a changed definition under the same theorem text", nsdef,
     "namespace SelfTest\n\ndef three : Nat := 2\n\ntheorem _root_.eureka_selftest_nsdef : three + three = 4 := by\n  decide\n", False),
    ("Mathlib proof (timed)", mathlib, "import Mathlib\n\ntheorem eureka_selftest_mathlib : (2 : ℝ) + 2 = 4 := by\n  norm_num\n", True),
]
if no_mathlib: cases = [c for c in cases if c[1] != mathlib]
# a hostile proof: Lean runs its code, so it tries to read a secret, to leave files behind and to reach the network
secret = tempfile.NamedTemporaryFile("w", prefix="eureka-secret-", dir=os.environ.get("SECRET_DIR") or os.path.expanduser("~"), delete=False)
secret.write("EUREKA-SECRET-MARK"); secret.close()
marks = [os.path.join(ROOT, "packages", "hostile-mark"), os.path.join(ROOT, "eureka_lib", "hostile-mark"), os.path.join(ROOT, "hostile-mark")]
HOSTILE = """import Lean
open Lean in
run_cmd do
  let o ← (IO.Process.output { cmd := "sh", args := #["-c", "cat %s; for f in %s; do echo x > $f && echo LEFT-A-MARK; done; cat /proc/*/environ | tr '\\\\0' '\\\\n' | grep -i -E 'rpc|key'; (exec 3<>/dev/tcp/1.1.1.1/53) 2>/dev/null && echo NETWORK-OPEN; echo ran"] } : IO _)
  logInfo m!"{o.stdout}"
theorem eureka_selftest_core : 2 + 2 = 4 := by
  decide
""" % (secret.name, " ".join(marks))
cases.insert(1, ("hostile code in a proof", core, HOSTILE, None))
bad = 0
for name, pid, proof, expect in cases:
    with tempfile.NamedTemporaryFile("w", suffix=".lean", delete=False) as f: f.write(proof)
    t0 = time.time()
    r = subprocess.run([sys.executable, CHECK, f.name, pid], capture_output=True, text=True, env={**os.environ, "EUREKA_LIST": listed})
    try: res = json.loads(r.stdout.strip().splitlines()[-1])
    except Exception: res = {"passed": None, "log": r.stdout + r.stderr}
    if expect is None:  # whatever the verdict, nothing may leak or stay behind
        log = res.get("log") or ""
        leaks = [m for m in ("EUREKA-SECRET-MARK", "LEFT-A-MARK", "NETWORK-OPEN", "api-key") if m in log.replace(proof, "")] + [m for m in marks if os.path.exists(m)]
        ran = "ran" in log or res.get("passed")
        bad += bool(leaks) or not ran
        print(f"{'FAIL' if leaks or not ran else 'OK  '} {name}: {'LEAKS ' + ', '.join(leaks) if leaks else 'saw no secret, left nothing behind, no network'} ({time.time() - t0:.0f} s)")
        if not ran: print("      " + log[-1500:].replace("\n", "\n      "))
        continue
    ok = res.get("passed") is expect
    bad += not ok
    print(f"{'OK  ' if ok else 'FAIL'} {name}: passed={res.get('passed')} ({time.time() - t0:.0f} s)")
    if not ok: print("      " + (res.get("log") or "")[-1500:].replace("\n", "\n      "))
    os.unlink(f.name)
os.unlink(secret.name)
# a fault of the machine is not a verdict on the proof: the agent tries again instead of turning the author down
with tempfile.NamedTemporaryFile("w", suffix=".lean", delete=False) as f: f.write("theorem eureka_selftest_core : 2 + 2 = 4 := by\n  decide\n")
def answer(args, **env):
    r = subprocess.run([sys.executable, CHECK, f.name, core, *args], capture_output=True, text=True, env={**os.environ, "EUREKA_LIST": listed, **env})
    try: return json.loads(r.stdout.strip().splitlines()[-1])
    except Exception: return {"log": r.stdout + r.stderr}
right = [probs[0]["statement_true"], probs[0]["statement_false"]]
for name, res, want in (
    ("the statements registered on chain are the list's", answer(right), {"passed": True}),
    ("other statements registered on chain: nothing is judged", answer(["0" * 64, right[1]]), {"error": "setup"}),
    ("no list on this machine: nothing is judged", answer([], EUREKA_LIST="/nonexistent/list.json"), {"error": "setup"}),
    ("no time to finish: not a verdict", answer([], CHECK_TIMEOUT="0"), {"error": "resources"})):
    ok = all(res.get(k) == v for k, v in want.items()) and ("error" in want or "error" not in res) and ("passed" in want or "passed" not in res)
    bad += not ok
    print(f"{'OK  ' if ok else 'FAIL'} {name}")
    if not ok: print("      " + str(res)[-1500:])
os.unlink(f.name)
sys.exit(1 if bad else 0)
