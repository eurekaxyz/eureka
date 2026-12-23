# The open list

Every problem here is marked open in Formal Conjectures, with no known proof, and already written in Lean. The first accepted proof, of either side, may launch the problem's coin.

The source is [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures) (Apache-2.0), theorems marked `research open`, at commit [`e1e1fae`](https://github.com/google-deepmind/formal-conjectures/tree/e1e1fae55a4ea3ea3f9b70491b2871609ee4dc88).

| File | What |
|---|---|
| `list/list.json` | the list: hashes of both statements, source links, Merkle proofs and the root |
| `list/statements/<id>.true.lean` | the conjecture; theorem `eureka_<id>` |
| `list/statements/<id>.false.lean` | its exact negation; theorem `eureka_<id>_false` |
| `list/compiled.json` | which statements build on the checker; only those are in the list |
| `list/skipped.json` | what was not imported, and why |
| `exclude.json` | problems still marked open that stay out: a solution is claimed somewhere, the list already has the same problem in other words, or it is a part, a special case, a stronger or a weaker version of one on the list |
| `lib/` | Formal Conjectures' library of definitions, unchanged. The checkers build it as `EurekaLib` |

## What gets in

- a plain yes-or-no statement; problems that ask for a value stay out, because they have no single statement to prove;
- needs only Mathlib, or Mathlib and `EurekaLib` (then the file names the library's hash);
- both sides compile on the checker ([`check-list.py`](../backend/checker/check-list.py));
- one proof, one coin: the same question in other words, its halves, special cases and stronger or weaker versions stay out, each with its reason in `exclude.json`. Conjectures known under names of their own stay separate, even if one is known to follow from another;
- no solution is claimed, not even in an unreviewed preprint;
- it does not prove itself: standard automatic tactics are tried on both sides ([`sweep.py`](../backend/checker/sweep.py)), and a problem that falls in seconds is dropped. The first full run is still going, so a few problems may drop out.

## Every day

[`tools/sync-fc.py`](tools/sync-fc.py) compares the list with Formal Conjectures once a day, on our server:

- solved there, removed, or a solution is claimed: the problem leaves the list;
- new there: it joins once both sides build and it survived the automatic tactics. If its text speaks of a solution, or it stands in the same file as a problem we already have or as another new one, a person reads it first;
- its Lean code was corrected there: the new version replaces ours;
- anything else upstream (comments, a move to another file) changes nothing here. Authors may work on a file for months, so it stays the same byte for byte;
- a problem with a commit on chain never changes.

`list/sync.json` says what the last comparison did. The live list is at [eurekadotfun.xyz/list.json](https://eurekadotfun.xyz/list.json); this copy follows it with the next update of the repository.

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
