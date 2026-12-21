# The open list

Every problem here is unsolved and already written in Lean. The first accepted proof, of either side, may launch the problem's coin.

The source is [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures) (Apache-2.0), theorems marked `research open`, at commit [`5f895c0`](https://github.com/google-deepmind/formal-conjectures/tree/5f895c05f41b1e370046994efbea9156eccb9252).

| File | What |
|---|---|
| `list/list.json` | the list: hashes of both statements, source links, Merkle proofs and the root |
| `list/statements/<id>.true.lean` | the conjecture; theorem `eureka_<id>` |
| `list/statements/<id>.false.lean` | its exact negation; theorem `eureka_<id>_false` |
| `list/compiled.json` | which statements build on the checker; only those are in the list |
| `list/skipped.json` | what was not imported, and why |
| `exclude.json` | problems still marked open whose solution is already claimed somewhere |
| `lib/` | Formal Conjectures' library of definitions, unchanged. The checkers build it as `EurekaLib` |

## What gets in

- a plain yes-or-no statement; problems that ask for a value stay out, because they have no single statement to prove;
- needs only Mathlib, or Mathlib and `EurekaLib` (then the file names the library's hash);
- both sides compile on the checker ([`check-list.py`](../backend/checker/check-list.py));
- no solution is claimed, not even in an unreviewed preprint;
- it does not prove itself: standard automatic tactics are tried on both sides ([`sweep.py`](../backend/checker/sweep.py)), and a problem that falls in seconds is dropped. The first full run is still going, so a few problems may drop out.

## Verify it

```bash
node tools/list.mjs verify
```

Recomputes every hash and the root from the files in this folder. How the hashes are built: [docs/protocol.md](../docs/protocol.md).

## Rebuild it

```bash
python3 tools/import-fc.py <formal-conjectures> --out list --mathlib <mathlib4, the checker's version>
python3 ../backend/checker/check-list.py list     # on the Lean machine
node tools/list.mjs build
```
