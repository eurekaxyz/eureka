// Behind the command `eureka-checker`: address, status, and the check by hand. Runs as the checker's user with its settings.
import { execFile } from "node:child_process";
import crypto from "node:crypto";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { Connection, Keypair } from "@solana/web3.js";
import { addresses, commitHash, decode, problemId } from "./chain.mjs";
import { health, oneProblemList } from "./checker-agent.mjs";

const { BACKEND, RPC_URL, PROGRAM_ID, CHECK_CMD } = process.env, api = BACKEND.replace(/\/$/, "");
const get = async (p) => { const r = await fetch(api + p); if (!r.ok) throw new Error(`${p}: ${(await r.json().catch(() => ({}))).error ?? `HTTP ${r.status}`}`); return r.json(); };
const conn = new Connection(RPC_URL, "confirmed"), A = addresses(PROGRAM_ID);

/** the statements' hashes: the chain's if somebody has committed to the problem, the site's list otherwise */
async function check(proof, id32) {
  const info = await conn.getAccountInfo(A.problem(Buffer.from(id32, "hex"))), p = info?.owner.equals(A.programId) ? decode(info.data) : null;
  const listed = p ? null : await get(`/api/problems/${id32}`), hashes = p ? { true: p.statementTrue, false: p.statementFalse } : { true: listed.hashTrue, false: listed.hashFalse };
  console.log(`statements: ${p ? "as fixed on chain" : "from the site's list, not on chain yet"}\n  true   ${hashes.true}\n  false  ${hashes.false}`);
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "eureka-check-")), file = path.join(dir, "Proof.lean");
  try {
    const list = await oneProblemList(api, id32, hashes, path.join(dir, "list")); fs.writeFileSync(file, proof);
    console.log("checking, this takes a minute or more; it waits if another check is running…");
    const out = await new Promise((done, no) => execFile(CHECK_CMD, [file, id32, hashes.true, hashes.false], { env: { ...process.env, EUREKA_LIST: list }, maxBuffer: 8 << 20 }, (e, o) => (o ? done(o) : no(e ?? new Error("no answer")))));
    const r = JSON.parse(out.trim().split("\n").pop());
    console.log(`\n${r.log}\n\n${r.error ? `NO VERDICT (${r.error})` : r.passed ? `PASSED: the statement is proved ${r.side}` : "NOT PASSED"}`);
    return r.error ? 3 : r.passed ? 0 : 1;
  } finally { fs.rmSync(dir, { recursive: true, force: true }); }
}

const [cmd, arg] = process.argv.slice(2);
try {
  if (cmd === "address") {
    console.log(Keypair.fromSecretKey(Uint8Array.from(JSON.parse(fs.readFileSync(process.env.CHECKER_KEY, "utf8")))).publicKey.toBase58());
  } else if (cmd === "status") {
    const h = await health();
    console.log(`address:   ${h.address}\nseat:      ${h.checker ? "yes, one of the three checkers" : "no: it observes, checks every proof and signs nothing"}\nbalance:   ${h.sol} SOL${h.checker && h.low ? "  LOW: a vote costs about 0.0012 SOL" : ""}\nprogram:   ${h.programId}`);
    if (h.programId !== h.liveProgramId) console.log(`ATTENTION: the site runs another program, ${h.liveProgramId}. Find out why before you change PROGRAM_ID in checker.env`);
    console.log(`waiting:   ${(await get("/api/queue")).queue.length} proofs in the queue`);
  } else if (cmd === "check") {
    const id32 = /^[0-9a-f]{64}$/.test(arg) ? arg : problemId(arg).toString("hex");
    process.exitCode = await check(fs.readFileSync(0), id32);
  } else if (cmd === "commit") {
    const r = await get(`/api/reveals/${arg}`), c = decode((await conn.getAccountInfo(A.commit(r.wallet, Buffer.from(r.hash, "hex"))))?.data ?? Buffer.alloc(8));
    if (c?.kind !== "commit") throw new Error("this commit is not on chain");
    if (commitHash(Buffer.from(r.proof), r.wallet, Buffer.from(r.salt, "hex")).toString("hex") !== c.hash) throw new Error("the published proof is not the one that was committed");
    console.log(`the proof is the one ${r.wallet} committed, sha256 ${crypto.createHash("sha256").update(r.proof).digest("hex")}`);
    process.exitCode = await check(r.proof, c.problem);
  } else process.exitCode = 2;
} catch (e) { console.error(String(e.message).replace(/api-key=[^&\s"]+/g, "api-key=…")); process.exitCode = 3; }
