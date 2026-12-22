#!/usr/bin/env node
// Eureka backend. The chain is the source of truth; this server only
//  - takes reveals (proof + salt) and checks them against the on-chain commit and the 30-minute rule,
//  - keeps the reveals public and queues them for the three checkers,
//  - takes objections during the 60-minute window and lists them, with what the mathematicians decided and why,
//  - serves the open problem list (catalog/list/list.json: unsolved problems stated in Lean) and the chain state.
// It holds no keys: checkers sign verdicts on their own machines, mathematicians pause and rule with theirs.
//
// env: RPC_URL, PROGRAM_ID, PORT (8787), DATA_DIR (./data), LIST_FILE (catalog/list/list.json, statements beside it),
//      ALLOW_ORIGIN (*), REVEAL_SECONDS (1800: shorter than the objection window, so an earlier commit is always known before a later one can launch), MAX_PROOF_BYTES (524288),
//      SITE_DIR (the folder with the site's index.html, for /problems/<id>), SITE_URL (its address; default PUBLIC_URL),
//      PUBLIC_URL (this server's public https address: coin metadata links point to it),
//      TRUST_PROXY (1 behind Caddy/nginx: take the client address from X-Forwarded-For)
import fs from "node:fs";
import http from "node:http";
import path from "node:path";
import crypto from "node:crypto";
import { ComputeBudgetProgram, Connection, PublicKey, Transaction } from "@solana/web3.js";
import { VOTES, graceSeconds, addresses, claimCreatorFeeInstructions, commitHash, dbcPoolAddress, decode, decodePool, instructions, readAll, TOKEN_PROGRAM } from "./chain.mjs";

const env = (k, d) => process.env[k] ?? d;
export function createServer(opts = {}) {
  const RPC_URL = opts.rpcUrl ?? env("RPC_URL", "http://127.0.0.1:8899");
  const PROGRAM_ID = new PublicKey(opts.programId ?? env("PROGRAM_ID"));
  const DATA = path.resolve(opts.dataDir ?? env("DATA_DIR", "./data"));
  const REVEAL_SECONDS = Number(opts.revealSeconds ?? env("REVEAL_SECONDS", 1800));
  const MAX_PROOF = Number(env("MAX_PROOF_BYTES", 512 * 1024));
  const ORIGIN = env("ALLOW_ORIGIN", "*");
  const LIST_FILE = path.resolve(opts.listFile ?? env("LIST_FILE", path.join(path.dirname(new URL(import.meta.url).pathname), "../catalog/list/list.json")));
  const PUBLIC_URL = (opts.publicUrl ?? env("PUBLIC_URL", "")).replace(/\/$/, "");
  const SITE_DIR = opts.siteDir ?? env("SITE_DIR", path.join(path.dirname(new URL(import.meta.url).pathname), "../site"));
  const SITE_URL = (env("SITE_URL", "") || PUBLIC_URL || "https://eurekadotfun.xyz").replace(/\/$/, "");
  const TRUST_PROXY = (opts.trustProxy ?? env("TRUST_PROXY", "0")) === "1" || opts.trustProxy === true;
  const conn = new Connection(RPC_URL, "confirmed");
  const A = addresses(PROGRAM_ID), I = instructions(PROGRAM_ID);
  for (const d of ["reveals", "reports", "objections", "decisions", "meta"]) fs.mkdirSync(path.join(DATA, d), { recursive: true });

  // ---------- storage: one JSON file per record
  const file = (dir, name) => path.join(DATA, dir, name.replace(/[^A-Za-z0-9_.-]/g, "") + ".json");
  const put = (dir, name, v) => { const f = file(dir, name); fs.writeFileSync(f + ".tmp", JSON.stringify(v, null, 2)); fs.renameSync(f + ".tmp", f); };
  const get = (dir, name) => { try { return JSON.parse(fs.readFileSync(file(dir, name), "utf8")); } catch { return null; } };
  const list = (dir) => fs.readdirSync(path.join(DATA, dir)).filter((f) => f.endsWith(".json")).map((f) => JSON.parse(fs.readFileSync(path.join(DATA, dir, f), "utf8")));

  // ---------- chain state, cached for a few seconds
  let cache = { at: 0, v: null };
  // every visitor shares one read of the chain: within 2 s the cached one, and while a read runs, that read
  let inflight = null;
  const state = async (fresh = false) => {
    if (!fresh && cache.v && Date.now() - cache.at < 2000) return cache.v;
    if (inflight && !fresh) return inflight;
    inflight = readState().finally(() => { inflight = null; });
    return inflight;
  };
  const readState = async () => {
    const [all, slot] = await Promise.all([readAll(conn, PROGRAM_ID), conn.getSlot("confirmed")]);
    // public nodes often have no time yet for the newest block: fall back to the clock
    const now = (await conn.getBlockTime(slot).catch(() => null)) ?? Math.floor(Date.now() / 1000);
    cache = { at: Date.now(), v: { ...all, now } };
    return cache.v;
  };

  // which Solana this is, by its genesis block: the site must not call a test network "Solana"
  const GENESIS = { "5eykt4UsFv8P8NJdTREpY1vzqKqZKvdpKuc147dw2N9d": "mainnet", EtWTRABZaYq6iMfeYKouRu166VU2xqa1wcaWoxPkrZBG: "devnet", "4uhcVJyU9pJkvQyS88uRDiswHXSCkY3zQawwpjk2NsNY": "testnet" };
  let net = null;
  const network = async () => net ?? (net = await conn.getGenesisHash().then((g) => GENESIS[g] ?? "local").catch(() => null));

  // ---------- the open list: read again whenever the file changes (a list update is a new file and a new root on chain)
  let L = { mtime: -1, list: null, byId: new Map(), by32: new Map(), index: null };
  const openList = () => {
    let st;
    try { st = fs.statSync(LIST_FILE); } catch { return L; }
    if (st.mtimeMs === L.mtime) return L;
    try {
      const list = JSON.parse(fs.readFileSync(LIST_FILE, "utf8"));
      // the site's index (catalog/tools/list.mjs writes it beside list.json); without it, the bare minimum
      const indexFile = path.join(path.dirname(LIST_FILE), "index.json");
      let index = fs.existsSync(indexFile) ? fs.readFileSync(indexFile, "utf8").trim() : null;
      if (!index || JSON.parse(index).root !== list.root)
        index = JSON.stringify({ root: list.root, count: list.count, built: list.built, checked: list.checked ?? null, sourceCommit: list.formal_conjectures_commit,
          fields: ["id", "title", "areas"], problems: list.problems.map((q) => [q.id, q.title_text ?? q.title, q.areas]) });
      L = { mtime: st.mtimeMs, list, byId: new Map(list.problems.map((q) => [q.id, q])), by32: new Map(list.problems.map((q) => [q.id32, q])), index,
        etag: `"${list.root.slice(0, 16)}-${Date.parse(list.built) || 0}"` };
    } catch (e) { console.error(new Date().toISOString(), "cannot read the list:", e.message); }
    return L;
  };
  const statement = (q, side) => { try { return fs.readFileSync(path.join(path.dirname(LIST_FILE), q.lean[side]), "utf8"); } catch { return null; } };
  const findProblem = (key) => (isHex(key, 32) ? openList().by32.get(key) : openList().byId.get(key)) ?? null;

  // ---------- problem pages and their pictures
  const cards = new Map(), drawing = new Map();
  const cutTo = (s, n) => (s.length <= n ? s : s.slice(0, n - 1).replace(/\s+\S*$/, "") + "…");

  // ---------- small helpers
  const hits = new Map();
  const limited = (ip, key, max, perMs) => {
    const k = ip + "|" + key, t = Date.now(), arr = (hits.get(k) ?? []).filter((x) => t - x < perMs);
    arr.push(t); hits.set(k, arr); return arr.length > max;
  };
  setInterval(() => { const t = Date.now(); for (const [k, arr] of hits) if (!arr.some((x) => t - x < 3_600_000)) hits.delete(k); }, 600_000).unref();
  const isHex = (s, bytes) => typeof s === "string" && new RegExp(`^[0-9a-f]{${bytes * 2}}$`).test(s);
  const isUuid = (s) => typeof s === "string" && /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/.test(s);
  const isKey = (s) => { try { new PublicKey(s); return true; } catch { return false; } };
  const ed25519Verify = (pubkey, msg, sigB64) => {
    try {
      const der = Buffer.concat([Buffer.from("302a300506032b6570032100", "hex"), new PublicKey(pubkey).toBuffer()]);
      return crypto.verify(null, Buffer.from(msg), crypto.createPublicKey({ key: der, format: "der", type: "spki" }), Buffer.from(sigB64, "base64"));
    } catch { return false; }
  };
  // ---------- objections and what became of them. The chain decides: a mathematician's written decision (/api/decisions)
  // counts only once his vote is in the ruling on chain, and an objection is answered when two of three did so in one round.
  const VOTE_NAMES = Object.keys(VOTES);
  const decisionsOf = (s, id32) => list("decisions").filter((d) => {
    if (id32 && d.problem !== id32) return false;
    const seat = s?.config?.mathematicians.findIndex((m) => m.toBase58() === d.by) ?? -1;
    return seat >= 0 && !!s.rulings.find((x) => x.problem === d.problem && x.round === d.round)?.[d.vote].includes(seat);
  }).sort((a, b) => a.at - b.at);
  const withStatus = (s, id32) => {
    const all = list("objections").filter((o) => !id32 || o.problem === id32).sort((a, b) => a.at - b.at);
    const made = all.length ? decisionsOf(s, id32) : [];
    return all.map((o) => {
      const on = made.filter((d) => d.objections.includes(o.id)), rounds = [...new Set(on.map((d) => d.round))];
      const two = (votes) => rounds.find((n) => on.filter((d) => d.round === n && votes.includes(d.vote)).length >= 2);
      const no = two(["reject"]), yes = two(["reopen", "close"]), p = s?.problems.find((x) => x.id === o.problem);
      const status = yes !== undefined ? "upheld" : no !== undefined ? "rejected" : s && !(p?.status === "claimed" && p.commit === o.commit) ? "over" : "open"; // over: that claim is gone
      const round = yes ?? no;
      return { ...o, status, decision: round === undefined ? null : { round, votes: on.filter((d) => d.round === round).map(({ by, vote, reason, at }) => ({ by, vote, reason, at })) } };
    });
  };
  // the objector's contact is for the three mathematicians only (/api/objections/private): every public answer goes through here
  const publicObjection = ({ id, problem, round, commit, reason, text, links, at, status, decision }) => ({ id, problem, round, commit, reason, text, links, at, status, decision: decision ?? null });
  const objectionsOf = (s, id32) => withStatus(s, id32).map(publicObjection);
  // objections to the claim as it stands now that nobody has answered yet, also those that came in while the clock was already stopped
  const standing = (p, s) => (p.status === "claimed" ? withStatus(s, p.id).filter((o) => o.commit === p.commit && o.status === "open") : []);
  // rounds of this claim that ended with the clock running on (from its first objection on: earlier rounds may be another claim's)
  const rejectedRounds = (p, s) => {
    const first = Math.min(...list("objections").filter((o) => o.problem === p.id && o.commit === p.commit).map((o) => o.round));
    return s.rulings.filter((x) => x.problem === p.id && x.round >= first && x.reject.length >= 2).length;
  };

  // ---------- the checkers' queue: revealed commits that can still get their problem
  const queueOf = (s) => {
    const no = new Map(); // two checkers have run it and it failed: that is final
    for (const x of list("reports")) if (!x.passed) no.set(x.commit, (no.get(x.commit) ?? 0) + 1);
    return list("reveals").flatMap((rec) => {
      const p = s.problems.find((x) => x.id === rec.problem);
      if (!p || p.status === "launched" || p.status === "closed" || (no.get(rec.commit) ?? 0) >= 2) return [];
      const v = s.verdicts.find((x) => x.address === A.verdict(rec.commit).toBase58());
      if (v?.withdrawn || (p.status === "claimed" && rec.commitTime >= p.commitTime)) return []; // the claim itself, or a later one
      // passed: it has its two votes and lost the problem to an earlier commit that was withdrawn since: a checker sends his vote again
      return [{ rec, passed: !!v?.passed }];
    }).sort((a, b) => a.rec.commitTime - b.rec.commitTime);
  };
  const problemView = (p, s) => {
    const grace = graceSeconds(s.config?.objectionSeconds ?? 0);
    const left = p.status === "claimed" ? Math.max(0, (p.pausedAt ? p.readyAt - p.pausedAt : p.readyAt - s.now)) : null;
    return {
      id32: p.id, id: openList().by32.get(p.id)?.id ?? null, title: openList().by32.get(p.id)?.title_text ?? null,
      registered: true, status: p.status, statementTrue: p.statementTrue, statementFalse: p.statementFalse,
      claim: p.status === "claimed" || p.status === "launched" ? { author: p.author.toBase58(), commit: p.commit, address: A.commit(p.author, Buffer.from(p.commit, "hex")).toBase58(), commitTime: p.commitTime, side: p.side, name: p.name, symbol: p.symbol, uri: p.uri } : null,
      clock: p.status === "claimed" ? { readyAt: p.readyAt, paused: !!p.pausedAt, pausedAt: p.pausedAt || null, secondsLeft: left, launchAt: p.readyAt + grace, launchIn: Math.max(0, p.readyAt + grace - (p.pausedAt || s.now)), round: p.round, objections: standing(p, s).length, rejectedRounds: rejectedRounds(p, s), earlier: queueOf(s).filter((x) => x.rec.problem === p.id).length } : null,
      mint: A.mint(Buffer.from(p.id, "hex")).toBase58(),
    };
  };

  // ---------- routes
  async function route(req, res, url, body) {
    const ip = (TRUST_PROXY && String(req.headers["x-forwarded-for"] ?? "").split(",").pop().trim()) || req.socket.remoteAddress || "?";
    const parts = url.pathname.split("/").filter(Boolean); // ["api", ...]
    if (req.method === "GET" && parts[0] === "meta" && /^[0-9a-f]{32}\.(json|png|jpg|webp)$/.test(parts[1] ?? "")) {
      const f = path.join(DATA, "meta", parts[1]);
      if (!fs.existsSync(f)) return [404, { error: "not found" }];
      const type = { json: "application/json", png: "image/png", jpg: "image/jpeg", webp: "image/webp" }[parts[1].split(".")[1]];
      res.writeHead(200, { "content-type": type, "cache-control": "public, max-age=31536000, immutable" });
      res.end(fs.readFileSync(f)); return null;
    }
    // /problems/<id>: the site's page with this problem's title and picture in it, for people and for link previews
    if (req.method === "GET" && parts[0] === "problems") {
      const q = parts.length === 2 ? openList().byId.get(parts[1]) : null;
      let html = null; try { html = fs.readFileSync(path.join(SITE_DIR, "index.html"), "utf8"); } catch { /* no site here */ }
      if (!q || !html) { res.writeHead(302, { location: "/problems", "cache-control": "no-store" }); res.end(); return null; }
      const attr = (x) => String(x).replace(/\s+/g, " ").trim().replace(/[&<>"]/g, (c) => `&#${c.charCodeAt(0)};`);
      const title = q.title_text ?? q.title, text = (q.question_text ?? q.question ?? "").replace(/\s+/g, " ").trim();
      const about = "Open problem, stated in Lean. Prove it or prove it false, and its coin can launch." + (text ? " " + text : "");
      const link = `${SITE_URL}/problems/${q.id}`;
      const tags = `<!--share--><link rel="canonical" href="${link}"><meta name="description" content="${attr(cutTo(about, 300))}"><meta property="og:type" content="website"><meta property="og:site_name" content="Eureka"><meta property="og:url" content="${link}"><meta property="og:title" content="${attr(title)}"><meta property="og:description" content="${attr(cutTo(about, 200))}"><meta property="og:image" content="${SITE_URL}/og/${q.id}.png"><meta property="og:image:width" content="1200"><meta property="og:image:height" content="630"><meta name="twitter:card" content="summary_large_image"><meta name="twitter:site" content="@eurekadotfun"><!--/share-->`;
      const page = html.replace(/<!--share-->[\s\S]*?<!--\/share-->/, () => tags);
      res.writeHead(200, { "content-type": "text/html; charset=utf-8", "cache-control": "public, max-age=60" });
      res.end(page); return null;
    }
    // /og/<id>.png: the picture for that preview, drawn when first asked for
    if (req.method === "GET" && parts[0] === "og" && parts.length === 2 && parts[1].endsWith(".png")) {
      const q = openList().byId.get(parts[1].slice(0, -4));
      if (!q) return [404, { error: "not found" }];
      const title = q.title_text ?? q.title, key = q.id + "|" + title;
      let png = cards.get(key);
      if (!png) {
        if (limited(ip, "og", 60, 60_000)) return [429, { error: "too many pictures, wait a minute" }];
        const job = drawing.get(key) ?? (await import("./card/card.mjs")).cardPng({ title }).finally(() => drawing.delete(key));
        drawing.set(key, job);
        try { png = await job; } catch (e) { console.error(new Date().toISOString(), "card:", e.message); res.writeHead(302, { location: "/og.png", "cache-control": "no-store" }); res.end(); return null; }
        cards.set(key, png); if (cards.size > 120) cards.delete(cards.keys().next().value);
      }
      res.writeHead(200, { "content-type": "image/png", "cache-control": "public, max-age=86400", "content-length": png.length });
      res.end(png); return null;
    }
    if (parts[0] !== "api") return [404, { error: "not found" }];
    const [, r1, r2, r3] = parts;

    if (req.method === "GET" && r1 === "health") return [200, { ok: true, programId: PROGRAM_ID.toBase58(), revealSeconds: REVEAL_SECONDS, metadata: /^https:\/\//.test(PUBLIC_URL), listCount: openList().list?.count ?? 0, listRoot: openList().list?.root ?? null }];

    // the whole open list, small: id, title, areas (the site searches it itself)
    if (req.method === "GET" && r1 === "list") {
      const l = openList();
      if (!l.index) return [503, { error: "the problem list is not loaded" }];
      if (req.headers["if-none-match"] === l.etag) { res.writeHead(304, { etag: l.etag }); res.end(); return null; }
      res.writeHead(200, { "content-type": "application/json; charset=utf-8", "cache-control": "public, max-age=60", etag: l.etag });
      res.end(l.index); return null;
    }

    // what is happening on chain: problems someone has committed to, claims, clocks, coins
    if (req.method === "GET" && r1 === "state") {
      const s = await state();
      const l = openList();
      return [200, {
        programId: PROGRAM_ID.toBase58(), network: await network(), now: s.now, listCount: l.list?.count ?? 0,
        config: s.config && { listRoot: s.config.listRoot, listSynced: !!l.list && s.config.listRoot === l.list.root, objectionSeconds: s.config.objectionSeconds,
          checkers: s.config.checkers.map(String), mathematicians: s.config.mathematicians.map(String) },
        problems: s.problems.map((p) => problemView(p, s)),
        coins: s.problems.filter((p) => p.status === "launched").map((p) => ({ id32: p.id, id: l.by32.get(p.id)?.id ?? null, title: l.by32.get(p.id)?.title_text ?? null,
          mint: A.mint(Buffer.from(p.id, "hex")).toBase58(), author: p.author.toBase58(), name: p.name, symbol: p.symbol, uri: p.uri })),
      }];
    }

    // one problem: its text and both Lean statements from the list, and what the chain holds for it
    if (req.method === "GET" && r1 === "problems" && r2) {
      const q = findProblem(r2);
      const id32 = q?.id32 ?? (isHex(r2, 32) ? r2 : null);
      if (!id32) return [404, { error: "no such problem in the list" }];
      // the text and the Lean files do not need the chain: with no Solana node they are still served, without what is on chain
      const s = await state().catch((e) => { if (!q) throw e; return null; });
      const p = s?.problems.find((x) => x.id === id32);
      if (!q && !p) return [404, { error: "no such problem" }];
      const commits = (s?.commits ?? []).filter((c) => c.problem === id32).map((c) => {
        const v = s.verdicts.find((x) => x.address === A.verdict(c.address).toBase58());
        return { address: c.address, author: c.author.toBase58(), hash: c.hash, time: c.time, name: c.name, symbol: c.symbol,
          revealed: !!get("reveals", c.address), rejections: list("reports").filter((x) => x.commit === c.address && !x.passed).length,
          verdict: v ? { side: v.side, votes: v.votes.length, against: v.against.length, withdrawn: v.withdrawn } : null };
      }).sort((a, b) => a.time - b.time);
      const text = q && { id: q.id, id32, title: q.title_text ?? q.title, question: q.question_text ?? q.question, questionTex: q.question, areas: q.areas, reference: q.reference, source: q.source,
        theoremTrue: q.theorem_true, theoremFalse: q.theorem_false, statementTrue: statement(q, "true"), statementFalse: statement(q, "false"),
        hashTrue: q.statement_true, hashFalse: q.statement_false };
      return [200, { now: s?.now ?? Math.floor(Date.now() / 1000), listed: !!q, chain: !!s, ...text, mint: A.mint(Buffer.from(id32, "hex")).toBase58(),
        problem: !s ? null : p ? problemView(p, s) : { id32, id: q.id, title: q.title_text ?? q.title, registered: false, status: "open", claim: null, clock: null, mint: A.mint(Buffer.from(id32, "hex")).toBase58() },
        commits, rulings: (s?.rulings ?? []).filter((x) => x.problem === id32),
        objections: objectionsOf(s, id32), decisions: s ? decisionsOf(s, id32).map(({ by, round, vote, reason, objections, at }) => ({ by, round, vote, reason, objections, at })) : [] }];
    }

    // one commit as the chain holds it: the site asks for every receipt it keeps, so an old or imported receipt shows the true state
    if (req.method === "GET" && r1 === "commits" && isKey(r2) && isHex(r3, 32)) {
      const s = await state(), address = A.commit(r2, Buffer.from(r3, "hex")).toBase58(), c = s.commits.find((x) => x.address === address);
      if (!c) return [200, { now: s.now, commit: address, onChain: false }];
      const v = s.verdicts.find((x) => x.address === A.verdict(address).toBase58()), p = s.problems.find((x) => x.id === c.problem), rev = get("reveals", address);
      const failed = list("reports").filter((x) => x.commit === address && !x.passed);
      return [200, { now: s.now, commit: address, onChain: true, problem: c.problem, time: c.time, revealBy: c.time + REVEAL_SECONDS, revealed: !!rev,
        holds: !!p && p.commit === c.hash && p.author.equals(c.author) && ["claimed", "launched"].includes(p.status), withdrawn: !!v?.withdrawn, passed: !!v?.passed, votes: v?.votes.length ?? 0,
        inQueue: queueOf(s).some((x) => x.rec.commit === address), rejections: failed.length, log: failed.length >= 2 ? failed[0].log.slice(-3000) : null,
        decisions: v?.withdrawn ? decisionsOf(s, c.problem).filter((d) => d.commit === c.hash && d.vote !== "reject").map(({ vote, reason, at }) => ({ vote, reason, at })) : [] }];
    }

    // reveal: the proof and the salt must reproduce an on-chain commit, within 30 minutes of it
    if (req.method === "POST" && r1 === "reveal") {
      if (limited(ip, "reveal", 10, 60_000)) return [429, { error: "too many reveals, wait a minute" }];
      const { wallet, hash, salt, proof } = body ?? {};
      if (!isKey(wallet) || !isHex(hash, 32) || !isHex(salt, 32) || typeof proof !== "string") return [400, { error: "need wallet, hash (hex), salt (32 bytes hex) and proof (text)" }];
      const bytes = Buffer.from(proof, "utf8");
      if (bytes.length > MAX_PROOF) return [413, { error: `proof is larger than ${MAX_PROOF} bytes` }];
      if (commitHash(bytes, wallet, Buffer.from(salt, "hex")).toString("hex") !== hash) return [422, { error: "proof, wallet and salt do not give this hash" }];
      const commitAddr = A.commit(wallet, Buffer.from(hash, "hex"));
      if (get("reveals", commitAddr.toBase58())) return [409, { error: "already revealed" }];
      const info = await conn.getAccountInfo(commitAddr, "confirmed");
      const c = info && info.owner.equals(PROGRAM_ID) ? decode(info.data) : null;
      if (!c || c.kind !== "commit") return [404, { error: "no such commit on chain" }];
      const s = await state(true);
      if (s.now - c.time > REVEAL_SECONDS) return [410, { error: `the ${Math.round(REVEAL_SECONDS / 60)} minutes to reveal have passed: the commit has dropped out` }];
      const p = s.problems.find((x) => x.id === c.problem);
      if (!p || p.status === "launched" || p.status === "closed") return [409, { error: `the problem is ${p?.status ?? "missing"}` }];
      const rec = { commit: commitAddr.toBase58(), wallet: new PublicKey(wallet).toBase58(), hash, salt, problem: c.problem, commitTime: c.time, revealedAt: s.now,
        proofSha256: crypto.createHash("sha256").update(bytes).digest("hex"), bytes: bytes.length, proof };
      put("reveals", rec.commit, rec);
      return [201, { commit: rec.commit, problem: rec.problem, queued: true, public: `/api/reveals/${rec.commit}` }];
    }

    // reveals are public: an earlier commit wins on chain, so a copy is worthless
    if (req.method === "GET" && r1 === "reveals" && r2) {
      const rec = get("reveals", r2);
      return rec ? [200, { ...rec, reports: list("reports").filter((x) => x.commit === r2) }] : [404, { error: "not revealed" }];
    }

    if (req.method === "GET" && r1 === "queue") {
      const s = await state();
      const queue = queueOf(s).map(({ rec: { proof, ...rest }, passed }) => {
        const c = s.commits.find((x) => x.address === rest.commit);
        return { ...rest, passed, name: c?.name ?? null, symbol: c?.symbol ?? null, uri: c?.uri ?? null, proofUrl: `/api/reveals/${rest.commit}` };
      });
      return [200, { now: s.now, queue }];
    }

    // ---------- coin metadata: the picture and the JSON the coin's uri points to
    if (req.method === "POST" && r1 === "metadata") {
      if (limited(ip, "metadata", 6, 60_000)) return [429, { error: "too many uploads, wait a minute" }];
      if (!/^https:\/\//.test(PUBLIC_URL)) return [503, { error: "metadata hosting is not configured (PUBLIC_URL)" }];
      const { name, symbol, image, problem } = body ?? {};
      if (typeof name !== "string" || !name.trim() || Buffer.byteLength(name) > 32) return [400, { error: "name: 1 to 32 bytes" }];
      if (typeof symbol !== "string" || !/^[A-Za-z0-9]{1,10}$/.test(symbol)) return [400, { error: "symbol: 1 to 10 letters or digits" }];
      if (!isHex(problem, 32)) return [400, { error: "problem: the 32-byte id in hex" }];
      const m = /^data:image\/(png|jpeg|webp);base64,([A-Za-z0-9+/=]+)$/.exec(image ?? "");
      if (!m) return [400, { error: "image: a PNG, JPEG or WebP data URL" }];
      const bytes = Buffer.from(m[2], "base64");
      if (bytes.length > 400 * 1024) return [413, { error: "image is larger than 400 KB" }];
      const ext = { png: "png", jpeg: "jpg", webp: "webp" }[m[1]];
      const imgName = crypto.createHash("sha256").update(bytes).digest("hex").slice(0, 32) + "." + ext;
      fs.writeFileSync(path.join(DATA, "meta", imgName), bytes);
      const meta = { name: name.trim(), symbol: symbol.toUpperCase(), description: "A theorem coin on Eureka: launched only after a new proof passed the checks.", image: `${PUBLIC_URL}/meta/${imgName}`, external_url: findProblem(problem) ? `${SITE_URL}/problems/${findProblem(problem).id}` : SITE_URL, attributes: [{ trait_type: "problem", value: problem }] };
      const json = Buffer.from(JSON.stringify(meta));
      const jsonName = crypto.createHash("sha256").update(json).digest("hex").slice(0, 32) + ".json";
      fs.writeFileSync(path.join(DATA, "meta", jsonName), json);
      const uri = `${PUBLIC_URL}/meta/${jsonName}`;
      if (Buffer.byteLength(uri) > 200) return [500, { error: "PUBLIC_URL is too long for a coin uri" }];
      return [201, { uri, image: meta.image }];
    }

    // ---------- unsigned transactions for the wallet: the site never holds a key
    const unsigned = async (feePayer, ...ixs) => {
      const tx = new Transaction().add(ComputeBudgetProgram.setComputeUnitLimit({ units: 400_000 }), ...ixs);
      tx.feePayer = new PublicKey(feePayer);
      tx.recentBlockhash = (await conn.getLatestBlockhash("confirmed")).blockhash;
      return tx.serialize({ requireAllSignatures: false, verifySignatures: false }).toString("base64");
    };
    if (req.method === "POST" && r1 === "tx" && r2 === "commit") {
      if (limited(ip, "tx", 20, 60_000)) return [429, { error: "too many requests, wait a minute" }];
      const { wallet, hash, problem, name, symbol, uri } = body ?? {};
      if (!isKey(wallet) || !isHex(hash, 32) || !isHex(problem, 32)) return [400, { error: "need wallet, hash and problem" }];
      if (typeof name !== "string" || !name || Buffer.byteLength(name) > 32 || typeof symbol !== "string" || !/^[A-Za-z0-9]{1,10}$/.test(symbol)) return [400, { error: "name 1–32 bytes, symbol 1–10 letters or digits" }];
      if (typeof uri !== "string" || !/^https:\/\/.{1,192}$/.test(uri)) return [400, { error: "uri: an https link up to 200 bytes" }];
      const s = await state(true);
      const p = s.problems.find((x) => x.id === problem);
      const ixs = [];
      if (!p) {
        // nobody has committed to this problem yet: the same transaction registers it, with its proof that it is in the list on chain
        const q = findProblem(problem), l = openList();
        if (!q) return [404, { error: "no such problem in the list" }];
        if (!s.config || s.config.listRoot !== l.list.root) return [503, { error: "the problem list is being updated on chain: try again in a few minutes" }];
        ixs.push(I.problem({ payer: wallet, id32: q.id32, statementTrue: q.statement_true, statementFalse: q.statement_false, proof: q.proof }));
      } else if (p.status === "launched" || p.status === "closed") return [409, { error: `the problem is ${p.status}` }];
      if (await conn.getAccountInfo(A.commit(wallet, Buffer.from(hash, "hex")))) return [409, { error: "this commit already exists" }];
      ixs.push(I.commit({ author: wallet, hash, id32: problem, name, symbol: symbol.toUpperCase(), uri }));
      return [200, { transaction: await unsigned(wallet, ...ixs), registers: !p, commit: A.commit(wallet, Buffer.from(hash, "hex")).toBase58(), revealSeconds: REVEAL_SECONDS }];
    }
    // has the wallet's transaction landed? (the site has no RPC of its own)
    if (req.method === "GET" && r1 === "tx" && /^[1-9A-HJ-NP-Za-km-z]{64,90}$/.test(r2 ?? "")) {
      if (limited(ip, "txstatus", 120, 60_000)) return [429, { error: "too many requests, wait a minute" }];
      const st = (await conn.getSignatureStatuses([r2])).value[0];
      return [200, { signature: r2, status: !st ? "unknown" : st.err ? "failed" : st.confirmationStatus ?? "processed", error: st?.err ? JSON.stringify(st.err) : null }];
    }
    if (req.method === "POST" && r1 === "tx" && r2 === "launch") {
      if (limited(ip, "tx", 20, 60_000)) return [429, { error: "too many requests, wait a minute" }];
      const { payer, problem } = body ?? {};
      if (!isKey(payer) || !isHex(problem, 32)) return [400, { error: "need payer and problem" }];
      const s = await state(true);
      const p = s.problems.find((x) => x.id === problem);
      if (!p) return [404, { error: "no such problem on chain" }];
      if (p.status !== "claimed") return [409, { error: `the problem is ${p.status}: nothing to launch` }];
      if (p.pausedAt) return [409, { error: "an objection has paused the clock" }];
      const opens = p.readyAt + graceSeconds(s.config.objectionSeconds);
      if (s.now < opens) return [409, { error: s.now < p.readyAt ? `${p.readyAt - s.now} seconds of objections left` : `launch opens in ${opens - s.now} seconds` }];
      if (queueOf(s).some((x) => x.rec.problem === p.id)) return [409, { error: "an earlier commit on this problem is still being checked" }];
      if (standing(p, s).length) return [409, { error: "an objection to this claim has not been decided yet" }];
      return [200, { transaction: await unsigned(payer, I.launch({ id32: problem, author: p.author, payer, dbcConfig: s.config.dbcConfig })), mint: A.mint(Buffer.from(problem, "hex")).toBase58(), author: p.author.toBase58() }];
    }


    // ---------- a launched coin: its Meteora pool and the author's unclaimed share
    const coin = async (problemHex) => {
      const s = await state();
      const p = s.problems.find((x) => x.id === problemHex);
      if (!p) return [404, { error: "no such problem on chain" }];
      if (p.status !== "launched") return [409, { error: `the problem is ${p.status}: no coin yet` }];
      const mint = A.mint(Buffer.from(problemHex, "hex")), pool = dbcPoolAddress(s.config.dbcConfig, mint);
      const info = await conn.getAccountInfo(pool);
      const ps = info && decodePool(info.data);
      if (!ps) return [502, { error: "the coin's pool could not be read" }];
      const mintInfo = await conn.getAccountInfo(mint);
      return [200, { p, ps, pool, mint, baseTokenProgram: mintInfo?.owner ?? TOKEN_PROGRAM, view: {
        problem: problemHex, mint: mint.toBase58(), pool: pool.toBase58(), creator: ps.creator.toBase58(), author: p.author.toBase58(),
        solInCurve: ps.quoteReserve.toString(), tokensInCurve: ps.baseReserve.toString(), migrated: ps.isMigrated, migrationProgress: ps.migrationProgress,
        creatorFees: { lamports: ps.creatorQuoteFee.toString(), tokens: ps.creatorBaseFee.toString() },
      } }];
    };
    if (req.method === "GET" && r1 === "coins" && isHex(r2, 32)) {
      const [st, c] = await coin(r2);
      return [st, st === 200 ? c.view : c];
    }
    if (req.method === "POST" && r1 === "tx" && r2 === "claim") {
      if (limited(ip, "tx", 20, 60_000)) return [429, { error: "too many requests, wait a minute" }];
      const { wallet, problem } = body ?? {};
      if (!isKey(wallet) || !isHex(problem, 32)) return [400, { error: "need wallet and problem" }];
      const [st, c] = await coin(problem);
      if (st !== 200) return [st, c];
      if (!c.ps.creator.equals(new PublicKey(wallet))) return [403, { error: "only the coin's author can claim its creator fees" }];
      if (c.ps.creatorQuoteFee === 0n && c.ps.creatorBaseFee === 0n) return [409, { error: "nothing to claim yet" }];
      return [200, { transaction: await unsigned(wallet, ...claimCreatorFeeInstructions({ creator: wallet, pool: c.pool, poolState: c.ps, baseTokenProgram: c.baseTokenProgram })),
        lamports: c.ps.creatorQuoteFee.toString(), tokens: c.ps.creatorBaseFee.toString(),
        note: c.ps.isMigrated ? "the curve has migrated: this claims what built up on the curve; fees from the Meteora DAMM v2 pool are claimed there" : null }];
    }

    // a checker reports its result (signed with its key); the verdict itself is its own transaction
    if (req.method === "POST" && r1 === "reports") {
      const { commit, checker, side, passed, log = "", signature } = body ?? {};
      const s = await state();
      if (!s.config?.checkers.some((k) => k.toBase58() === checker)) return [403, { error: "not a checker of this program" }];
      const msg = `eureka-report:${commit}:${side}:${passed ? 1 : 0}`;
      if (!ed25519Verify(checker, msg, signature ?? "")) return [401, { error: "bad signature" }];
      if (!get("reveals", commit)) return [404, { error: "not revealed" }];
      put("reports", `${commit}-${checker}`, { commit, checker, side, passed: !!passed, log: String(log).slice(0, 20000), at: Math.floor(Date.now() / 1000) });
      return [201, { ok: true }];
    }

    // objections: during the 60 minutes of a claim; a mathematician pauses the clock on chain
    if (req.method === "POST" && r1 === "objections" && !r2) {
      if (limited(ip, "objection", 5, 60_000)) return [429, { error: "too many objections, wait a minute" }];
      const { problem, reason, text = "", links = [], contact = "" } = body ?? {};
      if (!isHex(problem, 32)) return [400, { error: "problem: the 32-byte id in hex" }];
      if (!["already_proved", "wrong_statement", "not_authors"].includes(reason)) return [400, { error: "reason: already_proved, wrong_statement or not_authors" }];
      if (typeof text !== "string" || text.trim().length < 20 || text.length > 4000) return [400, { error: "text: 20 to 4000 characters" }];
      if (!Array.isArray(links) || links.length > 5 || links.some((l) => typeof l !== "string" || !/^https:\/\/[^\s]{3,300}$/.test(l))) return [400, { error: "links: up to 5 https links" }];
      const s = await state(true);
      const p = s.problems.find((x) => x.id === problem);
      if (!p || p.status !== "claimed") return [409, { error: "there is no claim on this problem to object to" }];
      if (!p.pausedAt && s.now >= p.readyAt) return [409, { error: "the 60 minutes are over" }];
      const o = { id: crypto.randomUUID(), problem, round: p.round, commit: p.commit, reason, text: text.trim(), links, contact: String(contact).slice(0, 200), at: s.now };
      put("objections", o.id, o);
      return [201, publicObjection({ ...o, status: "open" })];
    }

    // the three mathematicians see objections with the objector's contact ("eureka-objections:<unix seconds>", signed, valid 2 minutes)
    const isMath = async (key) => { const s = await state(); return !!s.config && s.config.mathematicians.some((m) => m.toBase58() === key); };
    if (req.method === "POST" && r1 === "objections" && r2 === "private") {
      if (limited(ip, "private", 30, 60_000)) return [429, { error: "too many requests, wait a minute" }];
      const { mathematician, ts, signature } = body ?? {};
      const now = Math.floor(Date.now() / 1000);
      if (!isKey(mathematician) || !Number.isInteger(ts) || Math.abs(now - ts) > 120) return [400, { error: "need mathematician and a fresh ts" }];
      if (!(await isMath(mathematician))) return [403, { error: "not one of the three mathematicians" }];
      if (!ed25519Verify(mathematician, `eureka-objections:${ts}`, signature ?? "")) return [401, { error: "bad signature" }];
      return [200, { objections: withStatus(await state(), null) }];
    }
    // a mathematician's decision in words: which objections he answers with his vote in this round, and why. It is public from
    // the moment his vote is on chain, and cannot be changed after that. Signed: "eureka-decision:<problem>:<round>:<vote>:<ids>:<sha256 of the reason>"
    if (req.method === "POST" && r1 === "decisions") {
      if (limited(ip, "private", 30, 60_000)) return [429, { error: "too many requests, wait a minute" }];
      const { mathematician, problem, round, vote, objections = [], reason, signature } = body ?? {};
      if (!isHex(problem, 32) || !Number.isInteger(round) || round < 0 || round > 65535 || !VOTE_NAMES.includes(vote)) return [400, { error: "need problem, round and vote (reject, reopen or close)" }];
      if (typeof reason !== "string" || reason.trim().length < 10 || reason.length > 4000) return [400, { error: "reason: 10 to 4000 characters, it is public" }];
      if (!Array.isArray(objections) || objections.length > 200 || !objections.every(isUuid)) return [400, { error: "objections: a list of ids" }];
      if (!isKey(mathematician) || !(await isMath(mathematician))) return [403, { error: "not one of the three mathematicians" }];
      if (!ed25519Verify(mathematician, `eureka-decision:${problem}:${round}:${vote}:${objections.join(",")}:${crypto.createHash("sha256").update(reason, "utf8").digest("hex")}`, signature ?? "")) return [401, { error: "bad signature" }];
      const s = await state(true), p = s.problems.find((x) => x.id === problem), about = objections.map((id) => get("objections", id));
      if (!p) return [404, { error: "no such problem on chain" }];
      if (about.some((o) => !o || o.problem !== problem || o.round > round)) return [404, { error: "an objection in the list is not on this claim" }];
      const name = `${problem}-${round}-${mathematician}`, seat = s.config.mathematicians.findIndex((m) => m.toBase58() === mathematician);
      const ruling = s.rulings.find((x) => x.problem === problem && x.round === round), cast = VOTE_NAMES.find((v) => ruling?.[v].includes(seat));
      if (cast ? !!get("decisions", name) || cast !== vote : !(p.status === "claimed" && p.round === round)) return [409, { error: cast ? "your vote in this round is on chain already, its reason cannot change" : "this round is over" }];
      if (!cast && about.some((o) => o.commit !== p.commit)) return [404, { error: "an objection in the list is not on this claim" }];
      put("decisions", name, { problem, round, commit: cast ? about[0]?.commit ?? null : p.commit, by: mathematician, vote, objections, reason: reason.trim(), signature, signedReason: reason, at: Math.floor(Date.now() / 1000) });
      return [201, { ok: true }];
    }
    if (req.method === "GET" && r1 === "objections") {
      const pid = url.searchParams.get("problem");
      return [200, { objections: objectionsOf(await state(), pid) }];
    }
    return [404, { error: "not found" }];
  }

  // nothing a visitor sends may stop the process: whatever is thrown ends as an answer to that one request
  return http.createServer((req, res) => {
    handle(req, res).catch((e) => {
      console.error(new Date().toISOString(), "request:", String(e?.message ?? e).replace(/api-key=[^&\s"]+/g, "api-key=…"));
      if (!res.headersSent) res.writeHead(400, { "content-type": "application/json; charset=utf-8" });
      res.end(res.writableEnded ? undefined : '{"error":"bad request"}');
    });
  });
  async function handle(req, res) {
    res.setHeader("access-control-allow-origin", ORIGIN);
    res.setHeader("access-control-allow-headers", "content-type");
    res.setHeader("access-control-allow-methods", "GET,POST,OPTIONS");
    if (req.method === "OPTIONS") { res.writeHead(204); return res.end(); }
    if (req.method === "HEAD") req.method = "GET"; // Node leaves the body out by itself
    const url = new URL(req.url, "http://x");
    let body = null;
    if (req.method === "POST") {
      const chunks = []; let size = 0;
      for await (const c of req) { size += c.length; if (size > MAX_PROOF * 2 + 65536) { res.writeHead(413); return res.end('{"error":"body too large"}'); } chunks.push(c); }
      try { body = JSON.parse(Buffer.concat(chunks).toString("utf8") || "null"); } catch { res.writeHead(400, { "content-type": "application/json" }); return res.end('{"error":"body must be JSON"}'); }
    }
    let status = 500, out = { error: "internal error" };
    try { const r = await route(req, res, url, body); if (r === null) return; [status, out] = r; }
    catch (e) {
      console.error(new Date().toISOString(), req.method, url.pathname, String(e?.message ?? e).replace(/api-key=[^&\s"]+/g, "api-key=…"));
      // a failing RPC is not our bug: say so, without the RPC address (it may hold a key)
      if (/fetch failed|failed to get|429|503|ECONN|ETIMEDOUT|Block not available/i.test(String(e?.message))) [status, out] = [502, { error: "the Solana node is not answering right now, try again shortly" }];
    }
    res.writeHead(status, { "content-type": "application/json; charset=utf-8", "cache-control": "no-store" });
    res.end(JSON.stringify(out));
  }
}

if (process.argv[1] && path.resolve(process.argv[1]) === path.resolve(new URL(import.meta.url).pathname)) {
  const port = Number(env("PORT", 8787));
  createServer().listen(port, () => console.log(`eureka backend on :${port}, program ${env("PROGRAM_ID")}`));
}
