// End-to-end on a local validator: program + backend + two checker agents + objections.
import { spawn } from "node:child_process";
import fs from "node:fs";
import os from "node:os";
import net from "node:net";
import path from "node:path";
import crypto from "node:crypto";
import assert from "node:assert/strict";
import { Connection, Keypair, LAMPORTS_PER_SOL, Transaction, ComputeBudgetProgram, sendAndConfirmTransaction } from "@solana/web3.js";
import { decode } from "../chain.mjs";
import { ops, signMessage } from "../ops.mjs";
import { instructions, commitHash, addresses } from "../chain.mjs";
import { createServer } from "../server.mjs";
import { health, holdLaunches, oneProblemList, pauseObjections, runOnce } from "../checker-agent.mjs";

const HERE = path.dirname(new URL(import.meta.url).pathname);
const SO = path.resolve(HERE, "../../program/build/eureka_launch.so");
const LIST = path.resolve(HERE, "../../catalog/list/list.json");
const RPC = "http://127.0.0.1:8899", PORT = 8799, API = `http://127.0.0.1:${PORT}`;
const WINDOW = 20, REVEAL = 8;
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), "eureka-e2e-"));
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
let passed = 0;
const ok = (name) => { passed++; console.log("  ✓", name); };

const programKp = Keypair.generate(), authority = Keypair.generate();
const checkers = [0, 1, 2].map(() => Keypair.generate()), maths = [0, 1, 2].map(() => Keypair.generate());
const alice = Keypair.generate(), bob = Keypair.generate(), carol = Keypair.generate(), dave = Keypair.generate();

fs.writeFileSync(path.join(tmp, "auth.json"), JSON.stringify([...authority.secretKey]));
const validator = spawn("solana-test-validator", ["--reset", "--quiet", "--ledger", path.join(tmp, "ledger"),
  "--upgradeable-program", programKp.publicKey.toBase58(), SO, path.join(tmp, "auth.json")], { stdio: "ignore" });
const conn = new Connection(RPC, "confirmed");
let server;
try {
  for (let i = 0; ; i++) { try { await conn.getLatestBlockhash(); break; } catch { if (i > 60) throw new Error("validator did not start"); await sleep(1000); } }
  for (const k of [authority, alice, bob, carol, dave, ...checkers, ...maths]) await conn.confirmTransaction(await conn.requestAirdrop(k.publicKey, 2 * LAMPORTS_PER_SOL), "confirmed");
  const I = instructions(programKp.publicKey), A = addresses(programKp.publicKey);
  const send = (signers, ...ixs) => sendAndConfirmTransaction(conn, new Transaction().add(ComputeBudgetProgram.setComputeUnitLimit({ units: 400_000 }), ...ixs), signers, { commitment: "confirmed" });
  console.log("local validator up, program", programKp.publicKey.toBase58());

  // ---- program setup, as admin.mjs does it
  await send([authority], I.init({ authority: authority.publicKey, admin: authority.publicKey, dbcConfig: Keypair.generate().publicKey, checkers: checkers.map((k) => k.publicKey), mathematicians: maths.map((k) => k.publicKey), objectionSeconds: WINDOW }));
  const list = JSON.parse(fs.readFileSync(LIST, "utf8"));
  await send([authority], I.list({ admin: authority.publicKey, root: list.root }));
  const [P, Q, R] = [list.problems.find((q) => q.id === "erdos-10") ?? list.problems[0], list.problems[1], list.problems[2]];
  // P is registered the way admin.mjs register does it; Q and R are left for an author's first commit to register
  await send([authority], I.problem({ payer: authority.publicKey, id32: P.id32, statementTrue: P.statement_true, statementFalse: P.statement_false, proof: P.proof }));
  ok(`config and the open list's root on chain (${list.count} problems); one problem registered`);

  // ---- backend
  server = createServer({ rpcUrl: RPC, programId: programKp.publicKey.toBase58(), dataDir: path.join(tmp, "data"), revealSeconds: REVEAL, publicUrl: "https://eureka.test", listFile: LIST, trustProxy: true });
  await new Promise((r) => server.listen(PORT, r));
  const api = async (method, p, body) => { const r = await fetch(API + p, { method, headers: { "content-type": "application/json", "x-forwarded-for": `10.0.0.${Math.floor(Math.random() * 250)}` }, body: body ? JSON.stringify(body) : undefined }); return [r.status, await r.json()]; };
  let [st, s] = await api("GET", "/api/list");
  assert.equal(st, 200); assert.equal(s.count, list.count); assert.equal(s.problems.length, list.count); assert.equal(s.fields[0], "id"); assert.equal(s.problems[0][0], list.problems[0].id); assert.equal(s.problems[0][1], list.problems[0].title_text);
  const etag = (await fetch(API + "/api/list")).headers.get("etag");
  assert.equal((await fetch(API + "/api/list", { headers: { "if-none-match": etag } })).status, 304);
  ok(`GET /api/list: all ${list.count} open problems (id, title, areas, question); unchanged list answers 304`);
  [st, s] = await api("GET", "/api/state");
  assert.equal(st, 200); assert.equal(s.config.listSynced, true); assert.equal(s.problems.length, 1); assert.equal(s.problems[0].id, P.id); assert.equal(s.problems[0].status, "open");
  ok("GET /api/state: the chain has the file's root; the one registered problem is open");
  [st, s] = await api("GET", `/api/problems/${R.id}`);
  assert.equal(st, 200); assert.equal(s.problem.registered, false); assert.equal(s.problem.status, "open"); assert.equal(s.id32, R.id32);
  assert.ok(s.statementTrue.includes(`theorem _root_.${R.theorem_true}`) && s.statementFalse.includes(`theorem _root_.${R.theorem_false}`));
  assert.equal(crypto.createHash("sha256").update(s.statementTrue).digest("hex"), R.statement_true);
  ok("GET /api/problems/<id>: both Lean statements, hashes as in the list; an untouched problem is open and not on chain yet");
  {
    const page = await fetch(`${API}/problems/${R.id}`), html = await page.text();
    assert.equal(page.status, 200); assert.ok(html.includes(`<meta property="og:image" content="https://eureka.test/og/${R.id}.png">`) && html.includes(`https://eureka.test/problems/${R.id}`));
    assert.equal((html.match(/og:title/g) ?? []).length, 1);
    const png = await fetch(`${API}/og/${R.id}.png`), b = Buffer.from(await png.arrayBuffer());
    assert.equal(png.headers.get("content-type"), "image/png"); assert.equal(b.readUInt32BE(16), 1200); assert.equal(b.readUInt32BE(20), 630);
    const gone = await fetch(`${API}/problems/not-on-the-list`, { redirect: "manual" }); assert.equal(gone.status, 302); assert.equal(gone.headers.get("location"), "/problems");
    const other = createServer({ rpcUrl: "http://127.0.0.1:1", programId: programKp.publicKey.toBase58(), dataDir: path.join(tmp, "data2"), listFile: LIST });
    await new Promise((r) => other.listen(0, r));
    const d = await (await fetch(`http://127.0.0.1:${other.address().port}/api/problems/${R.id}`)).json(); other.close();
    assert.equal(d.chain, false); assert.equal(d.problem, null); assert.ok(d.statementTrue);
  }
  for (const bad of ["//", "//[/api/health", "/api/%zz", "/problems/%E0%A4%A", "/api/problems/__proto__"]) {
    const line = await new Promise((r) => { let d = ""; const c = net.connect(PORT, "127.0.0.1", () => c.write(`GET ${bad} HTTP/1.1\r\nHost: x\r\nConnection: close\r\n\r\n`)); c.on("data", (x) => (d += x)); c.on("close", () => r(d.split("\r\n")[0])); });
    assert.match(line, /^HTTP\/1\.1 (302|4\d\d)/, `${bad}: ${line}`);
  }
  assert.equal((await api("GET", "/api/health"))[0], 200);
  ok("malformed addresses get an error answer and do not stop the server");
  ok("/problems/<id>: the site's page with the problem's title and a 1200x630 picture; one that is not listed leads to the list; the text is served with no Solana node");
  const meta = { name: "Fifth powers", symbol: "FIVE", uri: "https://eureka.example/five.json" };
  const proofA = "theorem eureka_erdos_10 : ... := by\n  -- eureka-test-pass\n  nlinarith [...]\n";
  const saltA = crypto.randomBytes(32);
  const hashA = commitHash(Buffer.from(proofA), alice.publicKey, saltA).toString("hex");
  await send([alice], I.commit({ author: alice.publicKey, hash: hashA, id32: P.id32, ...meta }));
  ok("Alice commits from her wallet");


  // ---- the site's path with a wallet: picture and metadata, then an unsigned commit transaction the wallet signs
  const png = "data:image/png;base64," + "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==";

  let res; [st, res] = await api("POST", "/api/metadata", { name: "Fives and threes", symbol: "five3", image: png, problem: Q.id32 });
  assert.equal(st, 201); assert.match(res.uri, /^https:\/\/eureka\.test\/meta\/[0-9a-f]{32}\.json$/);
  const metaFile = await (await fetch(API + new URL(res.uri).pathname)).json();
  assert.equal(metaFile.symbol, "FIVE3"); assert.match(metaFile.image, /\.png$/);
  [st] = await api("POST", "/api/metadata", { name: "x", symbol: "X", image: "data:text/html;base64,PGgxPg==", problem: Q.id32 });
  assert.equal(st, 400);
  ok("the coin's picture and metadata are stored and served; a non-image upload is refused");
  const proofD = "theorem eureka_q : ... := by\n  -- eureka-test-pass\n", saltD = crypto.randomBytes(32);
  const hashD = commitHash(Buffer.from(proofD), dave.publicKey, saltD).toString("hex");
  [st, res] = await api("POST", "/api/tx/commit", { wallet: dave.publicKey.toBase58(), hash: hashD, problem: Q.id32, name: "Fives and threes", symbol: "FIVE3", uri: metaFile.image.replace(/[^/]+$/, "") + "x.json" });
  assert.equal(st, 200); assert.equal(res.registers, true);
  const txD = Transaction.from(Buffer.from(res.transaction, "base64"));
  assert.ok(Buffer.from(res.transaction, "base64").length + 64 <= 1232, "fits in one Solana transaction with the signature");
  assert.ok(txD.feePayer.equals(dave.publicKey)); assert.equal(txD.signatures.filter((x) => x.signature).length, 0);
  txD.partialSign(dave); // in the browser the wallet does this
  const sigD = await conn.sendRawTransaction(txD.serialize());
  await conn.confirmTransaction(sigD, "confirmed");
  [st, res] = await api("GET", `/api/tx/${sigD}`); assert.equal(st, 200); assert.ok(["confirmed", "finalized"].includes(res.status));
  const cD = decode((await conn.getAccountInfo(A.commit(dave.publicKey, Buffer.from(hashD, "hex")))).data);
  assert.equal(cD.author.toBase58(), dave.publicKey.toBase58()); assert.equal(cD.symbol, "FIVE3");
  [st] = await api("POST", "/api/tx/commit", { wallet: dave.publicKey.toBase58(), hash: hashD, problem: Q.id32, name: "Fives and threes", symbol: "FIVE3", uri: "https://eureka.test/meta/x.json" });
  assert.equal(st, 409);
  [st] = await api("POST", "/api/tx/launch", { payer: dave.publicKey.toBase58(), problem: Q.id32 });
  assert.equal(st, 409);
  assert.equal((await api("GET", "/api/state"))[1].problems.length, 2);
  ok("first commit on a problem nobody touched: one transaction registers it (Merkle proof) and commits; the wallet signs it; launch of an open problem is refused");
  // while a list update is on its way to the chain, a first commit waits (registered problems are not affected)
  await send([authority], I.list({ admin: authority.publicKey, root: crypto.randomBytes(32).toString("hex") }));
  [st] = await api("POST", "/api/tx/commit", { wallet: dave.publicKey.toBase58(), hash: crypto.randomBytes(32).toString("hex"), problem: R.id32, name: "R", symbol: "R", uri: "https://eureka.test/meta/r.json" });
  assert.equal(st, 503);
  [st] = await api("POST", "/api/tx/commit", { wallet: dave.publicKey.toBase58(), hash: crypto.randomBytes(32).toString("hex"), problem: P.id32, name: "P", symbol: "P", uri: "https://eureka.test/meta/p.json" });
  assert.equal(st, 200);
  await send([authority], I.list({ admin: authority.publicKey, root: list.root }));
  ok("while the chain has another list root, a new problem cannot be registered (503); registered ones still take commits");

  // ---- reveal: the checks
  [st] = await api("POST", "/api/reveal", { wallet: alice.publicKey.toBase58(), hash: hashA, salt: crypto.randomBytes(32).toString("hex"), proof: proofA });
  assert.equal(st, 422); ok("a reveal with the wrong salt is refused (422)");
  [st] = await api("POST", "/api/reveal", { wallet: bob.publicKey.toBase58(), hash: commitHash(Buffer.from(proofA), bob.publicKey, saltA).toString("hex"), salt: saltA.toString("hex"), proof: proofA });
  assert.equal(st, 404); ok("a reveal with no commit on chain is refused (404)");
  [st] = await api("POST", "/api/reveal", { wallet: alice.publicKey.toBase58(), hash: hashA, salt: saltA.toString("hex"), proof: "x".repeat(600 * 1024) });
  assert.equal(st, 413); ok("an oversized proof is refused (413)");
  [st, res] = await api("POST", "/api/reveal", { wallet: alice.publicKey.toBase58(), hash: hashA, salt: saltA.toString("hex"), proof: proofA });
  assert.equal(st, 201); const commitA = res.commit;
  [st] = await api("POST", "/api/reveal", { wallet: alice.publicKey.toBase58(), hash: hashA, salt: saltA.toString("hex"), proof: proofA });
  assert.equal(st, 409);
  [st, res] = await api("GET", `/api/reveals/${commitA}`); assert.equal(res.proof, proofA);
  ok("the right reveal is taken once, and the proof is public");

  // ---- a late reveal: Bob commits, waits past the reveal window
  const proofB = "theorem eureka_erdos_10 : ... := by\n  -- eureka-test-pass\n";
  const saltB = crypto.randomBytes(32), hashB = commitHash(Buffer.from(proofB), bob.publicKey, saltB).toString("hex");
  await send([bob], I.commit({ author: bob.publicKey, hash: hashB, id32: P.id32, ...meta }));
  // ---- Carol's proof does not pass the check
  const proofC = "theorem eureka_erdos_10 : ... := by\n  sorry\n", saltC = crypto.randomBytes(32), hashC = commitHash(Buffer.from(proofC), carol.publicKey, saltC).toString("hex");
  await send([carol], I.commit({ author: carol.publicKey, hash: hashC, id32: P.id32, ...meta }));
  [st] = await api("POST", "/api/reveal", { wallet: carol.publicKey.toBase58(), hash: hashC, salt: saltC.toString("hex"), proof: proofC });
  assert.equal(st, 201);

  // ---- checkers
  [st, res] = await api("GET", "/api/queue"); assert.equal(res.queue.length, 2);
  const agent = (k) => runOnce({ keypair: k, backend: API, connection: conn, programId: programKp.publicKey.toBase58(), checkCmd: path.join(HERE, "fake-check.sh"), seenFile: path.join(tmp, `seen-${k.publicKey.toBase58()}.json`), log: (...a) => console.log('     agent:', ...a.slice(1).map(String)) });
  // a machine without a seat observes: it checks, gets the statements that are on chain, and signs nothing
  {
    const bystander = Keypair.generate(), saw = path.join(tmp, "saw.json"), look = path.join(tmp, "look.sh"), log = [];
    fs.writeFileSync(look, `#!/bin/bash\n[ -f "${saw}" ] || { cat "$EUREKA_LIST"; cat "$(dirname "$EUREKA_LIST")/true.lean"; } > "${saw}"\nexec "${path.join(HERE, "fake-check.sh")}" "$@"\n`, { mode: 0o755 });
    const o = { keypair: bystander, backend: API, connection: conn, programId: programKp.publicKey.toBase58(), checkCmd: look, seenFile: path.join(tmp, "bystander.json"), log: (...a) => log.push(a.join(" ")) };
    assert.deepEqual((await runOnce(o)).map((d) => [d.passed, d.observed]).sort(), [[false, true], [true, true]]);
    assert.deepEqual(await runOnce(o), []); assert.deepEqual(await pauseObjections(o), []); assert.deepEqual(await holdLaunches(o), []);
    const [l1, ...rest] = fs.readFileSync(saw, "utf8").split("}]}"); assert.equal(JSON.parse(l1 + "}]}").problems[0].statement_true, P.statement_true);
    assert.equal(crypto.createHash("sha256").update(rest.join("}]}")).digest("hex"), P.statement_true);
    assert.equal(fs.readdirSync(os.tmpdir()).filter((x) => x.startsWith(`eureka-proof-`) && x.includes(`-${process.pid}.`)).length, 0);
    [st, res] = await api("GET", `/api/reveals/${commitA}`); assert.equal(res.reports.length, 0); assert.equal(await conn.getAccountInfo(A.verdict(A.commit(alice.publicKey, Buffer.from(hashA, "hex")))), null);
    const h = await health(o), c = await health({ ...o, keypair: checkers[0] }); assert.deepEqual([h.checker, h.sol, c.checker, c.low, c.programId === c.liveProgramId], [false, 0, true, false, true]);
    await assert.rejects(oneProblemList(API, P.id32, { true: P.statement_true, false: "0".repeat(64) }, path.join(tmp, "no")), /not the one on chain/); assert.equal(fs.existsSync(path.join(tmp, "no")), false);
    ok("a machine without a seat observes: it checks against the statements that are on chain and signs nothing; a statement with another hash is refused");
  }
  // the Solana node is down when checker 1 has its result: the vote must not be lost, and the proof is not checked again
  let ran = 0, sends = 0;
  const counted = path.join(tmp, "counted.sh"), counter = path.join(tmp, "ran");
  fs.writeFileSync(counted, `#!/bin/bash\necho x >> "${counter}"\nexec "${path.join(HERE, "fake-check.sh")}" "$@"\n`, { mode: 0o755 });
  const broken = new Proxy(conn, { get: (o, k) => (k === "sendTransaction" || k === "sendRawTransaction" ? async () => { sends++; throw new Error("failed to send transaction: fetch failed"); } : typeof o[k] === "function" ? o[k].bind(o) : o[k]) });
  const first = { keypair: checkers[0], backend: API, programId: programKp.publicKey.toBase58(), checkCmd: counted, seenFile: path.join(tmp, `seen-${checkers[0].publicKey.toBase58()}.json`), log: () => {} };
  fs.writeFileSync(first.seenFile, JSON.stringify([commitA])); // the old format, with a commit wrongly marked as handled
  assert.deepEqual((await runOnce({ ...first, connection: broken })).map((d) => d.passed), [false]); // only the rejected one is finished
  ran = fs.readFileSync(counter, "utf8").length; assert.ok(sends >= 1);
  let done = await agent(checkers[0]);
  assert.deepEqual(done.map((d) => d.passed), [true]); assert.equal(fs.readFileSync(counter, "utf8").length, ran);
  assert.deepEqual(await agent(checkers[0]), []);
  // a vote that did land although the answer got lost: the next try finds it on chain and moves on
  fs.writeFileSync(first.seenFile, "{}");
  assert.equal((await agent(checkers[0])).length, 2);
  ok("a checker's vote survives a dead Solana node: sent on the next pass, the proof is not checked twice, a vote already on chain counts");
  await sleep(2500);
  [st, s] = await api("GET", `/api/problems/${P.id32}`);
  assert.equal(s.problem.status, "open"); assert.equal(s.commits.find((c) => c.author === alice.publicKey.toBase58()).verdict.votes, 1);
  ok("checker 1 passes Alice's proof and rejects Carol's; one vote is not enough");
  await agent(checkers[2]);
  await sleep(2500);
  [st, s] = await api("GET", `/api/problems/${P.id32}`);
  assert.equal(s.problem.status, "claimed"); assert.equal(s.problem.claim.author, alice.publicKey.toBase58());
  assert.ok(s.problem.clock.secondsLeft > 0 && s.problem.clock.secondsLeft <= WINDOW);
  [st, res] = await api("GET", `/api/reveals/${commitA}`); assert.equal(res.reports.length, 2); assert.ok(res.reports.every((r) => r.passed));
  ok("checker 3 agrees: the verdict is applied on chain, Alice holds the problem, the clock runs; both reports are signed and stored");
  [st] = await api("POST", "/api/reports", { commit: commitA, checker: bob.publicKey.toBase58(), side: "true", passed: true, signature: "AAAA" });
  assert.equal(st, 403); ok("a report from someone who is not a checker is refused (403)");

  // ---- Bob's late reveal
  await sleep((REVEAL + 2) * 1000);
  [st, res] = await api("POST", "/api/reveal", { wallet: bob.publicKey.toBase58(), hash: hashB, salt: saltB.toString("hex"), proof: proofB });
  assert.equal(st, 410); ok("a reveal after the reveal window is refused (410): the commit drops out");

  // ---- objections
  [st] = await api("POST", "/api/objections", { problem: P.id32, reason: "because", text: "x".repeat(30) });
  assert.equal(st, 400);
  [st, res] = await api("POST", "/api/objections", { problem: P.id32, reason: "already_proved", text: "This exact inequality appears in a 2019 olympiad shortlist with a full proof.", links: ["https://example.org/shortlist-2019.pdf"], contact: "me@example.org" });
  assert.equal(st, 201); assert.equal(res.contact, undefined);
  [st, res] = await api("GET", `/api/objections?problem=${P.id32}`); assert.equal(res.objections.length, 1); assert.equal(res.objections[0].contact, undefined);
  // the contact must not be in any public answer
  for (const p of [`/api/problems/${P.id32}`, `/api/problems/${P.id}`, "/api/objections", `/api/objections?problem=${P.id32}`, "/api/state", "/api/queue", `/api/reveals/${commitA}`]) {
    const raw = await (await fetch(API + p)).text(); assert.ok(!raw.includes("me@example.org") && !raw.includes('"contact"'), `${p} shows the contact`);
  }
  assert.equal((await api("GET", `/api/problems/${P.id32}`))[1].objections.length, 1);
  ok("an objection is taken and listed in public, without the objector's contact in any public answer");
  const M = maths.map((k) => ops({ connection: conn, programId: programKp.publicKey.toBase58(), backend: API, keypair: k }));
  const objId = res.objections[0].id;
  const mine = await M[0].objections(P.id32);
  assert.equal(mine.length, 1); assert.equal(mine[0].contact, "me@example.org");
  const ts = Math.floor(Date.now() / 1000);
  [st] = await api("POST", "/api/objections/private", { mathematician: alice.publicKey.toBase58(), ts, signature: signMessage(alice, `eureka-objections:${ts}`) });
  assert.equal(st, 403);
  [st] = await api("POST", "/api/objections/private", { mathematician: maths[1].publicKey.toBase58(), ts, signature: signMessage(alice, `eureka-objections:${ts}`) });
  assert.equal(st, 401);
  ok("ops.mjs: a mathematician sees the objection with its contact; anyone else is refused, a forged signature too");
  await assert.rejects(M[1].rule(P.id32, "reject", { reason: "too early" }), /pause it first/);
  let pr = (await api("GET", `/api/problems/${P.id32}`))[1].problem;
  assert.equal(pr.clock.objections, 1);
  const guard = (k) => pauseObjections({ keypair: k, backend: API, connection: conn, programId: programKp.publicKey.toBase58(), log: () => {} });
  assert.deepEqual(await pauseObjections({ keypair: checkers[0], backend: API, connection: conn, programId: programKp.publicKey.toBase58(), autoPauses: 0, log: () => {} }), []); // past the limit it is left to the mathematicians
  const both = (await Promise.all([guard(checkers[1]), guard(checkers[2])])).flat();
  assert.ok(both.length >= 1 && both.every((x) => x === P.id32));
  await assert.rejects(M[0].pause(P.id32)); // already stopped
    await sleep(2500);
  [st, s] = await api("GET", `/api/problems/${P.id32}`);
  assert.equal(s.problem.clock.paused, true);
  await sleep(4000);
  const leftPaused = (await api("GET", `/api/problems/${P.id32}`))[1].problem.clock.secondsLeft;
  assert.equal(leftPaused, s.problem.clock.secondsLeft); ok("a checker's agent stops the clock on chain for an objection by itself; the backend shows it stopped");
  assert.deepEqual(await guard(checkers[1]), []);
  // a second objection comes in while the clock is already stopped for the first
  [st, res] = await api("POST", "/api/objections", { problem: P.id32, reason: "not_authors", text: "This is word for word the proof I posted on the forum last week.", links: ["https://example.org/post"] });
  assert.equal(st, 201); const obj2 = res.id;
  await assert.rejects(M[1].rule(P.id32, "reject"), /--reason/);
  await assert.rejects(M[1].rule(P.id32, "reject", { reason: "The shortlist has a weaker bound." }), /name the ones you answer/);
  await assert.rejects(M[1].rule(P.id32, "reopen", { reason: "It was proved in 2019.", ids: [objId] }), /--vote close/);
  // only what is on chain counts: a decision whose vote never got there is not shown and answers nothing
  await assert.rejects(ops({ connection: broken, programId: programKp.publicKey.toBase58(), backend: API, keypair: maths[0] }).rule(P.id32, "reject", { reason: "This vote will not reach the chain.", ids: "all" }));
  const forged = { mathematician: maths[0].publicKey.toBase58(), problem: P.id32, round: s.problem.clock.round, vote: "reject", objections: [objId], reason: "written by somebody else" };
  assert.equal((await api("POST", "/api/decisions", { ...forged, signature: signMessage(alice, "x") }))[0], 401);
  assert.equal((await api("POST", "/api/decisions", { ...forged, mathematician: alice.publicKey.toBase58(), signature: signMessage(alice, "x") }))[0], 403);
  await M[1].rule(P.id32, "reject", { reason: "The shortlist has a weaker bound: it does not give this inequality.", ids: [objId] });
  assert.equal((await api("GET", `/api/objections?problem=${P.id32}`))[1].objections[0].status, "open"); // one voice is not a decision
  await M[2].rule(P.id32, "reject", { reason: "Agreed, the 2019 bound is weaker.", ids: [objId] });
  await sleep(2500);
  [st, res] = await api("GET", `/api/objections?problem=${P.id32}`);
  assert.deepEqual(res.objections.map((o) => o.status), ["rejected", "open"]);
  assert.deepEqual(res.objections[0].decision.votes.map((v) => v.reason).sort(), ["Agreed, the 2019 bound is weaker.", "The shortlist has a weaker bound: it does not give this inequality."]);
  assert.equal((await api("GET", `/api/problems/${P.id32}`))[1].decisions.length, 2);
  [st, s] = await api("GET", `/api/problems/${P.id32}`); assert.equal(s.problem.clock.paused, false); assert.equal(s.problem.clock.objections, 1);
  assert.equal((await api("POST", "/api/tx/launch", { payer: dave.publicKey.toBase58(), problem: P.id32 }))[0], 409);
  assert.deepEqual(await guard(checkers[1]), [P.id32]); // the second objection stops the clock again: nobody has answered it
  await sleep(2500);
  await M[0].rule(P.id32, "reject", { reason: "The forum post is by the same person, same key." });
  await M[1].rule(P.id32, "reject", { reason: "Same author, the post says so." });
  assert.equal((await api("POST", "/api/decisions", { ...forged, round: s.problem.clock.round, signature: signMessage(maths[0], "x") }))[0], 401);
  ok("the reasons of a decision are public once the votes are on chain; an objection made during a pause is not lost: it stops the clock again until it is answered too");
  assert.equal((await api("GET", `/api/objections?problem=${P.id32}`))[1].objections[0].status, "rejected");
  await sleep(2500);
  [st, s] = await api("GET", `/api/problems/${P.id32}`);
  assert.equal(s.problem.clock.paused, false); assert.equal(s.rulings.length, 2); assert.equal(s.problem.clock.objections, 0); assert.equal(s.problem.clock.rejectedRounds, 2);
  assert.deepEqual(await guard(checkers[1]), []); // a decided objection does not stop it again
  ok("two mathematicians reject the objection through ops.mjs; the clock runs on and the objection shows as rejected");
  [st] = await api("GET", `/api/coins/${P.id32}`); assert.equal(st, 409);
  [st] = await api("POST", "/api/tx/claim", { wallet: alice.publicKey.toBase58(), problem: P.id32 }); assert.equal(st, 409);
  await sleep((s.problem.clock.secondsLeft + 3) * 1000);
  [st, res] = await api("POST", "/api/objections", { problem: P.id32, reason: "not_authors", text: "Too late, but trying anyway to object here." });
  assert.equal(st, 409); ok("after the 60 minutes (20 s here) objections are closed");
  [st, s] = await api("GET", "/api/state");
  assert.equal(s.problems.find((p) => p.id32 === P.id32).clock.secondsLeft, 0); assert.equal(s.problems.find((p) => p.id32 === P.id32).clock.launchIn, 0);
  ok("GET /api/state: the claim is ready to launch (launch itself is covered by the LiteSVM tests on Meteora)");

  [st, res] = await api("POST", "/api/tx/launch", { payer: dave.publicKey.toBase58(), problem: P.id32 });
  assert.equal(st, 200); assert.equal(res.author, alice.publicKey.toBase58()); assert.equal(res.mint, A.mint(Buffer.from(P.id32, "hex")).toBase58());
  const txL = Transaction.from(Buffer.from(res.transaction, "base64"));
  assert.ok(txL.instructions.some((x) => x.programId.equals(programKp.publicKey)));
  ok("after the window the backend builds the launch transaction for anyone to sign (same instruction as the Meteora tests)");
  // ---------- one after another on one problem: the order of the commits decides, whatever is checked first
  {
    const id = R.id32, body = (n) => `theorem eureka_r : ... := by\n  -- eureka-test-pass ${n}\n`, make = async (k, n) => {
      const salt = crypto.randomBytes(32), proof = body(n), hash = commitHash(Buffer.from(proof), k.publicKey, salt).toString("hex");
      const [c, j] = await api("POST", "/api/tx/commit", { wallet: k.publicKey.toBase58(), hash, problem: id, name: n, symbol: "NXT", uri: "https://eureka.test/meta/x.json" });
      assert.equal(c, 200); assert.equal(j.revealSeconds, REVEAL); assert.equal(j.revealBy, undefined); const tx = Transaction.from(Buffer.from(j.transaction, "base64")); tx.partialSign(k);
      await conn.confirmTransaction(await conn.sendRawTransaction(tx.serialize()), "confirmed"); await sleep(1500);
      return { k, hash, reveal: async () => { const [c, j] = await api("POST", "/api/reveal", { wallet: k.publicKey.toBase58(), hash, salt: salt.toString("hex"), proof }); assert.equal(c, 201); return j.commit; } };
    };
    const view = async () => (await api("GET", `/api/problems/${id}`))[1].problem, look = async (x) => (await api("GET", `/api/commits/${x.k.publicKey.toBase58()}/${x.hash}`))[1];
    assert.equal((await look({ k: alice, hash: "0".repeat(64) })).onChain, false);
    const a = await make(alice, "first"), b = await make(bob, "second");
    const seen = await look(a); assert.equal(seen.onChain, true); assert.equal(seen.revealed, false); assert.equal(seen.revealBy, seen.time + REVEAL);
    ok("GET /api/commits: a commit's own time on chain and its deadline for the reveal, counted from that moment");
    const cb = await b.reveal(); await a.reveal();
    // the checkers get to Bob's first: a check that cannot run is no verdict, and says nothing about the proof
    const only = (which, cmd = "") => { const f = path.join(tmp, "only.sh"); fs.writeFileSync(f, `#!/bin/bash\ngrep -q "eureka-test-pass ${which}" "$1" || { ${cmd || `echo '{"error":"setup","log":"another machine fault"}'`}; exit 0; }\necho "$2 $3 $4" > "${tmp}/args"\nexec "${path.join(HERE, "fake-check.sh")}" "$1"\n`, { mode: 0o755 }); return f; };
    const run = (k, cmd) => runOnce({ keypair: k, backend: API, connection: conn, programId: programKp.publicKey.toBase58(), checkCmd: cmd, seenFile: path.join(tmp, `n-${k.publicKey.toBase58()}.json`), log: () => {} });
    await run(checkers[0], only("second")); await run(checkers[1], only("second")); await sleep(2500);
    assert.equal(fs.readFileSync(path.join(tmp, "args"), "utf8").trim(), `${id} ${R.statement_true} ${R.statement_false}`);
    let p = await view(); assert.equal(p.claim.author, bob.publicKey.toBase58()); assert.equal(p.clock.earlier, 1);
    assert.equal((await look(a)).rejections, 0); assert.equal((await look(a)).inQueue, true); assert.equal((await look(b)).holds, true);
    ok("a checker whose machine fails reports nothing and signs nothing; it gets the statement hashes that are fixed on chain");
    // nearly at the end of Bob's hour: the checker holds the launch for Alice's earlier commit
    const hold = (k, ahead) => holdLaunches({ keypair: k, backend: API, connection: conn, programId: programKp.publicKey.toBase58(), seenFile: path.join(tmp, `n-${k.publicKey.toBase58()}.json`), ahead, log: () => {} });
    assert.deepEqual(await hold(checkers[0], 1), []);
    await sleep(Math.max(0, p.clock.launchIn - 4) * 1000); const before = (await view()).clock.readyAt;
    assert.deepEqual(await hold(checkers[0], 10), [id]); await sleep(2500);
    assert.ok((await view()).clock.readyAt > before);
    assert.equal((await api("POST", "/api/tx/launch", { payer: dave.publicKey.toBase58(), problem: id }))[0], 409);
    ok("while an earlier commit is still being checked, the checkers hold the later claim's launch back on chain");
    // the machines work again
    const soon = (k) => { const f = path.join(tmp, `n-${k.publicKey.toBase58()}.json`), j = JSON.parse(fs.readFileSync(f)); for (const x of Object.values(j)) delete x.notBefore; fs.writeFileSync(f, JSON.stringify(j)); };
    soon(checkers[0]); soon(checkers[1]); await run(checkers[0], only("first")); await run(checkers[1], only("first")); await sleep(2500);
    p = await view(); assert.equal(p.claim.author, alice.publicKey.toBase58()); assert.equal((await api("GET", "/api/queue"))[1].queue.length, 0);
    [st, res] = await api("POST", "/api/objections", { problem: id, reason: "not_authors", text: "This proof was taken from Bob, here is his repository." }); assert.equal(st, 201);
    assert.deepEqual(await guard(checkers[2]), [id]); await sleep(2500);
    await M[0].rule(id, "reopen", { reason: "Bob's repository is older and has this very file." }); await M[2].rule(id, "reopen", { reason: "Copied, the comments are Bob's." }); await sleep(2500);
    const gone = await look(a); assert.equal(gone.withdrawn, true); assert.equal(gone.decisions.length, 2); assert.equal((await view()).status, "open");
    assert.equal((await api("GET", `/api/objections?problem=${id}`))[1].objections[0].status, "upheld");
    [st, res] = await api("GET", "/api/queue"); assert.deepEqual(res.queue.map((q) => [q.commit, q.passed]), [[cb, true]]);
    assert.deepEqual((await run(checkers[1], only("nothing"))).map((d) => d.again), [true]); await sleep(2500);
    p = await view(); assert.equal(p.claim.author, bob.publicKey.toBase58()); assert.equal((await api("GET", "/api/queue"))[1].queue.length, 0);
    ok("the earlier claim is withdrawn: the next in line gets the problem back by itself, its proof is not checked again");
    // a proof that never finishes: three runs without a result are the end of it
    const c = await make(carol, "endless"); // later than Bob, so take Bob's claim away first
    [st, res] = await api("POST", "/api/objections", { problem: id, reason: "not_authors", text: "And Bob took it from someone else as well, see here." }); assert.equal(st, 201); await guard(checkers[2]); await sleep(2500);
    await c.reveal(); for (const m of [M[0], M[1]]) await m.rule(id, "reopen", { reason: "Neither is Bob's, it is from a paper." }); await sleep(2500);
    const heavy = only("nothing", `echo '{"error":"resources","log":"timed out after 3600 s"}'`);
    for (const k of [checkers[0], checkers[1]]) { assert.deepEqual(await run(k, heavy), []); soon(k); assert.deepEqual(await run(k, heavy), []); soon(k); assert.deepEqual((await run(k, heavy)).map((d) => d.passed), [false]); }
    const end = await look(c); assert.equal(end.rejections, 2); assert.equal(end.inQueue, false); assert.match(end.log, /3 runs ended without a result/);
    ok("a proof that runs out of time three times is turned down, and its author sees why");
  }
  console.log(`\n${passed} checks passed`);
} finally {
  server?.close();
  validator.kill("SIGKILL");
}
