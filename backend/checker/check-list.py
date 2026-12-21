#!/usr/bin/env python3
"""Builds every statement of the open list against the checker's Lean and Mathlib (run on the server as root).

    check-list.py [catalog/list dir] [results.json]

For each problem it compiles one file: the true statement file followed by the false file's theorem (the two files are
identical up to their last theorem, so this checks both at once). A problem passes when Lean exits 0, reports no error
and exactly two `sorry` warnings. Runs JOBS files at a time (default 4) as the user eureka, 300 s each, and resumes:
a problem that built and whose files have not changed since is not built again; failed ones are tried again.
"""
import concurrent.futures as cf, hashlib, json, os, re, shutil, subprocess, sys, time

E = "/opt/eureka"
LIST = sys.argv[1] if len(sys.argv) > 1 else f"{E}/src/catalog/list"
RES = sys.argv[2] if len(sys.argv) > 2 else f"{E}/list-check.json"
PROJECT = f"{E}/lean/check"
TMP = "/tmp/eureka-list"
JOBS = int(os.environ.get("JOBS", "4"))
ENV = f"HOME={E}/home PATH={E}/home/.elan/bin:/usr/bin:/bin"


def combined(p):
    t = open(os.path.join(LIST, p["lean"]["true"]), encoding="utf-8").read()
    f = open(os.path.join(LIST, p["lean"]["false"]), encoding="utf-8").read()
    i = 0
    while i < min(len(t), len(f)) and t[i] == f[i]: i += 1
    i = t.rfind("\n", 0, i) + 1  # back to the start of the line where they differ
    while True:  # an `open … in` line above belongs to each theorem: repeat it for the second one
        j = t.rfind("\n", 0, max(0, i - 1)) + 1
        if i > 0 and re.match(r"(open|set_option|omit|include)\b.*\sin\s*$", t[j:i]): i = j
        else: break
    head = t[:i]
    if not f.startswith(head): raise ValueError("the two files do not share a head")
    return t + "\n" + f[i:]


def digest(p):
    try: return hashlib.sha256(combined(p).encode()).hexdigest()
    except Exception: return None


def build(p):
    path = os.path.join(TMP, p["id"] + ".lean")
    try:
        open(path, "w", encoding="utf-8").write(combined(p))
    except Exception as e:
        return p["id"], {"ok": False, "why": f"setup: {e}", "sha": None}
    shutil.chown(path, "eureka", "eureka")
    t0 = time.time()
    try:
        r = subprocess.run(["runuser", "-u", "eureka", "--", "env", *ENV.split(), "bash", "-c",
                            f"cd {PROJECT} && timeout 300 lake env lean '{path}'"], capture_output=True, text=True, timeout=400)
        code, log = r.returncode, r.stdout + r.stderr
    except subprocess.TimeoutExpired:
        code, log = -1, "timed out"
    errors = [l for l in log.splitlines() if re.search(r":\d+:\d+: error", l) or l.startswith("error")]
    sorries = len(re.findall(r"declaration uses ['`]sorry['`]", log))  # Lean 4.37 quotes it with backticks
    ok = code == 0 and not errors and sorries == 2
    why = "" if ok else (errors[0][-300:] if errors else f"exit {code}, sorry warnings {sorries}: {log.strip()[-300:]}")
    return p["id"], {"ok": ok, "why": why, "seconds": round(time.time() - t0), "sha": digest(p)}


def current(res_file, out_file):
    """keep only the results whose statement files have not changed since they were built"""
    probs = {p["id"]: p for p in json.load(open(os.path.join(LIST, "problems.json")))["problems"]}
    res = json.load(open(res_file))
    keep = {k: v for k, v in res.items() if k in probs and v.get("sha") == digest(probs[k])}
    json.dump(keep, open(out_file, "w"), indent=0)
    print(f"build results: {sum(1 for v in keep.values() if v['ok'])} build, {len(probs) - len(keep)} not built yet")


def main():
    probs = json.load(open(os.path.join(LIST, "problems.json")))["problems"]
    old = json.load(open(RES)) if os.path.exists(RES) else {}
    ids = {p["id"] for p in probs}
    res = {k: v for k, v in old.items() if k in ids}
    todo = [p for p in probs if not (p["id"] in res and res[p["id"]].get("ok") and res[p["id"]].get("sha") == digest(p))]
    os.makedirs(TMP, exist_ok=True); shutil.chown(TMP, "eureka", "eureka")
    print(f"Lean project {PROJECT}, Mathlib {open(PROJECT + '/.mathlib-tag').read().strip()}", flush=True)
    print(f"{len(probs)} problems, {len(probs) - len(todo)} already done, building {len(todo)}, {JOBS} at a time", flush=True)
    t0, n = time.time(), 0
    with cf.ThreadPoolExecutor(JOBS) as ex:
        for pid, r in ex.map(build, todo):
            res[pid] = r; n += 1
            if n % 10 == 0 or n == len(todo):
                json.dump(res, open(RES + ".tmp", "w"), indent=0); os.replace(RES + ".tmp", RES)
                ok = sum(1 for v in res.values() if v["ok"])
                left = (time.time() - t0) / n * (len(todo) - n)
                print(f"{len(res)}/{len(probs)} done, {ok} build, ~{left / 60:.0f} min left", flush=True)
    ok = sum(1 for v in res.values() if v["ok"])
    json.dump(res, open(RES + ".tmp", "w"), indent=0); os.replace(RES + ".tmp", RES)
    print(f"=== {ok} problems build, {len(res) - ok} do not. Results: {RES}", flush=True)


if __name__ == "__main__":
    if sys.argv[1:2] == ["--current"]:
        LIST = sys.argv[2]; current(sys.argv[3], sys.argv[4])
    else: main()
