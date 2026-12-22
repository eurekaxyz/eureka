#!/usr/bin/env python3
"""CHECK_CMD for the Eureka checker agent (stage 1A).

    check-lean.py <proof file> <problem id32> [<hash of statement "true"> <hash of "false">]
      →  one JSON line {"passed": bool, "side": "true"|"false", "log": "..."}, the proof was judged
      →  {"error": "setup", "log": "..."}: this machine is at fault (no list, another library, no sandbox); says nothing about the proof
      →  {"error": "resources", "log": "..."}: the run ended for lack of time or memory

The statement comes from the open list (catalog/list/list.json), never from the author. The agent passes the two hashes
fixed on chain by the first commit; if the list here holds other statements, nothing is judged. The proof is judged by Lean's own `lake comparator` (Lean ≥ 4.35): the proof is
built and exported inside a bubblewrap sandbox, every theorem must state exactly what the statement file states, use
no axiom beyond propext / Quot.sound / Classical.choice (so no sorry and no native_decide), and pass the kernel.

A proof is a program: Lean runs whatever code it holds. So the whole check runs in a sandbox of our own around
comparator's: it sees Lean, the packages and the library (read-only), the Lake project, and nothing else of the
machine: no keys, no settings, no other processes, no network, an empty environment. Dependencies live outside the
project (packagesDir = "../packages"), because comparator leaves the project's .lake writable; .lake itself is
deleted before every check, so nothing a proof writes there reaches the next one. If the sandbox cannot start, or the
same run without the author's proof fails too, that is an error of this machine and not a verdict.

A proof may settle the problem either way: the side whose theorem name appears in the proof is checked (true first).
The statements declare their theorem at the root (`theorem _root_.eureka_…`), so its full name is the plain name.
Checks run one at a time (a lock), in one Lake project that already holds Mathlib.

env: EUREKA_LEAN (the Lake project, default /opt/eureka/lean/check), EUREKA_LIST (list.json),
     CHECK_TIMEOUT (seconds, default 3600), LEAN_PREFIX (the toolchain; default: `lean --print-prefix` in the project)
"""
import fcntl, hashlib, json, os, re, shutil, subprocess, sys, time

PROJECT = os.environ.get("EUREKA_LEAN", "/opt/eureka/lean/check")
LIST = os.environ.get("EUREKA_LIST", "/opt/eureka/src/catalog/list/list.json")
TIMEOUT = int(os.environ.get("CHECK_TIMEOUT", "3600"))
ROOT = os.path.dirname(os.path.abspath(PROJECT))  # holds the project, packages/ and eureka_lib/
CONTROL = "eureka_machine_control"
AXIOMS = ["propext", "Quot.sound", "Classical.choice"]


def toolchain():
    if os.environ.get("LEAN_PREFIX"): return os.environ["LEAN_PREFIX"]
    lean = shutil.which("lean") or os.path.expanduser("~/.elan/bin/lean")
    return subprocess.run([lean, "--print-prefix"], cwd=PROJECT, capture_output=True, text=True, check=True).stdout.strip()


def sandbox(prefix):
    """bwrap arguments: only what Lean needs, at the same paths"""
    a = ["bwrap", "--unshare-all", "--die-with-parent", "--new-session", "--clearenv", "--proc", "/proc", "--dev", "/dev",
         "--tmpfs", "/tmp", "--ro-bind", "/usr", "/usr"]
    for d in ("/bin", "/sbin", "/lib", "/lib64"):
        if os.path.islink(d): a += ["--symlink", os.readlink(d), d]
        elif os.path.isdir(d): a += ["--ro-bind", d, d]
    a += ["--ro-bind", prefix, prefix, "--dir", "/tmp/home", "--dir", "/home", "--dir", "/root", "--dir", "/run/user", "--dir", "/var/tmp", "--dir", "/mnt", "--dir", "/media"]  # comparator covers the home folders itself
    for d in ("packages", "eureka_lib"):
        full = os.path.join(ROOT, d)
        if os.path.isdir(full): a += ["--ro-bind", full, full]
    a += ["--bind", PROJECT, PROJECT, "--chdir", PROJECT]
    if os.path.isdir("/etc/alternatives"): a += ["--ro-bind", "/etc/alternatives", "/etc/alternatives"]  # links that /usr/bin tools go through
    a += ["--ro-bind", os.path.join(os.path.dirname(os.path.abspath(__file__)), "sandbox.gitconfig"), "/etc/gitconfig"]
    env = {"HOME": "/tmp/home", "COMPARATOR_BWRAP": "/usr/bin/bwrap", "PATH": f"{prefix}/bin:/usr/bin:/bin", "LANG": "C.UTF-8"}
    for k, v in env.items(): a += ["--setenv", k, v]
    return a


def library_ok(sha):
    """the library a statement names must be the one on this machine, file for file"""
    lib = os.path.join(ROOT, "eureka_lib"); h = hashlib.sha256()
    for f in sorted(os.path.relpath(os.path.join(d, f), lib) for d, dirs, fs in os.walk(lib) if "/.lake" not in d for f in fs if f.endswith(".lean")):
        if f == "EurekaLib.lean": continue
        with open(os.path.join(lib, f), "rb") as fh: h.update(f.encode() + b"\0" + hashlib.sha256(fh.read()).digest())
    return h.hexdigest() == sha


def out(passed, side, log):
    print(json.dumps({"passed": passed, "side": side, "log": log[-20000:]}))
    sys.exit(0)


def broken(kind, log):
    print(json.dumps({"error": kind, "log": log[-20000:]}))
    sys.exit(0)


HEAVY = re.compile(r"out of memory|bad_alloc|Cannot allocate memory|\bKilled\b|signal 9|(?:code|status) 137", re.I)


def main():
    if len(sys.argv) not in (3, 5):
        print("usage: check-lean.py <proof file> <problem id32> [<hash true> <hash false>]", file=sys.stderr); sys.exit(2)
    proof_path, id32 = sys.argv[1], sys.argv[2].lower()
    list_dir = os.path.dirname(os.path.abspath(LIST))
    try:
        listed = json.load(open(LIST))
    except Exception as e:
        broken("setup", f"cannot read the problem list: {e}")
    prob = next((p for p in listed["problems"] if p["id32"] == id32), None)
    if not prob:
        broken("setup", "this problem is not in the list on this machine")
    proof = open(proof_path, "rb").read()
    try:
        proof_text = proof.decode("utf-8")
    except UnicodeDecodeError:
        out(False, "true", "the proof is not UTF-8 text")

    sides = []
    for side in ("true", "false"):
        try: stmt = open(os.path.join(list_dir, prob["lean"][side]), "rb").read()
        except OSError as e: broken("setup", f"cannot read the {side} statement: {e}")
        have = hashlib.sha256(stmt).hexdigest()
        if have != prob[f"statement_{side}"]:
            broken("setup", f"the {side} statement file does not match the list hash")
        if len(sys.argv) == 5 and have != sys.argv[3 if side == "true" else 4].lower():
            broken("setup", f"the {side} statement in the list is not the one registered on chain")
        names = [n.removeprefix("_root_.") for n in re.findall(r"^\s*theorem\s+([^\s:({\[]+)", stmt.decode("utf-8"), re.M)]
        if not names:
            broken("setup", f"no theorem in the {side} statement")
        if all(re.search(r"\b" + re.escape(n) + r"\b", proof_text) for n in names):
            sides.append((side, stmt, names))
    if not sides:
        out(False, "true", "the proof does not restate the problem's theorem (expected theorem "
            + " or ".join(n.removeprefix("_root_.") for n in re.findall(r"^\s*theorem\s+(\S+)", open(os.path.join(list_dir, prob["lean"]["true"])).read(), re.M)) + ")")

    for side, stmt, _ in sides:
        if re.search(rb"^import EurekaLib\b", stmt, re.M):
            m = re.search(rb"sources sha256\s+([0-9a-f]{64})", stmt)
            if not m or not library_ok(m.group(1).decode()):
                broken("setup", "the library EurekaLib on this machine is not the one the statement names")
    if os.path.isdir(os.path.join(PROJECT, ".lake", "packages")):
        broken("setup", "packages inside the project are writable to a proof; move them out (setup-lib.sh)")
    try: box = sandbox(toolchain())
    except Exception as e: broken("setup", f"no Lean toolchain: {e}")

    def run(*cmd, timeout):
        return subprocess.run(box + list(cmd), cwd=PROJECT, env={"PATH": "/usr/bin:/bin"}, capture_output=True, text=True, errors="replace", timeout=timeout)
    logs, heavy = [], False
    with open(os.path.join(PROJECT, ".check.lock"), "w") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        try: r = run("true", timeout=60); start = "" if r.returncode == 0 else r.stderr
        except Exception as e: start = str(e)
        if start: broken("setup", f"the sandbox does not start: {start}")
        for side, stmt, names in sides:
            with open(os.path.join(PROJECT, "Challenge.lean"), "wb") as f: f.write(stmt)
            with open(os.path.join(PROJECT, "Solution.lean"), "wb") as f: f.write(proof)
            with open(os.path.join(PROJECT, "comparator.json"), "w") as f:
                json.dump({"challenge_module": "Challenge", "solution_module": "Solution", "theorem_names": names, "permitted_axioms": AXIOMS}, f)
            lake_dir = os.path.join(PROJECT, ".lake")  # nothing from an earlier proof survives
            if os.path.lexists(lake_dir): shutil.rmtree(lake_dir)
            t0 = time.time()
            try:
                r = run("lake", "comparator", timeout=TIMEOUT)
                code, text = r.returncode, (r.stdout + r.stderr)
                heavy = heavy or (code != 0 and (code in (-9, 137) or bool(HEAVY.search(text))))
            except subprocess.TimeoutExpired as e:
                heavy = True
                code, text = -1, f"timed out after {TIMEOUT} s\n" + ((e.stdout or b"").decode(errors="replace") if isinstance(e.stdout, bytes) else (e.stdout or ""))
            logs.append(f"--- side {side}, theorem {', '.join(names)}, {time.time() - t0:.0f} s, exit {code}\n{text.strip()}")
            if code == 0:
                out(True, side, "\n".join(logs))
            # is it the proof, or this machine? The same run with nothing of the author's in it must pass: the statement
            # file with one trivial theorem more, which proves itself
            if os.path.lexists(lake_dir): shutil.rmtree(lake_dir)
            for name, end in (("Challenge", "sorry"), ("Solution", "rfl")):
                with open(os.path.join(PROJECT, name + ".lean"), "wb") as f: f.write(stmt + b"\n\ntheorem _root_." + CONTROL.encode() + b" : (1 : Nat) = 1 := by\n  " + end.encode() + b"\n")
            with open(os.path.join(PROJECT, "comparator.json"), "w") as f:
                json.dump({"challenge_module": "Challenge", "solution_module": "Solution", "theorem_names": [CONTROL], "permitted_axioms": AXIOMS}, f)
            try: r = run("lake", "comparator", timeout=max(TIMEOUT, 1200)); alone = "" if r.returncode == 0 else r.stdout + r.stderr
            except subprocess.TimeoutExpired: alone = "it did not finish in time"
            if alone: broken("setup", f"the same check without the author's proof fails on this machine too: {alone}")
    if heavy: broken("resources", "\n".join(logs))
    out(False, sides[0][0], "\n".join(logs))


if __name__ == "__main__":
    main()
