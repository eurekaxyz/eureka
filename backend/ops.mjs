#!/usr/bin/env node
// The mathematicians' tool for the 60 minutes of objections. Each of the three runs it on their own machine
// with their own key file; the key never leaves it (the server only sees signatures).
//
//   node ops.mjs objections --key ~/eureka-math.json [--problem <slug|id32>]   objections with contacts (signed request)
//   node ops.mjs watch      --key ~/eureka-math.json                           prints new objections as they come in
//   node ops.mjs pause      --key ~/eureka-math.json --problem <slug|id32>     stops the clock (any one mathematician;
//                                                    the checkers' agents do it by themselves for the first objections)
//   node ops.mjs rule       --key ~/eureka-math.json --problem <slug|id32> --vote reject|reopen|close --reason "<why, public>"
//                           [--ids <objection id,…> | --ids all]
//                                                    2 of 3 decide: reject = the clock resumes with the time left,
//                                                    reopen = the claim is withdrawn and the problem is open again (the proof is not
//                                                    the author's), close = withdrawn and the problem closes for good (it was already
//                                                    proved, or the Lean statement is wrong)
//                                                    --ids says which open objections this answers; it may be left out when there is
//                                                    only one. One that is not named stays open and stops the clock again.
//
// env: RPC_URL, PROGRAM_ID, BACKEND (the launchpad server, e.g. https://api.example.org)
import fs from "node:fs";
import os from "node:os";
import crypto from "node:crypto";
import { ComputeBudgetProgram, Connection, Keypair, Transaction, sendAndConfirmTransaction } from "@solana/web3.js";
import { addresses, instructions, problemId, readAll } from "./chain.mjs";

export const signMessage = (key, msg) => Buffer.from(crypto.sign(null, Buffer.from(msg), crypto.createPrivateKey({
  key: Buffer.concat([Buffer.from("302e020100300506032b657004220420", "hex"), Buffer.from(key.secretKey.slice(0, 32))]), format: "der", type: "pkcs8",
}))).toString("base64");
const toId32 = (p) => (/^[0-9a-f]{64}$/.test(p ?? "") ? p : problemId(p).toString("hex"));

export function ops({ connection, programId, backend, keypair }) {
  const I = instructions(programId), A = addresses(programId);
  const send = (...ixs) => sendAndConfirmTransaction(connection, new Transaction().add(ComputeBudgetProgram.setComputeUnitLimit({ units: 200_000 }), ...ixs), [keypair], { commitment: "confirmed" });
  const post = async (path, body) => {
    const r = await fetch(backend.replace(/\/$/, "") + path, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) });
    const j = await r.json().catch(() => ({}));
    if (!r.ok) throw new Error(`${path}: ${j.error ?? r.status}`);
    return j;
  };
  const problem = async (id32) => (await readAll(connection, A.programId)).problems.find((p) => p.id === id32);
  return {
    async objections(id32) {
      const ts = Math.floor(Date.now() / 1000);
      const { objections } = await post("/api/objections/private", { mathematician: keypair.publicKey.toBase58(), ts, signature: signMessage(keypair, `eureka-objections:${ts}`) });
      return objections.filter((o) => !id32 || o.problem === id32);
    },
    async pause(id32) { return send(I.pause({ signer: keypair.publicKey, id32 })); },
    async rule(id32, vote, { reason, ids, anyway } = {}) {
      const p = await problem(id32);
      if (!p) throw new Error("no such problem on chain");
      if (p.status !== "claimed" || !p.pausedAt) throw new Error("rule only on a paused claim (pause it first)");
      if (!["reject", "reopen", "close"].includes(vote)) throw new Error("--vote: reject, reopen or close");
      if (typeof reason !== "string" || reason.trim().length < 10) throw new Error("--reason: say why, it is published with the decision (10 characters or more)");
      const open = (await this.objections(id32)).filter((o) => o.commit === p.commit && o.status === "open");
      let about = ids === "all" ? open : ids ? open.filter((o) => ids.includes(o.id)) : open;
      if (!ids && open.length > 1) throw new Error(`${open.length} objections are open: name the ones you answer with --ids, or --ids all\n${open.map((o) => `  ${o.id}  ${o.reason}`).join("\n")}`);
      if (Array.isArray(ids) && about.length !== ids.length) throw new Error("--ids: one of them is not an open objection to this claim");
      if (vote === "reopen" && !anyway && about.some((o) => o.reason !== "not_authors")) throw new Error("already proved or a wrong statement means --vote close: reopened, the same proof could be sent again (--anyway to reopen all the same)");
      about = about.map((o) => o.id);
      // the words first, the vote second: the server shows them only once this vote is on chain
      await post("/api/decisions", { mathematician: keypair.publicKey.toBase58(), problem: id32, round: p.round, vote, objections: about, reason,
        signature: signMessage(keypair, `eureka-decision:${id32}:${p.round}:${vote}:${about.join(",")}:${crypto.createHash("sha256").update(reason, "utf8").digest("hex")}`) });
      return send(I.rule({ mathematician: keypair.publicKey, id32, round: p.round, vote, author: p.author, commit: p.commit }));
    },
  };
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const args = Object.fromEntries(process.argv.slice(3).reduce((a, x, i, all) => (x.startsWith("--") ? [...a, [x.slice(2), all[i + 1] === undefined || all[i + 1].startsWith("--") ? true : all[i + 1]]] : a), []));
  const cmd = process.argv[2];
  if (!args.key || !["objections", "watch", "pause", "rule"].includes(cmd)) { console.log("usage: see the header of ops.mjs"); process.exit(2); }
  const keypair = Keypair.fromSecretKey(Uint8Array.from(JSON.parse(fs.readFileSync(args.key.replace(/^~(?=$|\/)/, os.homedir()), "utf8"))));
  const o = ops({ connection: new Connection(process.env.RPC_URL ?? "http://127.0.0.1:8899", "confirmed"), programId: process.env.PROGRAM_ID, backend: process.env.BACKEND ?? "http://127.0.0.1:8787", keypair });
  const show = (x) => console.log(`${new Date(x.at * 1000).toISOString()}  ${x.id}\n  problem ${x.problem.slice(0, 12)}…  round ${x.round}  ${x.reason}  [${x.status}]\n  ${x.text.replace(/\n/g, "\n  ")}\n  links: ${x.links.join(" ") || "—"}\n  contact: ${x.contact || "—"}\n`);
  try {
    if (cmd === "objections") (await o.objections(args.problem && toId32(args.problem))).forEach(show);
    else if (cmd === "watch") {
      const seen = new Set();
      for (;;) { for (const x of await o.objections().catch((e) => (console.error(e.message), []))) if (!seen.has(x.id)) { seen.add(x.id); show(x); } await new Promise((r) => setTimeout(r, 20_000)); }
    } else if (cmd === "pause") console.log("paused", await o.pause(toId32(args.problem)));
    else if (cmd === "rule") console.log("voted", args.vote, await o.rule(toId32(args.problem), args.vote, { reason: args.reason, ids: args.ids === "all" || !args.ids ? args.ids : String(args.ids).split(","), anyway: !!args.anyway }));
  } catch (e) { console.error(e.message); process.exit(1); }
}
