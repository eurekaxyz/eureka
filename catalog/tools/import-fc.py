#!/usr/bin/env python3
"""Builds Eureka's open problem list from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0).

    import-fc.py <formal-conjectures checkout> [--out catalog/list] [--mathlib <mathlib4 checkout, same tag as the checker>]
                 [--keep-lib]   leave catalog/lib as it is (the daily comparison, sync-fc.py: the library changes only by hand)

Takes every theorem tagged `research open` (nobody has solved it), keeps the ones that need only Mathlib, and writes
for each one two standalone statement files:

    statements/<id>.true.lean    the conjecture as stated            theorem eureka_<slug>
    statements/<id>.false.lean   its negation, ¬ (∀ binders, P)      theorem eureka_<slug>_false

Each file is the Formal Conjectures source file with `import Mathlib`, the project's own attributes removed, every other
theorem of the file removed and the target theorem renamed (declared at the root with `_root_.`). Both files are
identical up to the last theorem. Files that need the project's own library, use `variable`, or whose statement holds
another `sorry` (a question that asks for a value, not yes or no) are skipped, and the reason is recorded.

Writes problems.json (metadata, no hashes) and skipped.json. Whether each statement really compiles is checked on the
Lean server (backend/checker/check-list.py); tools/list.mjs then builds the list from what compiled.
"""
import hashlib, json, os, re, shutil, subprocess, sys, unicodedata
from collections import Counter

FOLDER = {"ErdosProblems": "erdos", "OEIS": "oeis", "Arxiv": "arxiv", "Wikipedia": "wiki", "Mathoverflow": "mo",
          "GreensOpenProblems": "green", "Kourovka": "kourovka", "LittProblems": "litt", "Books": "book", "Paper": "paper",
          "Other": "other", "HilbertProblems": "hilbert", "Millennium": "millennium", "OpenQuantumProblems": "quantum",
          "OptimizationConstants": "optconst", "Randomstrasse": "randomstrasse", "Subsets": "subsets",
          "WrittenOnTheWallII": "wotw"}
AMS = {0: "General", 1: "History", 3: "Logic", 5: "Combinatorics", 6: "Order and lattices", 8: "Algebraic systems",
       11: "Number theory", 12: "Field theory", 13: "Commutative algebra", 14: "Algebraic geometry", 15: "Linear algebra",
       16: "Rings and algebras", 17: "Nonassociative rings", 18: "Category theory", 19: "K-theory", 20: "Group theory",
       22: "Topological groups", 26: "Real functions", 28: "Measure and integration", 30: "Complex analysis",
       31: "Potential theory", 32: "Several complex variables", 33: "Special functions", 34: "ODE", 35: "PDE",
       37: "Dynamical systems", 39: "Difference equations", 40: "Sequences and series", 41: "Approximation",
       42: "Harmonic analysis", 43: "Abstract harmonic analysis", 44: "Integral transforms", 45: "Integral equations",
       46: "Functional analysis", 47: "Operator theory", 49: "Calculus of variations", 51: "Geometry",
       52: "Convex and discrete geometry", 53: "Differential geometry", 54: "General topology", 55: "Algebraic topology",
       57: "Manifolds", 58: "Global analysis", 60: "Probability", 62: "Statistics", 65: "Numerical analysis",
       68: "Computer science", 81: "Quantum theory", 90: "Operations research", 91: "Game theory", 94: "Information theory"}
FC_ATTRS = ("category", "AMS", "formal_proof", "conditional", "question", "optimization_constant")
KW_THM = re.compile(r"^(?:(?:private|protected|public|nonrec|noncomputable)\s+)*(theorem|lemma|example)\b")


def comment_mask(src):
    """mask[i] is True where character i is inside a comment or a string."""
    mask = bytearray(len(src)); i = 0; n = len(src); depth = 0
    while i < n:
        if depth:
            if src.startswith("/-", i): depth += 1; mask[i] = mask[i + 1] = 1; i += 2; continue
            if src.startswith("-/", i): depth -= 1; mask[i] = mask[i + 1] = 1; i += 2; continue
            mask[i] = 1; i += 1; continue
        if src.startswith("/-", i): depth = 1; mask[i] = mask[i + 1] = 1; i += 2; continue
        if src.startswith("--", i):
            j = src.find("\n", i); j = n if j < 0 else j
            for k in range(i, j): mask[k] = 1
            i = j; continue
        if src[i] == '"':
            j = i + 1
            while j < n and src[j] != '"': j += 2 if src[j] == "\\" else 1
            for k in range(i, min(j + 1, n)): mask[k] = 1
            i = j + 1; continue
        i += 1
    return mask


def code_only(text):
    m = comment_mask(text)
    return "".join(" " if m[i] and text[i] != "\n" else text[i] for i in range(len(text)))


def segments(src):
    """Split a file into top-level segments: each starts at a column-0 line that begins outside a comment."""
    mask = comment_mask(src); starts = []; pos = 0
    for line in src.split("\n"):
        inside = pos < len(mask) and mask[pos] and not (src.startswith("/-", pos) or src.startswith("--", pos))
        if line and not line[0].isspace() and not inside:
            starts.append(pos)
        pos += len(line) + 1
    if not starts or starts[0] != 0: starts.insert(0, 0)
    out = []
    for seg in (src[a:b] for a, b in zip(starts, starts[1:] + [len(src)])):
        # an attribute list may run over several column-0 lines: glue them until its brackets close
        if out and out[-1].startswith("@[") and not split_attr(out[-1])[2]: out[-1] += seg
        else: out.append(seg)
    return out


def split_attr(seg):
    """'@[a, b] rest' -> ('a, b', rest, True) with balanced brackets; False when they do not close."""
    assert seg.startswith("@[")
    depth, quoted = 0, False
    for i, ch in enumerate(seg):
        if ch == '"': quoted = not quoted
        if quoted: continue
        if ch == "[": depth += 1
        elif ch == "]":
            depth -= 1
            if depth == 0: return seg[2:i], seg[i + 1:], True
    return seg[2:], "", False


def split_items(attrs):
    items, depth, cur = [], 0, ""
    for ch in attrs:
        if ch in "([{": depth += 1
        if ch in ")]}": depth -= 1
        if ch == "," and depth == 0: items.append(cur.strip()); cur = ""
        else: cur += ch
    if cur.strip(): items.append(cur.strip())
    return items


def kind(seg):
    s = seg.lstrip()
    if s.startswith("/--"): return "doc"
    if s.startswith("/-") or s.startswith("--"): return "comment"
    if s.startswith("@["):
        _, rest, _ = split_attr(s)
        return "attr" if not rest.strip() else ("thm" if KW_THM.match(rest.strip()) else "other")
    # `open … in`, `set_option … in`, `omit … in`: part of the declaration that follows, and gone with it
    if re.match(r"(set_option|open|omit|include)\b.*\sin\s*$", s.strip()) and "\n" not in s.strip(): return "prefix"
    if KW_THM.match(s): return "thm"
    return "other"


def units(src):
    """Group segments into units: (doc | attr | set_option…in)* + one declaration or command."""
    out, pending = [], []
    for seg in segments(src):
        k = kind(seg)
        if k in ("doc", "attr", "prefix"): pending.append((k, seg)); continue
        out.append({"kind": k, "parts": pending + [(k, seg)]}); pending = []
    if pending: out.append({"kind": "other", "parts": pending})
    return out


def clean_attrs(seg):
    """Drop Formal Conjectures' own attributes from an '@[...]' segment; returns (new text, removed items)."""
    s = seg.lstrip(); lead = seg[: len(seg) - len(s)]
    attrs, rest, _ = split_attr(s)
    items = split_items(attrs)
    keep = [x for x in items if not x.split()[0].startswith(FC_ATTRS)]
    gone = [x for x in items if x not in keep]
    head = f"@[{', '.join(keep)}]" if keep else ""
    if not head: rest = rest.lstrip(" ")
    return lead + head + rest, gone


def thm_parts(unit):
    """attrs (list of items), docstring, the theorem segment (attribute stripped)."""
    attrs, doc, body = [], "", ""
    for k, seg in unit["parts"]:
        if k == "doc": doc = seg
        elif k == "attr": attrs += split_items(split_attr(seg.lstrip())[0])
        elif k == "thm":
            s = seg.lstrip()
            if s.startswith("@["):
                a, s, _ = split_attr(s); attrs += split_items(a); s = s.lstrip()
            body = s
    return attrs, doc, body


def split_statement(body):
    """'theorem name binders : type := by sorry' -> (name, binders, type) or None."""
    m = KW_THM.match(body)
    if not m or m.group(1) == "example": return None
    rest = body[m.end():]
    nm = re.match(r"\s+([^\s:({\[⦃]+)", rest)
    if not nm: return None
    name, rest = nm.group(1), rest[nm.end():]
    code = code_only(rest)
    end = re.search(r":=\s*(by\s+)?sorry\s*$", code)
    if not end: return None
    depth = 0
    for i, ch in enumerate(code[: end.start()]):
        if ch in "([{⦃⟨": depth += 1
        elif ch in ")]}⦄⟩": depth -= 1
        elif ch == ":" and depth == 0 and code[i + 1: i + 2] != "=":
            binders = " ".join(code[:i].split())
            typ = code[i + 1: end.start()].strip()
            return name, binders, typ
    return None


def heading(src):
    m = re.search(r"/-!\s*\n?\s*#\s*(.+)", src)
    return m.group(1).strip() if m else None


def reference(src):
    m = re.search(r"/-!(.*?)-/", src, re.S)
    if not m: return None
    link = re.search(r"\[[^\]]*\]\((https?://[^)\s]+)\)", m.group(1))
    return link.group(1) if link else None


def tidy_doc(doc):
    t = re.sub(r"^\s*/--\s*|\s*-/\s*$", "", doc.strip(), flags=re.S)
    return re.sub(r"[ \t]+\n", "\n", t).strip()


def slug(s):
    s = "".join(c for c in unicodedata.normalize("NFKD", s) if not unicodedata.combining(c))  # moment_isEquiv₃ -> moment-isequiv3, Erdős -> erdos
    return re.sub(r"-+", "-", re.sub(r"[^a-z0-9]+", "-", s.lower())).strip("-")


SUP = dict(zip("0123456789+-=()nik", "⁰¹²³⁴⁵⁶⁷⁸⁹⁺⁻⁼⁽⁾ⁿⁱᵏ"))
SUB = dict(zip("0123456789+-=()nikxj", "₀₁₂₃₄₅₆₇₈₉₊₋₌₍₎ₙᵢₖₓⱼ"))
MACROS = {"le": "≤", "leq": "≤", "ge": "≥", "geq": "≥", "ne": "≠", "neq": "≠", "cdot": "·", "times": "×", "pm": "±", "mp": "∓",
          "infty": "∞", "to": "→", "rightarrow": "→", "Rightarrow": "⇒", "iff": "⇔", "implies": "⇒", "in": "∈", "notin": "∉",
          "subset": "⊂", "subseteq": "⊆", "supset": "⊃", "cup": "∪", "cap": "∩", "emptyset": "∅", "varnothing": "∅", "setminus": "∖",
          "sum": "Σ", "prod": "Π", "int": "∫", "partial": "∂", "nabla": "∇", "forall": "∀", "exists": "∃", "neg": "¬", "land": "∧",
          "lor": "∨", "wedge": "∧", "vee": "∨", "approx": "≈", "sim": "~", "equiv": "≡", "cong": "≅", "mid": "|", "nmid": "∤",
          "ldots": "…", "dots": "…", "cdots": "⋯", "lfloor": "⌊", "rfloor": "⌋", "lceil": "⌈", "rceil": "⌉", "langle": "⟨",
          "rangle": "⟩", "circ": "∘", "oplus": "⊕", "otimes": "⊗", "ll": "≪", "gg": "≫", "prec": "≺", "lvert": "|", "rvert": "|",
          "vert": "|", "Vert": "‖", "|": "‖", "deg": "deg", "gcd": "gcd", "lcm": "lcm", "min": "min", "max": "max", "sup": "sup",
          "inf": "inf", "lim": "lim", "limsup": "limsup", "liminf": "liminf", "log": "log", "ln": "ln", "exp": "exp", "sin": "sin",
          "cos": "cos", "tan": "tan", "det": "det", "dim": "dim", "ker": "ker", "Pr": "Pr", "quad": " ", "qquad": " ", ",": " ",
          ";": " ", ":": " ", "!": "", " ": " ", "{": "{", "}": "}", "%": "%", "#": "#", "&": "&", "_": "_"}
GREEK = "alpha α beta β gamma γ delta δ epsilon ε varepsilon ε zeta ζ eta η theta θ vartheta ϑ iota ι kappa κ lambda λ mu μ nu ν xi ξ pi π rho ρ sigma σ tau τ upsilon υ phi φ varphi φ chi χ psi ψ omega ω Gamma Γ Delta Δ Theta Θ Lambda Λ Xi Ξ Pi Π Sigma Σ Phi Φ Psi Ψ Omega Ω".split()
MACROS.update(dict(zip(GREEK[::2], GREEK[1::2])))
BB = dict(zip("NZQRCPFK", "ℕℤℚℝℂℙ𝔽𝕂"))


def _group(t, i):
    """the argument at t[i]: a {group} or one character (after spaces); returns (text, next index)"""
    while i < len(t) and t[i] == " ": i += 1
    if i >= len(t): return "", i
    if t[i] == "{":
        depth, j = 0, i
        while j < len(t):
            depth += t[j] == "{"; depth -= t[j] == "}"
            if depth == 0: return t[i + 1:j], j + 1
            j += 1
        return t[i + 1:], len(t)
    if t[i] == "\\":
        m = re.match(r"\\[A-Za-z]+", t[i:])
        if m: return m.group(0), i + len(m.group(0))
    return t[i], i + 1


def _script(body, table, mark):
    plain = tex_math(body)
    return "".join(table[c] for c in plain) if plain and all(c in table for c in plain) else f"{mark}({plain})" if len(plain) > 1 else mark + plain


def tex_math(t):
    out, i = [], 0
    while i < len(t):
        c = t[i]
        if c == "\\":
            m = re.match(r"\\([A-Za-z]+|.)", t[i:])
            name = m.group(1); i += len(m.group(0))
            if name in ("frac", "dfrac", "tfrac"):
                a, i = _group(t, i); b, i = _group(t, i)
                a, b = tex_math(a), tex_math(b)
                out.append(f"{a if len(a) < 2 else '(' + a + ')'}/{b if len(b) < 2 else '(' + b + ')'}")
            elif name == "sqrt":
                a, i = _group(t, i); out.append(f"√({tex_math(a)})")
            elif name in ("mathbb", "mathbf", "mathrm", "mathcal", "mathfrak", "operatorname", "text", "textrm", "textbf", "textit", "emph", "mathit", "mathsf", "boldsymbol", "bf", "rm"):
                a, i = _group(t, i)
                out.append(BB.get(a, a) if name == "mathbb" else tex_math(a) if name.startswith("math") or name == "operatorname" else a)
            elif name in ("left", "right", "big", "Big", "bigg", "Bigg", "bigl", "bigr", "Bigl", "Bigr", "displaystyle", "limits", "nolimits"):
                pass
            elif name == "binom":
                a, i = _group(t, i); b, i = _group(t, i); out.append(f"C({tex_math(a)}, {tex_math(b)})")
            elif name == "pmod":
                a, i = _group(t, i); out.append(f" (mod {tex_math(a)})")
            elif name in ("bmod", "mod"):
                out.append(" mod ")
            else:
                out.append(MACROS.get(name, name))
        elif c in "^_":
            a, i = _group(t, i + 1); out.append(_script(a, SUP if c == "^" else SUB, c))
        elif c in "{}":
            i += 1
        else:
            out.append(c); i += 1
    return "".join(out)


def tex_plain(s):
    """Markdown with $…$ LaTeX -> plain Unicode text for the site's list (the source keeps the LaTeX)."""
    if not s: return ""
    s = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", s)
    s = re.sub(r"\$\$(.+?)\$\$|\$(.+?)\$|\\\((.+?)\\\)|\\\[(.+?)\\\]", lambda m: tex_math(next(g for g in m.groups() if g is not None)), s, flags=re.S)
    s = re.sub(r"\*\*(.+?)\*\*|__(.+?)__", lambda m: m.group(1) or m.group(2), s)
    s = re.sub(r"(?<![\w*])\*(?!\s)(.+?)(?<!\s)\*(?![\w*])", r"\1", s)
    s = re.sub(r"`([^`]*)`", r"\1", s)
    return re.sub(r"[ \t]+", " ", re.sub(r"\s*\n\s*", " ", s)).strip()


def ext_names(repo, mathlib=None):
    names = set()
    for top in ("FormalConjecturesForMathlib", "FormalConjecturesUtil"):
        for d, _, fs in os.walk(os.path.join(repo, top)):
            for f in fs:
                if f.endswith(".lean"):
                    text = open(os.path.join(d, f), encoding="utf-8").read()
                    for m in re.finditer(r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:noncomputable|protected|private|public|scoped)\s+)*"
                                         r"(?:def|abbrev|structure|class|inductive|irreducible_def)\s+([A-Za-z_][\w.']*)",
                                         text, re.M):
                        names.add(m.group(1).split(".")[-1])
    # short names are too often a local variable, and a name Mathlib also has may be Mathlib's: the Lean build decides those
    names = {n for n in names if len(n) >= 5}
    if mathlib:
        seen = set()
        for d, _, fs in os.walk(os.path.join(mathlib, "Mathlib")):
            for f in fs:
                if f.endswith(".lean"):
                    seen |= set(re.findall(r"[A-Za-z_][\w']*", open(os.path.join(d, f), encoding="utf-8").read()))
        names -= seen
    return names


def lib_hash(lib):
    """sha256 over the sorted (path, file sha256) pairs of the vendored library: named in every file that imports it"""
    h = hashlib.sha256()
    for f in sorted(os.path.relpath(os.path.join(d, f), lib) for d, _, fs in os.walk(lib) for f in fs if f.endswith(".lean")):
        if f == "EurekaLib.lean": continue
        h.update(f.replace(os.sep, "/").encode() + b"\0" + hashlib.sha256(open(os.path.join(lib, f), "rb").read()).digest())
    return h.hexdigest()


def main():
    repo = sys.argv[1]
    out = sys.argv[sys.argv.index("--out") + 1] if "--out" in sys.argv else os.path.join(os.path.dirname(__file__), "..", "list")
    commit = subprocess.check_output(["git", "-C", repo, "rev-parse", "HEAD"], text=True).strip()
    ext = ext_names(repo, sys.argv[sys.argv.index("--mathlib") + 1] if "--mathlib" in sys.argv else None)
    sdir = os.path.join(out, "statements"); os.makedirs(sdir, exist_ok=True)
    for f in os.listdir(sdir): os.remove(os.path.join(sdir, f))
    problems, skipped, seen = [], [], set()
    excl_file = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "exclude.json")
    exclude = json.load(open(excl_file))["problems"] if os.path.exists(excl_file) else {}
    settings = json.load(open(os.path.join(os.path.dirname(excl_file), "settings.json")))
    # the project's own library of definitions, vendored as it is; the server builds it with the checker's Lean and Mathlib
    lib = os.path.join(os.path.dirname(excl_file), "lib")
    if "--keep-lib" not in sys.argv:
        shutil.rmtree(os.path.join(lib, "FormalConjecturesForMathlib"), ignore_errors=True)
        shutil.copytree(os.path.join(repo, "FormalConjecturesForMathlib"), os.path.join(lib, "FormalConjecturesForMathlib"))
        shutil.copy(os.path.join(repo, "LICENSE"), os.path.join(lib, "LICENSE"))
    lib_sha = lib_hash(lib)
    files = sorted(os.path.relpath(os.path.join(d, f), repo) for d, _, fs in os.walk(os.path.join(repo, "FormalConjectures"))
                   for f in fs if f.endswith(".lean"))
    for rel in files:
        src = open(os.path.join(repo, rel), encoding="utf-8").read()
        if "research open" not in src: continue
        us = units(src)
        targets = [i for i, u in enumerate(us) if u["kind"] == "thm" and any(a.startswith("category research open") for a in thm_parts(u)[0])]
        if not targets: continue

        def skip(why, name="*"):
            skipped.append({"file": rel, "theorem": name, "why": why})

        imports = re.findall(r"^(?:public\s+)?(?:meta\s+)?import\s+(\S+)", src, re.M)
        if any(m != "FormalConjecturesUtil" for m in imports): skip("imports other Formal Conjectures files"); continue
        if re.search(r"^variable\b", code_only(src), re.M): skip("uses `variable`"); continue
        parts = rel.split("/")
        base = FOLDER.get(parts[1], slug(parts[1])) + "-" + slug("/".join(parts[2:])[:-5])
        for ti in targets:
            attrs, doc, body = thm_parts(us[ti])
            st = split_statement(body)
            if not st: skip("statement not in the form `theorem name … : P := by sorry`", body.split("\n")[0][:80]); continue
            name, binders, typ = st
            n = slug(name)
            for pref in (base + "-", slug(parts[-1][:-5]) + "-"):
                if n.startswith(pref): n = n[len(pref):]
            n = re.sub(r"(^|-)variants?-", r"\1", n)
            pid = base if len(targets) == 1 or n in ("", base, slug(parts[-1][:-5])) else base + "-" + n
            variant = "" if pid == base else n
            if len(pid) > 90:
                pid = pid[:82].strip("-") + "-" + hashlib.sha256(pid.encode()).hexdigest()[:6]
            if pid in exclude: skip("left out: " + exclude[pid], name); continue
            if pid in seen: skip("duplicate id", name); continue
            seen.add(pid)
            tname = "eureka_" + pid.replace("-", "_")
            # the file: everything but the other theorems, with Formal Conjectures' own parts removed
            def emit(u):
                out_ = []
                for k, seg in u["parts"]:
                    first = seg.split("\n")[0].strip()
                    if first == "module" or re.match(r"(public\s+)?(meta\s+)?import\s", first): continue
                    if k == "prefix" and "formal_proof_palomar" in first: continue
                    if k == "attr" or seg.lstrip().startswith("@["):
                        seg, _ = clean_attrs(seg)
                        if not seg.strip(): continue
                    seg = re.sub(r"^@\[expose\]\s*", "", seg)
                    seg = re.sub(r"^public\s+(?=section|noncomputable|def|abbrev|structure|class|inductive|instance|theorem|lemma|irreducible_def|notation|section)", "", seg)
                    out_.append(seg)
                return "".join(out_)
            text = {i: emit(u) for i, u in enumerate(us[:ti])}
            code = {i: code_only(t) for i, t in text.items()}
            words = {i: set(re.findall(r"[A-Za-z_][\w']*", c)) for i, c in code.items()}
            target_words = set(re.findall(r"[A-Za-z_][\w']*", code_only(typ + " " + binders)))
            def declared(i):
                m = re.search(r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:noncomputable|protected|private|public|nonrec)\s+)*(?:def|abbrev|theorem|lemma|instance)\s+([^\s:({\[⦃]+)", code[i], re.M)
                return m.group(1).split(".")[-1] if m else None
            hole = {i for i in code if re.search(r"\bsorry\b", code[i])}
            keep = {i for i, u in enumerate(us[:ti]) if u["kind"] != "thm"}
            # a definition left as `sorry` (the unknown of another question in the file) goes, unless this one needs it
            for i in sorted(keep & hole):
                nm = declared(i)
                if nm and nm not in target_words and not any(nm in words[j] for j in keep if j != i): keep.discard(i)
            # a lemma proved in the file stays when a definition or the statement uses it
            lemmas = {declared(i): i for i, u in enumerate(us[:ti]) if u["kind"] == "thm" and i not in hole}
            while True:
                need = set(target_words).union(*(words[i] for i in keep)) if keep else set(target_words)
                more = {i for nm, i in lemmas.items() if nm and len(nm) >= 6 and nm in need} - keep
                if not more: break
                keep |= more
            head = "".join(text[i] for i in sorted(keep)).rstrip() + "\n\n"
            used = set(re.findall(r"[A-Za-z_][\w']*", code_only(head + typ + " " + binders)))
            local = set(re.findall(r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:noncomputable|protected|private)\s+)*(?:def|abbrev|structure|class|inductive|irreducible_def)\s+([A-Za-z_][\w.']*)", head, re.M))
            local = {x.split(".")[-1] for x in local}
            needs_lib = bool((used & ext) - local) or pid in settings["library"] or bool(re.search(r"ℝ²|ℝ³|ℝ\^|𝕊", code_only(head + typ)))
            if len(re.findall(r"\bsorry\b", code_only(head))): skip("the statement needs a value to find (another `sorry`), not yes or no", name); continue
            if "answer(" in typ: skip("old `answer( )` form", name); continue
            lib_note = (f"\n`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256\n{lib_sha})." if needs_lib else "")
            imports_ = "import Mathlib\n" + ("import EurekaLib\n" if needs_lib else "")
            opts = "set_option autoImplicit false\n\n" + ("noncomputable section\n\n" if pid in settings["noncomputable"] else "")
            note = (f"/-! Eureka open problem `{pid}`.\nAdapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),\n"
                    f"`{rel}` at {commit[:12]}, theorem `{name}`: the other theorems of the file and the project's own\n"
                    f"attributes are removed, and `{'import Mathlib` and `import EurekaLib' if needs_lib else 'import Mathlib'}` replaces the project's imports.{lib_note} -/\n\n")
            head = re.sub(r"\A(/-.*?-/\s*)", lambda m: m.group(1) + "\n" + imports_ + "\n" + opts + note, head, count=1, flags=re.S) \
                if head.lstrip().startswith("/-") else imports_ + "\n" + opts + note + head
            before = "".join(seg.strip() + "\n" for k, seg in us[ti]["parts"] if k == "prefix" and "formal_proof_palomar" not in seg)
            docblock = before + ((doc.strip() + "\n") if doc else "")
            true_t = f"{docblock}theorem _root_.{tname}{(' ' + binders) if binders else ''} :\n    {typ} := by\n  sorry\n"
            neg = f"¬ (∀ {binders}, {typ})" if binders else f"¬ ({typ})"
            false_t = f"{before}/-- The negation of `{tname}`: settling the problem the other way. -/\ntheorem _root_.{tname}_false :\n    {neg} := by\n  sorry\n"
            for side, t in (("true", true_t), ("false", false_t)):
                open(os.path.join(sdir, f"{pid}.{side}.lean"), "w", encoding="utf-8").write(head + t)
            ams = []
            for a in attrs:
                if a.startswith("AMS"): ams += [int(x) for x in a.split()[1:] if x.isdigit()]
            title = heading(src) or rel
            if variant:
                # only the words the heading does not already say: "Oppermann's Conjecture · part i", not "· conjecture parts i"
                have = set(slug(title).split("-")) | {slug(title)}
                extra = " ".join(w for w in variant.split("-") if w not in have and not any(w in h for h in have if len(w) > 3))
                extra = re.sub(r"^parts?\b", "part", extra).strip()
                if extra: title += " · " + extra
            problems.append({
                "id": pid, "title": title, "question": tidy_doc(doc) if doc else "",
                "title_text": tex_plain(title), "question_text": tex_plain(tidy_doc(doc)) if doc else "",
                "areas": [AMS.get(x, f"MSC {x:02d}") for x in ams], "ams": ams,
                "reference": reference(src),
                "source": f"https://github.com/google-deepmind/formal-conjectures/blob/{commit}/{rel}",
                "fc_file": rel, "fc_theorem": name, "theorem_true": tname, "theorem_false": tname + "_false",
                "library": needs_lib,
                "lean": {"true": f"statements/{pid}.true.lean", "false": f"statements/{pid}.false.lean"},
            })
    json.dump({"formal_conjectures_commit": commit, "library_sha256": lib_sha, "problems": problems}, open(os.path.join(out, "problems.json"), "w"), ensure_ascii=False, indent=1)
    json.dump(skipped, open(os.path.join(out, "skipped.json"), "w"), ensure_ascii=False, indent=1)
    print(f"{len(problems)} open problems written, {len(skipped)} skipped")
    print(Counter(s["why"].split(":")[0] for s in skipped).most_common())
    print(Counter(p["id"].split("-")[0] for p in problems).most_common())


if __name__ == "__main__":
    main()
