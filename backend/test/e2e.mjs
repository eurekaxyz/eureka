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
import { pauseObjections, runOnce } from "../checker-agent.mjs";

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
  server = createServer({ rpcUrl: RPC, programId: programKp.publicKey.toBase58(), dataDir: path.join(tmp, "data"), revealSeconds: REVEAL, publicUrl: "https://eureka.test", listFile: LIST });
  await new Promise((r) => server.listen(PORT, r));
  const api = async (method, p, body) => { const r = await fetch(API + p, { method, headers: { "content-type": "application/json" }, body: body ? JSON.stringify(body) : undefined }); return [r.status, await r.json()]; };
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
  await assert.rejects(M[1].rule(P.id32, "reject"), /pause it first/);
  let pr = (await api("GET", `/api/problems/${P.id32}`))[1].problem;
  assert.equal(pr.clock.objections, 1);
  const guard = (k) => pauseObjections({ keypair: k, backend: API, connection: conn, programId: programKp.publicKey.toBase58(), log: () => {} });
  assert.deepEqual(await pauseObjections({ keypair: checkers[0], backend: API, connection: conn, programId: programKp.publicKey.toBase58(), autoPauses: 0, log: () => {} }), []); // past the limit it is left to the mathematicians
  const both = (await Promise.all([guard(checkers[1]), guard(checkers[2])])).flat();
  assert.ok(both.length >= 1 && both.every((x) => x === P.id32));
  await assert.rejects(M[0].pause(P.id32)); // already stopped
  assert.equal((await M[0].mark(objId, "paused")).status, "paused");
  await sleep(2500);
  [st, s] = await api("GET", `/api/problems/${P.id32}`);
  assert.equal(s.problem.clock.paused, true);
  await sleep(4000);
  const leftPaused = (await api("GET", `/api/problems/${P.id32}`))[1].problem.clock.secondsLeft;
  assert.equal(leftPaused, s.problem.clock.secondsLeft); ok("a checker's agent stops the clock on chain for an objection by itself; the backend shows it stopped");
  assert.deepEqual(await guard(checkers[1]), []);
  await M[1].rule(P.id32, "reject");
  await M[2].rule(P.id32, "reject");
  await M[2].mark(objId, "rejected");
  assert.equal((await api("GET", `/api/objections?problem=${P.id32}`))[1].objections[0].status, "rejected");
  await sleep(2500);
  [st, s] = await api("GET", `/api/problems/${P.id32}`);
  assert.equal(s.problem.clock.paused, false); assert.equal(s.rulings.length, 1); assert.equal(s.problem.clock.objections, 0);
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
  console.log(`\n${passed} checks passed`);
} finally {
  server?.close();
  validator.kill("SIGKILL");
}
