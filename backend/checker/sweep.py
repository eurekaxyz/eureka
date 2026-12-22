#!/usr/bin/env python3
"""Drops problems that prove themselves (run on the server as root, after check-list.py).

    sweep.py [catalog/list dir] [list-check.json] [weak.json]

An open problem whose Lean statement falls to a standard tactic in seconds is not that problem: the formal statement
is empty, wrong or already a library lemma, and a coin for it would be worth nothing. For every problem that builds,
both sides are tried with a few automatic tactics, each on its own with a small budget. What falls goes to weak.json
with the side and the tactic; catalog/tools/list.mjs leaves it out. Resumes like check-list.py (by file sha).
"""
import concurrent.futures as cf, importlib.util, json, os, re, shutil, subprocess, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("check_list", os.path.join(HERE, "check-list.py"))
argv, sys.argv = sys.argv, sys.argv[:2]
cl = importlib.util.module_from_spec(spec); spec.loader.exec_module(cl)
sys.argv = argv
LIST = cl.LIST
RES = sys.argv[2] if len(sys.argv) > 2 else cl.RES
WEAK = sys.argv[3] if len(sys.argv) > 3 else f"{cl.E}/list-weak.json"
PROJECT = os.environ.get("EUREKA_LEAN", cl.PROJECT)
TMP = "/tmp/eureka-sweep"
JOBS = int(os.environ.get("JOBS", "5"))
# {D}: the definitions made in the problem's own file, unfolded (mistakes hide there). BOTH sides, then the false side only.
TACTICS = os.environ.get("TACTICS", "exact?|intros; decide|intros; simp_all{D}|intros; norm_num{D} at *|intros; omega|aesop|grind{D}").split("|")
REFUTE = [f"intro h; have h0 := h {n}; first | (simp{{D}} at h0; done) | exact absurd h0 (by decide)" for n in ("0", "1", "2", "0 0", "1 1")]
BUDGET = {"exact?": 100000}


def source(p):
    """the statement files with their theorems replaced by one attempt per side and tactic; returns text and line ranges"""
    texts = [open(os.path.join(LIST, p["lean"][s]), encoding="utf-8").read() for s in ("true", "false")]
    out, where = "", []
    for side, t, name in zip(("true", "false"), texts, (p["theorem_true"], p["theorem_false"])):
        at = t.rindex(f"theorem _root_.{name}")
        if not re.search(r":=\s*by\s+sorry\s*$", t): raise ValueError("unexpected ending")
        body = re.sub(r":=\s*by\s+sorry\s*$", "", t[at:]).rstrip()
        # the lines that belong to the theorem (doc comment, `open … in`) stay in front of each attempt, without the doc
        head = t[:at]; doc = head.rfind("/--"); head = head[:doc] if doc >= 0 and head[doc:].rstrip().endswith("-/") else head
        lines = head.rstrip("\n").split("\n"); pre = []
        while lines and (not lines[-1].strip() or re.match(r"(open|set_option|omit|include)\b.*\sin\s*$", lines[-1])):
            l = lines.pop()
            if l.strip(): pre.insert(0, l)
        if side == "true": out = "\n".join(lines) + "\n\n"
        defs = re.findall(r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:noncomputable|protected|private)\s+)*(?:def|abbrev)\s+([^\s:({\[⦃]+)", "\n".join(lines), re.M)
        fill = f" [{', '.join(dict.fromkeys(defs))}]" if defs else ""
        for tac in TACTICS + (REFUTE if side == "false" else []):
            tac = tac.replace("{D}", fill)
            start = out.count("\n") + 1
            attempt = body.replace(f"theorem _root_.{name}", "example", 1)  # an example adds nothing for later attempts to find
            out += "\n".join([f"set_option maxHeartbeats {BUDGET.get(tac, 40000)} in", *pre, attempt + f" := by\n  {tac}", "", ""])
            where.append((side, tac, start, out.count("\n")))
    return out, where


def prepare(p):
    """read before the first attempt: the daily comparison may take files away while the sweep runs for hours"""
    try: return p, *source(p), cl.digest(p), None
    except Exception as e: return p, None, None, None, f"setup: {e}"


def attempt(job):
    """never raises: one broken problem must not cost the results of the others"""
    p = job[0]
    try: return tried(*job)
    except Exception as e: return p["id"], {"weak": None, "error": f"{type(e).__name__}: {e}", "sha": job[3]}


def tried(p, text, where, sha, err):
    if err: return p["id"], {"weak": None, "error": err, "sha": sha}
    path = os.path.join(TMP, p["id"] + ".lean")
    open(path, "w", encoding="utf-8").write(text); shutil.chown(path, "eureka", "eureka")
    t0 = time.time()
    try:
        r = subprocess.run(["runuser", "-u", "eureka", "--", "env", *os.environ.get("LEAN_ENV", cl.ENV).split(), "bash", "-c",
                            f"cd {PROJECT} && timeout 600 lake env lean --json '{path}'"], capture_output=True, text=True, timeout=700)
        done = r.returncode in (0, 1)
    except subprocess.TimeoutExpired: r, done = None, False
    if not done: return p["id"], {"weak": None, "error": "timed out", "sha": sha, "seconds": round(time.time() - t0)}
    msgs = [json.loads(l) for l in r.stdout.splitlines() if l.startswith("{")]
    first = where[0][2]
    if any(m["severity"] == "error" and m["pos"]["line"] < first for m in msgs):
        return p["id"], {"weak": None, "error": "the definitions do not build", "sha": sha}
    fell = []
    for side, tac, a, b in where:
        if not any(a <= m["pos"]["line"] <= b and (m["severity"] == "error" or "sorry" in m.get("data", "")) for m in msgs): fell.append([side, tac])
    return p["id"], {"weak": fell or False, "sha": sha, "seconds": round(time.time() - t0)}


def main():
    built = json.load(open(RES))
    probs = [p for p in json.load(open(os.path.join(LIST, "problems.json")))["problems"] if built.get(p["id"], {}).get("ok")]
    left_out = os.path.join(LIST, "..", "exclude.json")  # not on the site anyway
    skip = json.load(open(left_out))["problems"] if os.path.exists(left_out) else {}
    probs = [p for p in probs if p["id"] not in skip]
    old = json.load(open(WEAK)) if os.path.exists(WEAK) else {}
    res = {p["id"]: old[p["id"]] for p in probs if p["id"] in old and old[p["id"]].get("weak") is not None and old[p["id"]].get("sha") == cl.digest(p)}
    todo = [p for p in probs if p["id"] not in res]
    jobs = [prepare(p) for p in todo]
    os.makedirs(TMP, exist_ok=True); shutil.chown(TMP, "eureka", "eureka")
    print(f"sweep: {len(probs)} problems, {len(res)} already done, {len(todo)} to go, {JOBS} at a time", flush=True)
    t0, n = time.time(), 0
    def save():
        json.dump(res, open(WEAK + ".tmp", "w"), indent=0); os.replace(WEAK + ".tmp", WEAK)
    with cf.ThreadPoolExecutor(JOBS) as ex:
        for f in cf.as_completed([ex.submit(attempt, j) for j in jobs]):
            pid, r = f.result(); res[pid] = r; n += 1
            if r["weak"]: print(f"  weak: {pid} ({', '.join(s + ' ← ' + t for s, t in r['weak'][:3])})", flush=True)
            save()
            if n % 20 == 0 or n == len(todo):
                left = (time.time() - t0) / n * (len(todo) - n)
                print(f"sweep {len(res)}/{len(probs)}, weak {sum(1 for v in res.values() if v['weak'])}, ~{left / 60:.0f} min left", flush=True)
    save()
    print(f"=== sweep finished: weak {sum(1 for v in res.values() if v['weak'])}, not checked {sum(1 for v in res.values() if v['weak'] is None)}", flush=True)


if __name__ == "__main__":
    main()
