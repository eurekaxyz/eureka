#!/usr/bin/env node
// Eureka admin: set up the program and put the open problem list on chain. Keys are read from files and never printed.
//
//   node admin.mjs init     --authority <upgrade-authority.json> --admin <pubkey> --dbc-config <pubkey>
//                           --checkers <k1,k2,k3> --mathematicians <k1,k2,k3> [--objection-seconds 3600]
//   node admin.mjs list     --admin-key <admin.json> --list <catalog/list/list.json>   (again after every list update)
//   node admin.mjs register --payer <payer.json> --list <catalog/list/list.json> --ids <id1,id2>
//   node admin.mjs status
// env: RPC_URL, PROGRAM_ID
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { ComputeBudgetProgram, Connection, Keypair, Transaction, sendAndConfirmTransaction } from "@solana/web3.js";
import { instructions, readAll } from "./chain.mjs";

const args = Object.fromEntries(process.argv.slice(3).reduce((a, x, i, all) => (x.startsWith("--") ? [...a, [x.slice(2), all[i + 1] === undefined || all[i + 1].startsWith("--") ? true : all[i + 1]]] : a), []));
const key = (p) => Keypair.fromSecretKey(Uint8Array.from(JSON.parse(fs.readFileSync(p.replace(/^~(?=$|\/)/, os.homedir()), "utf8"))));
const conn = new Connection(process.env.RPC_URL ?? "http://127.0.0.1:8899", "confirmed");
const I = instructions(process.env.PROGRAM_ID);
const send = (signers, ...ixs) => sendAndConfirmTransaction(conn, new Transaction().add(ComputeBudgetProgram.setComputeUnitLimit({ units: 400_000 }), ...ixs), signers, { commitment: "confirmed" });

const cmd = process.argv[2];
if (cmd === "init") {
  const authority = key(args.authority);
  const sig = await send([authority], I.init({
    authority: authority.publicKey, admin: args.admin, dbcConfig: args["dbc-config"],
    checkers: args.checkers.split(","), mathematicians: args.mathematicians.split(","), objectionSeconds: Number(args["objection-seconds"] ?? 3600),
  }));
  console.log("config created", I.A.config.toBase58(), sig);
} else if (cmd === "list") {
  // puts the open list's root on chain; run it whenever the list changes (problems added or dropped)
  const list = JSON.parse(fs.readFileSync(args.list, "utf8"));
  if (list.test_only && !args["allow-test"]) { console.error("this list was built with --all (not compiled on the Lean server): refusing (pass --allow-test for a test network)"); process.exit(1); }
  const s = await readAll(conn, I.A.programId);
  if (s.config?.listRoot === list.root) { console.log("the chain already has this list", list.root); process.exit(0); }
  console.log(`list of ${list.count} problems on chain`, list.root, await send([key(args["admin-key"])], I.list({ admin: key(args["admin-key"]).publicKey, root: list.root })));
} else if (cmd === "register") {
  // registering happens by itself with an author's first commit; this is for tests and repairs
  const list = JSON.parse(fs.readFileSync(args.list, "utf8")), payer = key(args.payer);
  for (const q of list.problems.filter((x) => String(args.ids ?? "").split(",").includes(x.id))) {
    if (await conn.getAccountInfo(I.A.problem(Buffer.from(q.id32, "hex")))) { console.log("already registered", q.id); continue; }
    console.log("registered", q.id, await send([payer], I.problem({ payer: payer.publicKey, id32: q.id32, statementTrue: q.statement_true, statementFalse: q.statement_false, proof: q.proof })));
  }
} else if (cmd === "status") {
  const s = await readAll(conn, I.A.programId);
  console.log(JSON.stringify({ config: s.config && { root: s.config.listRoot, objectionSeconds: s.config.objectionSeconds }, problems: s.problems.map((p) => ({ id: p.id.slice(0, 12), status: p.status })) }, null, 2));
} else {
  console.log("usage: admin.mjs init | list | register | status   (see the header of this file)");
  process.exit(2);
}
