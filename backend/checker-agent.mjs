#!/usr/bin/env node
// Eureka checker agent. Each of the three checkers runs one on their own machine with their own key.
// It pulls revealed proofs from the backend, runs the check command, and if the proof passes signs the
// verdict on chain (eu:apprv) with this checker's key. The program applies a verdict at two matching votes.
//
//   CHECKER_KEY=~/eureka/checker.json BACKEND=https://api.example RPC_URL=… PROGRAM_ID=… \
//   CHECK_CMD="./check-lean.sh" node checker-agent.mjs [--once]
//
// CHECK_CMD is called as: CHECK_CMD <proof file> <problem id32> and must print one JSON line:
//   {"passed": true|false, "side": "true"|"false", "log": "..."}
// The real command (Lean + Comparator against the catalog statements) is stage 1A and runs in a sandbox
// without network. The key file never leaves this machine and is never printed.
import { execFile } from "node:child_process";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import crypto from "node:crypto";
import { Connection, Keypair, PublicKey, Transaction, ComputeBudgetProgram, sendAndConfirmTransaction } from "@solana/web3.js";
import { instructions } from "./chain.mjs";

const env = (k, d) => process.env[k] ?? d;
const expand = (p) => p.replace(/^~(?=$|\/)/, os.homedir());

export async function runOnce(opts = {}) {
  const key = opts.keypair ?? Keypair.fromSecretKey(Uint8Array.from(JSON.parse(fs.readFileSync(expand(env("CHECKER_KEY")), "utf8"))));
  const backend = (opts.backend ?? env("BACKEND", "http://127.0.0.1:8787")).replace(/\/$/, "");
  const conn = opts.connection ?? new Connection(env("RPC_URL", "http://127.0.0.1:8899"), "confirmed");
  const I = instructions(opts.programId ?? env("PROGRAM_ID"));
  const cmd = opts.checkCmd ?? env("CHECK_CMD");
  const seenFile = opts.seenFile ?? path.resolve(env("SEEN_FILE", `./checker-${key.publicKey.toBase58().slice(0, 8)}.seen.json`));
  const seen = new Set(fs.existsSync(seenFile) ? JSON.parse(fs.readFileSync(seenFile, "utf8")) : []);
  const log = opts.log ?? ((...a) => console.log(new Date().toISOString(), ...a));
  if (!cmd) throw new Error("CHECK_CMD is not set");

  const { queue } = await (await fetch(`${backend}/api/queue`)).json();
  const done = [];
  for (const item of queue) {
    if (seen.has(item.commit)) continue;
    const rec = await (await fetch(`${backend}/api/reveals/${item.commit}`)).json();
    // never trust the backend: the proof must still reproduce the on-chain hash
    const again = crypto.createHash("sha256").update(Buffer.concat([Buffer.from(rec.proof, "utf8"), Buffer.from(rec.wallet, "utf8"), Buffer.from(rec.salt, "hex")])).digest("hex");
    if (again !== rec.hash) { log("skip", item.commit, "hash mismatch"); seen.add(item.commit); continue; }
    const tmp = path.join(os.tmpdir(), `eureka-proof-${item.commit}.lean`);
    fs.writeFileSync(tmp, rec.proof);
    let result;
    try {
      result = await new Promise((resolve, reject) => execFile(cmd, [tmp, rec.problem], { timeout: Number(env("CHECK_TIMEOUT_MS", 30 * 60_000)), maxBuffer: 8 << 20 }, (err, stdout) => {
        if (err && !stdout) return reject(err);
        try { resolve(JSON.parse(String(stdout).trim().split("\n").pop())); } catch (e) { reject(new Error("check command did not print JSON")); }
      }));
    } catch (e) { log("check failed to run", item.commit, e.message); continue; } // retried next round
    finally { fs.rmSync(tmp, { force: true }); }

    const side = result.side === "false" ? "false" : "true";
    if (result.passed) {
      try {
        const tx = new Transaction().add(ComputeBudgetProgram.setComputeUnitLimit({ units: 200_000 }), I.approve({ checker: key.publicKey, author: rec.wallet, hash: rec.hash, id32: rec.problem, side }));
        const sig = await sendAndConfirmTransaction(conn, tx, [key], { commitment: "confirmed" });
        log("verdict signed", item.commit, side, sig);
      } catch (e) { log("verdict not accepted", item.commit, (e.logs ?? [e.message]).join(" | ").slice(0, 300)); }
    } else log("proof rejected", item.commit, String(result.log ?? "").slice(0, 200));

    const msg = `eureka-report:${item.commit}:${side}:${result.passed ? 1 : 0}`;
    const signature = Buffer.from(crypto.sign(null, Buffer.from(msg), crypto.createPrivateKey({ key: Buffer.concat([Buffer.from("302e020100300506032b657004220420", "hex"), Buffer.from(key.secretKey.slice(0, 32))]), format: "der", type: "pkcs8" }))).toString("base64");
    await fetch(`${backend}/api/reports`, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ commit: item.commit, checker: key.publicKey.toBase58(), side, passed: !!result.passed, log: result.log ?? "", signature }) });
    seen.add(item.commit); done.push({ commit: item.commit, passed: !!result.passed, side });
  }
  fs.writeFileSync(seenFile, JSON.stringify([...seen]));
  return done;
}

if (process.argv[1] && path.resolve(process.argv[1]) === path.resolve(new URL(import.meta.url).pathname)) {
  const once = process.argv.includes("--once");
  const loop = async () => { try { await runOnce(); } catch (e) { console.error(e.message); } if (!once) setTimeout(loop, Number(env("POLL_MS", 20_000))); };
  loop();
}
