#!/usr/bin/env python3
"""Compares the open list with today's Formal Conjectures and prepares the next version of it.

    sync-fc.py <formal-conjectures checkout> --base <list dir> --out <new list dir> [--mathlib <mathlib4>] [--fixed ids.json] [--only-drops]
    sync-fc.py --settle <list-check.json> --base <list dir> --out <new list dir>     after the new list was built
    sync-fc.py --recheck <ids.json> --base <list dir> --out <new list dir>           just before it goes live: exit code 4 if something was put back
    sync-fc.py --onchain <server> <ids.json>                                         which problems have a commit on chain, asked now

Authors may work on a statement for months, so a problem keeps its file, byte for byte, unless the problem itself changed:
  - still open there, same Lean code: our file stays (a new comment or commit number upstream changes nothing here);
  - the Lean code changed (a mistake was fixed): the new file replaces ours. If it does not build here although the theorem
    itself reads the same (a definition moved to their newer library), ours stays (--settle);
  - solved, removed, or a solution is now claimed there: it leaves the list, with the reason;
  - only moved or renamed there: it keeps its id and file;
  - new there: it joins, unless its text speaks of a solution or of being another problem in other words, or it stands in the
    same file as a problem we have, or as another new one, so it may be a part or a version of it (one proof, one coin). Then it is held for
    a person to read, who puts it into catalog/exclude.json or lets it in (catalog/allow.json).
--only-drops: take out what is solved and leave the rest for a full run (nothing to build, so it can be done at any time).
Problems in --fixed have a commit on chain: they never change and never leave.
The library of definitions (catalog/lib) is not touched; a problem that needs a newer one does not build and stays out.

Nothing is live yet after this: the new statements are built and swept, and only then published (a daily job on the server).
When far more changes than a day can bring, nothing is prepared and a person has to look (exit code 3).
Writes problems.json, skipped.json, statements/ and sync.json (what changed and why) into --out.
"""
import importlib.util, json, os, re, shutil, subprocess, sys, tempfile, time

HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("import_fc", os.path.join(HERE, "import-fc.py"))
fc = importlib.util.module_from_spec(spec); spec.loader.exec_module(fc)

# words that may mean "somebody says it is solved"; "not solved", "unsolved" and "no proof is known" are not claims
CLAIM = re.compile(r"\b(?:preprint|claim(?:s|ed)?|announced?|(?:dis)?proved|(?:dis)?proven|solved|resolved|refuted|settled|counter-?examples?|affirmative|answered)\b", re.I)
NOT_CLAIM = re.compile(r"\b(?:un(?:solved|resolved|proven|proved|settled)|(?:not|never|no|neither|nor|if|whether|open|without)\b[^.;\n]{0,60}?\b(?:preprint|claim(?:s|ed)?|(?:dis)?prove[dn]|solved|resolved|refuted|settled|counter-?examples?|answered))\b", re.I)

SAME = re.compile(r"\b(?:equivalent(?:ly)?,? (?:to|form|forms|formulation|version|statement|in ZFC)|equivalently|reformulat\w+|restate\w*|the same (?:question|problem|conjecture|statement) as|already stated|is stated (?:there )?as)\b", re.I)


def claims(text):
    return [m.group(0).lower() for m in CLAIM.finditer(NOT_CLAIM.sub(" ", text or ""))]


def snippet(text):
    t = NOT_CLAIM.sub(lambda m: " " * len(m.group(0)), text or ""); m = CLAIM.search(t)
    return " ".join(text[max(0, m.start() - 120): m.end() + 120].split()) if m else ""


def code(d, p):
    """the Lean code of both sides without comments, imports and the theorem's own name"""
    out = []
    for side in ("true", "false"):
        t = fc.code_only(open(os.path.join(d, p["lean"][side]), encoding="utf-8").read())
        t = re.sub(r"^import .*$", "", t, flags=re.M).replace(p["theorem_false"], "T'").replace(p["theorem_true"], "T")
        out.append(" ".join(t.split()))
    return "\0".join(out)


def theorem(d, p):
    """only the theorem's own statement, without what stands above it"""
    t = fc.code_only(open(os.path.join(d, p["lean"]["true"]), encoding="utf-8").read())
    return " ".join(t[t.rindex(f"theorem _root_.{p['theorem_true']}") + len(f"theorem _root_.{p['theorem_true']}"):].split())


def settle(check, base, out):
    """changed files that do not build: back to ours when the theorem reads the same, otherwise the problem stays out"""
    built = json.load(open(check)); basej, old = load(base); j, new = load(out); f = os.path.join(out, "sync.json"); rep = json.load(open(f)); left = []
    for x in rep["changed"]:
        k = x["id"]
        if built.get(k, {}).get("ok"): left.append(x); continue
        if x["same_theorem"]:
            for side in ("true", "false"): shutil.copy(os.path.join(base, old[k]["lean"][side]), os.path.join(out, "statements", f"{k}.{side}.lean"))
            i = j["problems"].index(new[k]); j["problems"][i] = {**new[k], "library": old[k]["library"]}
            rep.setdefault("kept_ours", []).append({"id": k, "why": "the new version needs their newer library; the theorem reads the same"})
        else: rep["dropped"].append({"id": k, "title": x["title"], "why": "its statement changed there and the new one does not build here yet"})
    rep["changed"] = left
    rep["added"] = [x for x in rep["added"] if built.get(x["id"], {}).get("ok")]
    json.dump(j, open(os.path.join(out, "problems.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    json.dump(rep, open(f, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print("after the build: " + ", ".join(f"{k} {len(rep.get(k, []))}" for k in ("added", "changed", "dropped", "held", "moved", "kept_ours")))


def onchain(server, f):
    """the ids the chain holds now; nothing is written when the server does not answer"""
    import urllib.request
    with urllib.request.urlopen(server.rstrip("/") + "/api/state", timeout=60) as r: s = json.load(r)
    if not s.get("config"): return  # no program on chain yet
    with open(f + ".tmp", "w") as h: json.dump([p["id"] for p in s["problems"] if p["id"]], h)
    os.replace(f + ".tmp", f)


def recheck(ids, base, out):
    """a problem somebody committed to while the new list was being built goes back to the statement he committed to"""
    basej, old = load(base); j, new = load(out); f = os.path.join(out, "sync.json"); rep = json.load(open(f)); back = []
    raw = lambda d, p: [open(os.path.join(d, p["lean"][s]), "rb").read() for s in ("true", "false")]
    for k in json.load(open(ids)):
        if k not in old or (k in new and raw(base, old[k]) == raw(out, new[k])): continue
        for side in ("true", "false"): shutil.copy(os.path.join(base, old[k]["lean"][side]), os.path.join(out, "statements", f"{k}.{side}.lean"))
        if k in new: j["problems"][j["problems"].index(new[k])] = old[k]
        else: j["problems"].append(old[k])
        why = "its statement changed there" if k in new else next((x["why"] for x in rep["dropped"] if x["id"] == k), "it left the list there")
        rep["changed"] = [x for x in rep["changed"] if x["id"] != k]; rep["dropped"] = [x for x in rep["dropped"] if x["id"] != k]
        rep["kept_on_chain"].append({"id": k, "why": why + "; a commit came in while the list was being built"}); back.append(k)
    if not back: return
    json.dump(j, open(os.path.join(out, "problems.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    json.dump(rep, open(f, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print("a commit came in meanwhile, put back as it was: " + ", ".join(back)); sys.exit(4)


def load(d):
    j = json.load(open(os.path.join(d, "problems.json"), encoding="utf-8"))
    return j, {p["id"]: p for p in j["problems"]}


def why_gone(repo, p, skipped):
    for s in skipped:
        if s["file"] == p["fc_file"] and s["theorem"] in (p["fc_theorem"], "*"): return s["why"]
    f = os.path.join(repo, p["fc_file"])
    if not os.path.exists(f): return "its file was removed from Formal Conjectures"
    for u in fc.units(open(f, encoding="utf-8").read()):
        if u["kind"] != "thm": continue
        attrs, _, body = fc.thm_parts(u); m = fc.KW_THM.match(body); name = body[m.end():].split() if m else []
        if name and name[0].rstrip(":") == p["fc_theorem"]:
            cat = next((a for a in attrs if a.startswith("category")), "")
            return "Formal Conjectures now marks it solved" if "solved" in cat else f"no longer marked open there ({cat or 'no category'})"
    return "its theorem was removed from Formal Conjectures"


def main():
    arg = lambda k, d=None: sys.argv[sys.argv.index(k) + 1] if k in sys.argv else d
    if sys.argv[1] == "--onchain": return onchain(sys.argv[2], sys.argv[3])
    if sys.argv[1] == "--recheck": return recheck(sys.argv[2], arg("--base"), arg("--out"))
    if sys.argv[1] == "--settle": return settle(sys.argv[2], arg("--base"), arg("--out"))
    repo, base, out = sys.argv[1], arg("--base"), arg("--out")
    fixed = set(json.load(open(arg("--fixed")))) if arg("--fixed") else set()
    commit = subprocess.check_output(["git", "-C", repo, "rev-parse", "HEAD"], text=True).strip()
    now = tempfile.mkdtemp(prefix="eureka-sync-")
    cmd = [sys.executable, os.path.join(HERE, "import-fc.py"), repo, "--out", now, "--keep-lib"]
    if arg("--mathlib"): cmd += ["--mathlib", arg("--mathlib")]
    subprocess.run(cmd, check=True, stdout=subprocess.DEVNULL)
    oldj, old = load(base); newj, new = load(now); skipped = json.load(open(os.path.join(now, "skipped.json")))
    if oldj.get("library_sha256") != newj.get("library_sha256"): sys.exit("the list and catalog/lib do not belong together")
    old_code = {k: code(base, p) for k, p in old.items()}; new_code = {k: code(now, p) for k, p in new.items()}

    quick = "--only-drops" in sys.argv
    take, rep = {}, {"added": [], "changed": [], "dropped": [], "held": [], "moved": [], "kept_on_chain": []}
    def ours(p, q):  # our id, file and theorem names; the title, text and link as they are there today
        return {**p, **{k: q[k] for k in ("title", "question", "title_text", "question_text", "areas", "ams", "reference", "source", "fc_file", "fc_theorem")}}
    # the same code under another id: moved, renamed, or a second question joined its file
    free = {}
    for k in new:
        if k not in old: free.setdefault(new_code[k], []).append(k)
    used = set()
    for k, p in old.items():
        q = new.get(k)
        if q is None or (new_code[k] != old_code[k] and free.get(old_code[k])):
            alt = free.get(old_code[k])
            if alt: n = alt.pop(0); used.add(n); q = new[n]; rep["moved"].append({"id": k, "to": n}); take[k] = (base, ours(p, q)); continue
        if q is None:
            why = why_gone(repo, p, skipped)
            if k in fixed: rep["kept_on_chain"].append({"id": k, "why": why}); take[k] = (base, p)
            else: rep["dropped"].append({"id": k, "title": p["title_text"], "why": why})
            continue
        fresh = claims(q["question"])
        for w in claims(p["question"]):
            if w in fresh: fresh.remove(w)
        if fresh and k not in fixed:
            rep["dropped"].append({"id": k, "title": p["title_text"], "why": "its text now speaks of a solution: " + snippet(q["question"])}); continue
        if new_code[k] == old_code[k]: take[k] = (base, ours(p, q))
        elif k in fixed: rep["kept_on_chain"].append({"id": k, "why": "its statement changed there"}); take[k] = (base, p)
        elif quick: take[k] = (base, p)
        else: rep["changed"].append({"id": k, "title": q["title_text"], "same_theorem": theorem(base, p) == theorem(now, q)}); take[k] = (now, q)
    allow_file = os.path.join(HERE, "..", "allow.json"); allow = set(json.load(open(allow_file))) if os.path.exists(allow_file) else set()  # read by a person: it may join
    near = {}
    for o, p in old.items(): near.setdefault(p["fc_file"], o)
    for k, q in new.items():
        if quick or k in old or k in used: continue
        if k in allow: rep["added"].append({"id": k, "title": q["title_text"]}); take[k] = (now, q); near.setdefault(q["fc_file"], k); continue
        # the whole file's introduction counts too, not only the theorem's own comment
        src = open(os.path.join(repo, q["fc_file"]), encoding="utf-8").read(); intro = re.search(r"/-!(.*?)-/", src, re.S)
        text = (intro.group(1) if intro else "") + "\n" + q["question"]
        same = SAME.search(q["question"]); twin = next((o for o, c in old_code.items() if c == new_code[k]), None)
        if claims(text): rep["held"].append({"id": k, "title": q["title_text"], "why": snippet(text), "source": q["source"]})
        elif twin or same:
            why = f"the same Lean code as {twin}" if twin else "may be another problem in other words: " + " ".join(q["question"][max(0, same.start() - 100): same.end() + 120].split())
            rep["held"].append({"id": k, "title": q["title_text"], "why": why, "source": q["source"]})
        elif q["fc_file"] in near: rep["held"].append({"id": k, "title": q["title_text"], "why": f"the same file as {near[q['fc_file']]}: may be a part or a version of it", "source": q["source"]})
        else: rep["added"].append({"id": k, "title": q["title_text"]}); take[k] = (now, q); near[q["fc_file"]] = k  # a new file brings one problem; its others wait for a person too

    n = {k: len(v) for k, v in rep.items()}
    report = {"commit": commit, "from": oldj["formal_conjectures_commit"], "at": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()), "count": len(take), "only_drops": quick, **rep}
    print(f"Formal Conjectures {commit[:12]}: " + ", ".join(f"{k} {v}" for k, v in n.items()))
    os.makedirs(out, exist_ok=True)
    by_hand = sum(x["why"].startswith("left out: ") for x in rep["dropped"])  # taken out by a person, in exclude.json
    too_much = n["dropped"] - by_hand + n["changed"] > max(40, len(old) // 15) or n["added"] > 400
    json.dump({**report, "too_much": too_much}, open(os.path.join(out, "sync.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    if too_much: shutil.rmtree(now); print("far more than a usual day: nothing prepared, a person has to look at sync.json"); sys.exit(3)
    sdir = os.path.join(out, "statements"); shutil.rmtree(sdir, ignore_errors=True); os.makedirs(sdir)
    for k, (d, p) in take.items():
        for side in ("true", "false"): shutil.copy(os.path.join(d, p["lean"][side]), os.path.join(sdir, f"{k}.{side}.lean"))
    json.dump({"formal_conjectures_commit": commit, "library_sha256": oldj["library_sha256"], "problems": [p for _, p in take.values()]},
              open(os.path.join(out, "problems.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    json.dump(skipped, open(os.path.join(out, "skipped.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    shutil.rmtree(now)


if __name__ == "__main__": main()
