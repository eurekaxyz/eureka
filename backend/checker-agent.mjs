#!/usr/bin/env node
// Eureka checker agent. Each of the three checkers runs one on their own machine with their own key.
// It pulls revealed proofs from the backend, runs the check command, and if the proof passes signs the
// verdict on chain (eu:apprv) with this checker's key. The program applies a verdict at two matching votes.
// It also stops the clock on chain (eu:pause) as soon as someone objects to a claim, and holds a launch back (eu:hold_)
// while an earlier commit on the same problem is still being checked.
//
//   CHECKER_KEY=~/eureka/checker.json BACKEND=https://api.example RPC_URL=… PROGRAM_ID=… \
//   CHECK_CMD="./check-lean.sh" node checker-agent.mjs [--once]
//
// CHECK_CMD is called as: CHECK_CMD <proof file> <problem id32> <hash of statement "true"> <hash of "false">, the hashes as
// they are fixed on chain, and must print one JSON line:
//   {"passed": true|false, "side": "true"|"false", "log": "..."}      the proof was judged
//   {"error": "setup", "log": "..."}       something is wrong with this machine: no verdict, tried again until it works
//   {"error": "resources", "log": "..."}   out of time or memory: tried HEAVY_TRIES times, then the proof counts as not passed
// The real command (checker/check-lean.py: Lean's comparator against the listed statement) runs in a sandbox without
// network. The key file never leaves this machine and is never printed.
//
// EUREKA_LIST names the problem list on this machine. Without it (the kit in ../checker) the agent asks the backend for the
// two statements, takes them only if their hashes are the ones on chain, and hands CHECK_CMD a list of that one problem.
//
// A key that is not one of the three checkers on chain observes: it checks every proof and logs the result, and signs nothing.
import { execFile } from "node:child_process";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import crypto from "node:crypto";
import { Connection, Keypair, PublicKey, Transaction, ComputeBudgetProgram, sendAndConfirmTransaction } from "@solana/web3.js";
import { decode, instructions } from "./chain.mjs";

const env = (k, d) => process.env[k] ?? d;
const expand = (p) => p.replace(/^~(?=$|\/)/, os.homedir());

const programError = (e) => { const m = /custom program error: 0x([0-9a-f]+)/i.exec([e.message, ...(e.logs ?? e.transactionLogs ?? [])].join("\n")); return m ? parseInt(m[1], 16) : null; };
const E = { AlreadyVoted: 15, Withdrawn: 16, NotClaimed: 18, Paused: 24, WindowOver: 25, NothingToHoldFor: 27 };
const HEAVY_TRIES = 3;

function setup(opts) {
  const key = opts.keypair ?? Keypair.fromSecretKey(Uint8Array.from(JSON.parse(fs.readFileSync(expand(env("CHECKER_KEY")), "utf8"))));
  return {
    key, backend: (opts.backend ?? env("BACKEND", "http://127.0.0.1:8787")).replace(/\/$/, ""),
    conn: opts.connection ?? new Connection(env("RPC_URL", "http://127.0.0.1:8899"), "confirmed"),
    I: instructions(opts.programId ?? env("PROGRAM_ID")),
    log: opts.log ?? ((...a) => console.log(new Date().toISOString(), ...a.map((x) => String(x).replace(/api-key=[^&\s"]+/g, "api-key=…")))),
  };
}
const seenFileOf = (opts, key) => opts.seenFile ?? path.resolve(env("SEEN_FILE", `./checker-${key.publicKey.toBase58().slice(0, 8)}.seen.json`));
const readSeen = (f) => { try { const s = JSON.parse(fs.readFileSync(f, "utf8")); return s && typeof s === "object" && !Array.isArray(s) ? s : {}; } catch { return {}; } }; // first run, or the old format (a plain list): check again
const sha = (s) => crypto.createHash("sha256").update(s).digest("hex");
const getJson = async (url) => { const r = await fetch(url); if (!r.ok) throw new Error(`${new URL(url).pathname}: HTTP ${r.status}`); return r.json(); };

// is this key one of the three on chain? (it can only change with the program's config, so a yes is kept)
const members = new Map();
async function isChecker({ conn, I, key }) {
  const id = `${I.A.config.toBase58()} ${key.publicKey.toBase58()}`;
  if (!members.get(id)) { const c = await conn.getAccountInfo(I.A.config, "confirmed"); members.set(id, !!c && !!decode(c.data)?.checkers?.some((k) => k.equals(key.publicKey))); }
  return members.get(id);
}

// The two statements of one problem, from the backend, as a list of one for CHECK_CMD. The backend is not trusted with
// them: only text with exactly the hashes given here (the chain's, or the public list's) is used.
export async function oneProblemList(backend, id32, hashes, dir) {
  const p = await getJson(`${backend}/api/problems/${id32}`), files = { true: p.statementTrue, false: p.statementFalse };
  for (const side of ["true", "false"]) if (typeof files[side] !== "string" || sha(files[side]) !== hashes[side]) throw new Error(`the backend's ${side} statement is not the one on chain`);
  fs.mkdirSync(dir, { recursive: true });
  for (const side of ["true", "false"]) fs.writeFileSync(path.join(dir, `${side}.lean`), files[side]);
  fs.writeFileSync(path.join(dir, "list.json"), JSON.stringify({ problems: [{ id: p.id ?? id32, id32, lean: { true: "true.lean", false: "false.lean" }, statement_true: hashes.true, statement_false: hashes.false }] }));
  return path.join(dir, "list.json");
}

// One pass over the queue. What is done for each commit is kept in SEEN_FILE step by step: checked → vote on chain → report
// sent. A step that fails (an RPC or network error) is tried again on the next pass; the proof is not checked twice.
export async function runOnce(opts = {}) {
  const { key, backend, conn, I, log } = setup(opts);
  const cmd = opts.checkCmd ?? env("CHECK_CMD");
  if (!cmd) throw new Error("CHECK_CMD is not set");
  const seenFile = seenFileOf(opts, key), seen = readSeen(seenFile);
  const save = () => { fs.writeFileSync(seenFile + ".tmp", JSON.stringify(seen)); fs.renameSync(seenFile + ".tmp", seenFile); };

  const { queue } = await getJson(`${backend}/api/queue`);
  const done = [];
  if (!queue.length) return done;
  const observer = !(await isChecker({ conn, I, key }));
  for (const item of queue) {
    const st = (seen[item.commit] ??= {});
    if (observer && st.observed) continue;
    // it has two votes and is next in line again (the earlier commit was withdrawn): this checker's vote, sent once more, gives it the problem
    if (st.done && item.passed && st.voted) {
      try {
        const sig = await sendAndConfirmTransaction(conn, new Transaction().add(ComputeBudgetProgram.setComputeUnitLimit({ units: 200_000 }), I.approve({ checker: key.publicKey, author: item.wallet, hash: item.hash, id32: item.problem, side: st.side })), [key], { commitment: "confirmed" });
        log("next in line holds the problem", item.commit, sig); done.push({ commit: item.commit, passed: true, side: st.side, again: true });
      } catch (e) { if (programError(e) !== E.AlreadyVoted) log("next in line: not sent, will try again", item.commit, e.message.slice(0, 200)); } // AlreadyVoted: another checker was faster
      continue;
    }
    if (st.done || Date.now() < (st.notBefore ?? 0)) continue;
    try {
      const rec = await getJson(`${backend}/api/reveals/${item.commit}`);
      // never trust the backend: the proof must still reproduce the on-chain hash
      const again = crypto.createHash("sha256").update(Buffer.concat([Buffer.from(rec.proof, "utf8"), Buffer.from(rec.wallet, "utf8"), Buffer.from(rec.salt, "hex")])).digest("hex");
      if (again !== rec.hash) { log("skip", item.commit, "hash mismatch"); seen[item.commit] = { done: true }; save(); continue; }

      if (!st.result) {
        // the statement that counts is the one fixed on chain at the first commit, not whatever the list says today
        const onChain = await conn.getAccountInfo(I.A.problem(Buffer.from(rec.problem, "hex")), "confirmed"), prob = onChain && decode(onChain.data);
        if (prob?.kind !== "problem") throw new Error("the problem is not on chain");
        // the last run never came back (it took the whole agent down with it): that counts as a run without a result too
        if (st.running) { st.heavy = (st.heavy ?? 0) + 1; log("the last run of this check never ended", item.commit); }
        const tooHeavy = (why) => { st.result = { passed: false, side: "true", log: `Not passed: ${st.heavy} runs ended without a result.\n${why}`.slice(0, 20000) }; };
        if ((st.heavy ?? 0) >= HEAVY_TRIES) tooHeavy("The checker stopped while running it.");
        const tmp = path.join(os.tmpdir(), `eureka-proof-${item.commit}-${process.pid}.lean`), listDir = `${tmp}.list`;
        if (!st.result) try {
          const list = env("EUREKA_LIST") || await oneProblemList(backend, rec.problem, { true: prob.statementTrue, false: prob.statementFalse }, listDir);
          fs.writeFileSync(tmp, rec.proof); st.running = true; save();
          const r = await new Promise((resolve, reject) => execFile(cmd, [tmp, rec.problem, prob.statementTrue, prob.statementFalse], { timeout: Number(env("CHECK_TIMEOUT_MS", 6 * 3600_000)), maxBuffer: 8 << 20, env: { ...process.env, EUREKA_LIST: list } }, (err, stdout) => {
            if (err && !stdout) return reject(err);
            try { resolve(JSON.parse(String(stdout).trim().split("\n").pop())); } catch { reject(new Error("check command did not print JSON")); }
          }));
          if (r.error === "resources") {
            st.heavy = (st.heavy ?? 0) + 1;
            if (st.heavy >= HEAVY_TRIES) tooHeavy(r.log);
            else throw new Error(`out of time or memory, run ${st.heavy} of ${HEAVY_TRIES}`);
          } else if (r.error || typeof r.passed !== "boolean") throw new Error(String(r.log ?? "no verdict").slice(0, 300));
          st.result ??= { passed: !!r.passed, side: r.side === "false" ? "false" : "true", log: String(r.log ?? "").slice(0, 20000) };
        } catch (e) { // the check itself did not run: again later, less and less often
          st.failed = (st.failed ?? 0) + 1; st.notBefore = Date.now() + Math.min(60, 2 ** (st.failed - 1)) * 60_000 - 60_000;
          st.running = false; log("check gave no result", item.commit, e.message); save(); continue;
        } finally { fs.rmSync(tmp, { force: true }); fs.rmSync(listDir, { recursive: true, force: true }); }
        st.running = false;
        save();
        if (!st.result.passed) log("proof rejected", item.commit, st.result.log.slice(0, 200));
      }

      const { passed, side } = st.result;
      if (observer) { // the result stays in the file: if this key is given a seat while the proof still waits, it votes then
        st.observed = true; save(); log("observed, nothing signed:", item.commit, passed ? `passes, side ${side}` : "does not pass");
        done.push({ commit: item.commit, passed, side, observed: true }); continue;
      }
      if (passed && !st.voted) {
        try {
          const tx = new Transaction().add(ComputeBudgetProgram.setComputeUnitLimit({ units: 200_000 }), I.approve({ checker: key.publicKey, author: rec.wallet, hash: rec.hash, id32: rec.problem, side }));
          const sig = await sendAndConfirmTransaction(conn, tx, [key], { commitment: "confirmed" });
          log("verdict signed", item.commit, side, sig);
          st.voted = true;
        } catch (e) {
          const code = programError(e);
          if (code === E.AlreadyVoted) { log("verdict was already on chain", item.commit); st.voted = true; } // an earlier try did land
          else if (code === E.Withdrawn) { log("this commit was withdrawn by the mathematicians", item.commit); st.voted = true; }
          else { log("verdict not sent, will try again", item.commit, e.message.slice(0, 300)); save(); continue; }
        }
        save();
      }

      const msg = `eureka-report:${item.commit}:${side}:${passed ? 1 : 0}`;
      const signature = Buffer.from(crypto.sign(null, Buffer.from(msg), crypto.createPrivateKey({ key: Buffer.concat([Buffer.from("302e020100300506032b657004220420", "hex"), Buffer.from(key.secretKey.slice(0, 32))]), format: "der", type: "pkcs8" }))).toString("base64");
      const r = await fetch(`${backend}/api/reports`, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ commit: item.commit, checker: key.publicKey.toBase58(), side, passed, log: st.result.log, signature }) });
      if (!r.ok) throw new Error(`report not taken: HTTP ${r.status}`);
      seen[item.commit] = { done: true, passed, side, voted: !!st.voted }; save();
      done.push({ commit: item.commit, passed, side });
    } catch (e) { log("will try again", item.commit, e.message); save(); } // one commit's trouble does not stop the others
  }
  return done;
}

// Every objection stops the clock on chain, without waiting for a mathematician: this checker's key signs the pause.
// It decides nothing: only two of the three mathematicians can end a pause. After AUTO_PAUSES decided rounds on one
// claim (someone sending junk again and again) further pauses are left to the mathematicians.
export async function pauseObjections(opts = {}) {
  const { key, backend, conn, I, log } = setup(opts);
  const most = Number(opts.autoPauses ?? env("AUTO_PAUSES", 3));
  const [{ objections }, state] = await Promise.all([getJson(`${backend}/api/objections`), getJson(`${backend}/api/state`)]);
  const paused = [];
  if (!state.config?.checkers.includes(key.publicKey.toBase58())) return paused; // an observer
  for (const p of state.problems) {
    if (p.status !== "claimed" || !p.clock || p.clock.paused || state.now >= p.clock.launchAt) continue;
    // also one that came in while the clock was already stopped for another: it stays open until two mathematicians answer it
    if (!objections.some((o) => o.problem === p.id32 && o.commit === p.claim.commit && o.status === "open")) continue;
    if (p.clock.rejectedRounds >= most) { log("objection left to the mathematicians", p.id32.slice(0, 12)); continue; }
    try {
      const sig = await sendAndConfirmTransaction(conn, new Transaction().add(ComputeBudgetProgram.setComputeUnitLimit({ units: 100_000 }), I.pause({ signer: key.publicKey, id32: p.id32 })), [key], { commitment: "confirmed" });
      log("objection: clock paused", p.id32.slice(0, 12), sig); paused.push(p.id32);
    } catch (e) { if (programError(e) !== E.Paused) log("pause not sent, will try again", p.id32.slice(0, 12), e.message.slice(0, 200)); } // Paused: another checker was faster
  }
  return paused;
}

// The earlier commit wins, also when its proof takes long to check: shortly before a later claim could launch, this checker's
// key moves the launch a quarter of the window on, again and again until the earlier proof has its result (the program
// stops accepting it six windows after that earlier commit). A checker whose own run rejected that proof does not ask for it.
export async function holdLaunches(opts = {}) {
  const { key, backend, conn, I, log } = setup(opts);
  const [{ queue }, state] = await Promise.all([getJson(`${backend}/api/queue`), getJson(`${backend}/api/state`)]);
  const seen = readSeen(seenFileOf(opts, key)), ahead = opts.ahead ?? (state.config?.objectionSeconds ?? 3600) / 12, held = [];
  if (!state.config?.checkers.includes(key.publicKey.toBase58())) return held; // an observer
  for (const p of state.problems) {
    if (p.status !== "claimed" || !p.clock || p.clock.paused || state.now >= p.clock.launchAt || p.clock.launchAt - state.now > ahead) continue;
    const e = queue.find((q) => q.problem === p.id32 && q.commitTime < p.claim.commitTime && (seen[q.commit]?.result ?? seen[q.commit])?.passed !== false);
    if (!e) continue;
    try {
      const sig = await sendAndConfirmTransaction(conn, new Transaction().add(ComputeBudgetProgram.setComputeUnitLimit({ units: 100_000 }), I.hold({ checker: key.publicKey, id32: p.id32, author: e.wallet, hash: e.hash })), [key], { commitment: "confirmed" });
      log("an earlier commit is being checked: launch held back", p.id32.slice(0, 12), sig); held.push(p.id32);
    } catch (err) { if (![E.Paused, E.NotClaimed].includes(programError(err))) log(programError(err) === E.NothingToHoldFor ? "launch cannot be held back any longer" : "hold not sent, will try again", p.id32.slice(0, 12), err.message.slice(0, 200)); }
  }
  return held;
}

// What the person who runs this machine should know: is this key a checker, can it pay, is it set to the program that is live.
export async function health(opts = {}) {
  const { key, backend, conn, I } = setup(opts), [live, lamports, member] = await Promise.all([getJson(`${backend}/api/health`), conn.getBalance(key.publicKey), isChecker({ conn, I, key })]);
  return { address: key.publicKey.toBase58(), checker: member, sol: lamports / 1e9, low: lamports < 10_000_000, programId: I.A.programId.toBase58(), liveProgramId: live.programId };
}
const report = async (opts = {}) => {
  const h = await health(opts), { log } = setup(opts);
  log(h.checker ? "checker" : "observer (this key has no seat on chain)", h.address, `${h.sol} SOL`);
  if (h.checker && h.low) log("LOW BALANCE: a vote costs about 0.0012 SOL, send some to", h.address);
  if (h.programId !== h.liveProgramId) log(`ATTENTION: the site runs program ${h.liveProgramId}, this machine is set to ${h.programId}. Find out why before you change PROGRAM_ID`);
};

if (process.argv[1] && path.resolve(process.argv[1]) === path.resolve(new URL(import.meta.url).pathname)) {
  const once = process.argv.includes("--once");
  // two loops side by side: a check can take half an hour, an objection must not wait for it
  const every = (what, ms) => { const go = async () => { try { await what(); } catch (e) { console.error(new Date().toISOString(), String(e.message).replace(/api-key=[^&\s"]+/g, "api-key=…")); } if (!once) setTimeout(go, ms); }; return go(); };
  every(pauseObjections, Number(env("PAUSE_POLL_MS", 15_000)));
  every(holdLaunches, Number(env("PAUSE_POLL_MS", 15_000)));
  every(runOnce, Number(env("POLL_MS", 20_000)));
  if (!once) every(report, 3600_000);
}
