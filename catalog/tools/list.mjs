#!/usr/bin/env node
// Eureka open list: builds the list of problems exactly as the launch program reads it.
//
//   node tools/list.mjs build           problems from list/problems.json whose statements compiled on the Lean server
//                                       (list/compiled.json, from backend/checker/check-list.py); writes list/list.json
//   node tools/list.mjs build --all     every imported problem, compiled or not (tests only, never for chain)
//   node tools/list.mjs verify [file]   anyone: recompute every hash and the root from list.json and the statement files
//
// The list comes from tools/import-fc.py (Formal Conjectures, problems nobody has solved). It is not fixed: when
// problems are added or dropped the admin puts the new root on chain (eu:list_). A problem registered on chain keeps
// its statements forever, whatever later lists say.
//
// Hashes, as in program/src/lib.rs:
//   id     = sha256(utf8 problem id)                     (the coin's mint is PDA ["mint", id])
//   stmt   = sha256(bytes of the .lean statement file)   (true and false each)
//   leaf   = sha256(0x00 | id | stmt true | stmt false | kind)    kind is 0 for the open list
//   node   = sha256(0x01 | lower | higher)                (pairs sorted, an odd node pairs with itself)
import { createHash } from "node:crypto";
import fs from "node:fs";
import path from "node:path";

const ROOT = path.resolve(path.dirname(new URL(import.meta.url).pathname), "..");
export const LIST_DIR = path.join(ROOT, "list");
const KIND = 0;
const sha = (...parts) => createHash("sha256").update(Buffer.concat(parts)).digest();

export function checkStatement(file) {
  const errs = [];
  if (!fs.existsSync(file)) return [`${file} does not exist`];
  const code = fs.readFileSync(file, "utf8").replace(/\/-[\s\S]*?-\//g, "").replace(/--.*$/gm, "");
  if (!/\btheorem\b/.test(code)) errs.push("no theorem");
  if ((code.match(/\bsorry\b/g) ?? []).length !== 1) errs.push("the statement ends in exactly one sorry");
  if (/\b(axiom|native_decide|admit)\b/.test(code)) errs.push("no axiom, admit or native_decide");
  return errs;
}

export function leafOf(p, dir = LIST_DIR) {
  const id = sha(Buffer.from(p.id, "utf8"));
  const t = sha(fs.readFileSync(path.join(dir, p.lean.true)));
  const f = sha(fs.readFileSync(path.join(dir, p.lean.false)));
  const body = Buffer.concat([id, t, f, Buffer.from([KIND])]);
  return { id, t, f, body, leaf: sha(Buffer.from([0]), body) };
}

export function merkle(leaves) {
  if (!leaves.length) throw new Error("no problems");
  let level = leaves;
  const layers = [level];
  while (level.length > 1) {
    const next = [];
    for (let i = 0; i < level.length; i += 2) {
      const a = level[i], b = level[i + 1] ?? level[i];
      next.push(Buffer.compare(a, b) <= 0 ? sha(Buffer.from([1]), a, b) : sha(Buffer.from([1]), b, a));
    }
    layers.push(next);
    level = next;
  }
  const proof = (i) => layers.slice(0, -1).map((l, d) => { const j = (i >> d) ^ 1; return l[j] ?? l[j - 1]; });
  return { root: level[0], proof };
}

export function verifyProof(root, body, proof) {
  let h = sha(Buffer.from([0]), body);
  for (const s of proof) h = Buffer.compare(h, s) <= 0 ? sha(Buffer.from([1]), h, s) : sha(Buffer.from([1]), s, h);
  return h.equals(root);
}

export const INDEX_FIELDS = ["id", "title", "areas", "question", "source"];
export function indexOf(list) {
  const cut = (t, n) => (t.length > n ? t.slice(0, n).replace(/\s+\S*$/, "") + "…" : t);
  return JSON.stringify({
    root: list.root, count: list.count, built: list.built, checked: list.checked, sourceCommit: list.formal_conjectures_commit, fields: INDEX_FIELDS,
    problems: list.problems.map((q) => [q.id, q.title_text ?? q.title, q.areas, cut(q.question_text ?? "", 280), q.source.split("/blob/")[1]?.split("/").slice(1).join("/") ?? ""]),
  });
}

export function build({ all = false, dir = LIST_DIR, out = path.join(dir, "list.json") } = {}) {
  const src = JSON.parse(fs.readFileSync(path.join(dir, "problems.json"), "utf8"));
  const compiledFile = path.join(dir, "compiled.json");
  const compiled = fs.existsSync(compiledFile) ? JSON.parse(fs.readFileSync(compiledFile, "utf8")) : null;
  if (!all && !compiled) throw new Error("list/compiled.json is missing: build the statements on the Lean server first (or use --all for tests)");
  // problems that fell to an automatic tactic (backend/checker/sweep.py): the statement is not the open problem
  const weakFile = path.join(dir, "weak.json");
  const weak = fs.existsSync(weakFile) ? JSON.parse(fs.readFileSync(weakFile, "utf8")) : {};
  // left out by hand (exclude.json): a claimed solution, or the same problem in other words. One with a commit on chain stays.
  const left = JSON.parse(fs.readFileSync(path.join(ROOT, "exclude.json"), "utf8")).problems;
  let onChain = [];
  try { onChain = JSON.parse(fs.readFileSync(path.join(dir, "sync.json"), "utf8")).kept_on_chain.map((x) => x.id); } catch { /* not compared yet */ }
  // every problem somebody has committed to (publish.sh asks the chain): its checkers need the statement, whatever the sweep or a person says later
  try { onChain = [...new Set([...onChain, ...JSON.parse(fs.readFileSync(path.join(dir, "onchain.json"), "utf8"))])]; } catch { /* nothing on chain yet */ }
  const picked = [];
  let dropped = 0;
  for (const p of src.problems) {
    const errs = [...checkStatement(path.join(dir, p.lean.true)), ...checkStatement(path.join(dir, p.lean.false))];
    if (errs.length) { console.error(`✗ ${p.id}: ${[...new Set(errs)].join("; ")}`); dropped++; continue; }
    if (!all && !compiled[p.id]?.ok) { dropped++; continue; }
    if (weak[p.id]?.weak && !onChain.includes(p.id)) { dropped++; continue; }
    if (left[p.id] && !onChain.includes(p.id)) { dropped++; continue; }
    picked.push(p);
  }
  picked.sort((a, b) => a.id.localeCompare(b.id, "en", { numeric: true }));
  const items = picked.map((p) => ({ p, ...leafOf(p, dir) }));
  const tree = merkle(items.map((x) => x.leaf));
  // when the list was last compared with Formal Conjectures (tools/sync-fc.py); absent in a list that never was
  let checked = null;
  try { checked = JSON.parse(fs.readFileSync(path.join(dir, "sync.json"), "utf8")).at; } catch { /* not compared yet */ }
  const list = {
    test_only: all, built: new Date().toISOString(), checked, root: tree.root.toString("hex"), count: picked.length,
    formal_conjectures_commit: src.formal_conjectures_commit, library_sha256: src.library_sha256 ?? null, swept: Object.keys(weak).length > 0,
    hashing: "leaf = sha256(0x00|id|true|false|0), node = sha256(0x01|lower|higher), id = sha256(utf8 id), statement = sha256(file bytes)",
    problems: items.map((x, i) => ({
      id: x.p.id, id32: x.id.toString("hex"), title: x.p.title, question: x.p.question, title_text: x.p.title_text, question_text: x.p.question_text, areas: x.p.areas,
      reference: x.p.reference, source: x.p.source, theorem_true: x.p.theorem_true, theorem_false: x.p.theorem_false,
      lean: x.p.lean, statement_true: x.t.toString("hex"), statement_false: x.f.toString("hex"),
      proof: tree.proof(i).map((b) => b.toString("hex")),
    })),
  };
  fs.writeFileSync(out, JSON.stringify(list) + "\n");
  // the site's copy: small enough to load at once and search in the browser (served as list.json next to index.html)
  fs.writeFileSync(path.join(dir, "index.json"), indexOf(list) + "\n");
  return { list, dropped };
}

function verify(file) {
  const s = JSON.parse(fs.readFileSync(file, "utf8"));
  const dir = path.dirname(file);
  const root = Buffer.from(s.root, "hex");
  let bad = 0;
  const leaves = s.problems.map((q) => {
    const x = leafOf(q, dir);
    const fine = x.t.toString("hex") === q.statement_true && x.f.toString("hex") === q.statement_false &&
      x.id.toString("hex") === q.id32 && verifyProof(root, x.body, q.proof.map((h) => Buffer.from(h, "hex")));
    if (!fine) { console.log(`✗ ${q.id}`); bad++; }
    return x.leaf;
  });
  const ok = !bad && merkle(leaves).root.equals(root);
  console.log(ok ? `${s.problems.length} problems, root ${s.root} matches` : "MISMATCH");
  process.exit(ok ? 0 : 1);
}

if (process.argv[1] && path.resolve(process.argv[1]) === path.resolve(new URL(import.meta.url).pathname)) {
  const [cmd, arg] = process.argv.slice(2);
  if (cmd === "build") {
    const { list, dropped } = build({ all: arg === "--all" });
    console.log(`${list.test_only ? "TEST " : ""}list: ${list.count} problems (${dropped} left out), root ${list.root}`);
  } else if (cmd === "verify") verify(path.resolve(arg ?? path.join(LIST_DIR, "list.json")));
  else { console.log("usage: list.mjs build [--all] | verify [list.json]"); process.exit(2); }
}
