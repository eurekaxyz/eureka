// Eureka launch program client: addresses, instructions and account layouts.
// Layouts mirror program/src/lib.rs; change both together.
import { createHash } from "node:crypto";
import { PublicKey, SystemProgram, TransactionInstruction } from "@solana/web3.js";

export const DBC = new PublicKey("dbcij3LWUppWqq96dh6gJWwBifmcGfLSB5D4DuSMaqN");
export const LOADER = new PublicKey("BPFLoaderUpgradeab1e11111111111111111111111");
export const NATIVE_MINT = new PublicKey("So11111111111111111111111111111111111111112");
export const TOKEN_PROGRAM = new PublicKey("TokenkegQfeZyiNwAJbNbGKPFXCWuBvf9Ss623VQ5DA");
export const METAPLEX = new PublicKey("metaqbxxUerdq28cj1RbAWkYQm3ybzjb6a8bt518x1s");

export const STATUS = ["open", "claimed", "launched", "closed"];
export const sha256 = (...parts) => createHash("sha256").update(Buffer.concat(parts.map((p) => (typeof p === "string" ? Buffer.from(p, "utf8") : Buffer.from(p))))).digest();
/** the 32-byte id of a catalog problem, as the program and the coin's mint use it */
export const problemId = (slug) => sha256(slug);

export function addresses(programId) {
  const pid = new PublicKey(programId);
  const pda = (...seeds) => PublicKey.findProgramAddressSync(seeds.map((s) => Buffer.from(s)), pid)[0];
  const u16 = (n) => { const b = Buffer.alloc(2); b.writeUInt16LE(n); return b; };
  return {
    programId: pid,
    config: pda("config"),
    creator: pda("creator"),
    programData: PublicKey.findProgramAddressSync([pid.toBuffer()], LOADER)[0],
    problem: (id) => pda("problem", id),
    mint: (id) => pda("mint", id),
    commit: (author, hash) => pda("commit", new PublicKey(author).toBuffer(), hash),
    verdict: (commit) => pda("verdict", new PublicKey(commit).toBuffer()),
    ruling: (id, round) => pda("ruling", id, u16(round)),
  };
}

// ---------- account layouts
const TAGS = { config: "EUCONFG2", problem: "EUPROBL2", commit: "EUCOMMT2", verdict: "EUVERDT3", ruling: "EURULNG2" };
export const SIZES = { config: 305, problem: 443, commit: 358, verdict: 44, ruling: 46 };
const pk = (d, o) => new PublicKey(d.subarray(o, o + 32));
const str = (d, o, cap) => { const n = Math.min(d[o], cap); return d.subarray(o + 1, o + 1 + n).toString("utf8"); };
const i64 = (d, o) => Number(d.readBigInt64LE(o));
export const VOTES = { reject: 0, reopen: 1, close: 2 };
// launch opens this long after the objections end, so that the last objection can still stop the clock (Config::grace in lib.rs)
export const graceSeconds = (objectionSeconds) => Math.floor(objectionSeconds / 20);

const tagOf = (d) => d.subarray(0, 8).toString("latin1");
const bits = (b) => [0, 1, 2].filter((i) => b & (1 << i));

export function decode(data) {
  const d = Buffer.from(data);
  switch (tagOf(d)) {
    case TAGS.config: return {
      kind: "config", admin: pk(d, 8), dbcConfig: pk(d, 40),
      checkers: [0, 1, 2].map((i) => pk(d, 72 + 32 * i)), mathematicians: [0, 1, 2].map((i) => pk(d, 168 + 32 * i)),
      listRoot: d.subarray(264, 296).toString("hex"), objectionSeconds: i64(d, 296),
    };
    case TAGS.problem: return {
      kind: "problem", id: d.subarray(8, 40).toString("hex"), statementTrue: d.subarray(40, 72).toString("hex"), statementFalse: d.subarray(72, 104).toString("hex"),
      status: STATUS[d[105]] ?? "unknown", side: d[106] === 1 ? "true" : "false", round: d.readUInt16LE(107),
      author: pk(d, 109), commit: d.subarray(141, 173).toString("hex"), commitTime: i64(d, 173), readyAt: i64(d, 181), pausedAt: i64(d, 189),
      name: str(d, 197, 32), symbol: str(d, 230, 10), uri: str(d, 241, 200),
    };
    case TAGS.commit: return {
      kind: "commit", hash: d.subarray(8, 40).toString("hex"), problem: d.subarray(40, 72).toString("hex"), author: pk(d, 72), time: i64(d, 104),
      name: str(d, 112, 32), symbol: str(d, 145, 10), uri: str(d, 156, 200),
    };
    case TAGS.verdict: {
      const no = bits(d[40]), yes = bits(d[41]), side = yes.length >= no.length ? "true" : "false"; // the side with more votes
      return { kind: "verdict", hash: d.subarray(8, 40).toString("hex"), side, votes: side === "true" ? yes : no, against: side === "true" ? no : yes, passed: Math.max(yes.length, no.length) >= 2, withdrawn: d[42] === 1 };
    }
    case TAGS.ruling: return { kind: "ruling", problem: d.subarray(8, 40).toString("hex"), round: d.readUInt16LE(40), reopen: bits(d[42]), reject: bits(d[43]), close: bits(d[44]) };
    default: return null;
  }
}

// ---------- instructions
const field = (s, cap) => {
  const b = Buffer.from(s, "utf8");
  if (b.length > cap) throw new Error(`"${s}" is longer than ${cap} bytes`);
  return Buffer.concat([Buffer.from([b.length]), b, Buffer.alloc(cap - b.length)]);
};
const le64 = (v) => { const b = Buffer.alloc(8); b.writeBigInt64LE(BigInt(v)); return b; };
const acc = (pubkey, isWritable = false, isSigner = false) => ({ pubkey: new PublicKey(pubkey), isSigner, isWritable });

export function instructions(programId) {
  const A = addresses(programId), sys = SystemProgram.programId;
  const ix = (tag, keys, ...data) => new TransactionInstruction({ programId: A.programId, keys, data: Buffer.concat([Buffer.from(tag), ...data]) });
  return {
    A,
    init: ({ authority, admin, dbcConfig, checkers, mathematicians, objectionSeconds }) =>
      ix("eu:init_", [acc(A.config, true), acc(authority, true, true), acc(A.programData), acc(sys)],
        new PublicKey(admin).toBuffer(), new PublicKey(dbcConfig).toBuffer(), ...[...checkers, ...mathematicians].map((k) => new PublicKey(k).toBuffer()), le64(objectionSeconds)),
    list: ({ admin, root }) => ix("eu:list_", [acc(A.config, true), acc(admin, false, true)], Buffer.from(root, "hex")),
    problem: ({ payer, id32, statementTrue, statementFalse, proof }) =>
      ix("eu:probl", [acc(A.config), acc(payer, true, true), acc(A.problem(Buffer.from(id32, "hex")), true), acc(sys)],
        Buffer.from(id32, "hex"), Buffer.from(statementTrue, "hex"), Buffer.from(statementFalse, "hex"), Buffer.from([0]), ...proof.map((h) => Buffer.from(h, "hex"))),
    commit: ({ author, hash, id32, name, symbol, uri }) => {
      const h = Buffer.from(hash, "hex"), id = Buffer.from(id32, "hex");
      return ix("eu:commt", [acc(A.config), acc(author, true, true), acc(A.commit(author, h), true), acc(A.problem(id)), acc(sys)],
        h, id, field(name, 32), field(symbol, 10), field(uri, 200));
    },
    approve: ({ checker, author, hash, id32, side }) => {
      const c = A.commit(author, Buffer.from(hash, "hex"));
      return ix("eu:apprv", [acc(A.config), acc(checker, true, true), acc(A.verdict(c), true), acc(c), acc(A.problem(Buffer.from(id32, "hex")), true), acc(sys)], Buffer.from([side === "true" || side === 1 ? 1 : 0]));
    },
    // a mathematician or a checker
    pause: ({ signer, id32 }) => ix("eu:pause", [acc(A.config), acc(signer, false, true), acc(A.problem(Buffer.from(id32, "hex")), true)]),
    // a checker, while an earlier commit on the same problem is still being checked
    hold: ({ checker, id32, author, hash }) => {
      const c = A.commit(author, Buffer.from(hash, "hex"));
      return ix("eu:hold_", [acc(A.config), acc(checker, false, true), acc(A.problem(Buffer.from(id32, "hex")), true), acc(c), acc(A.verdict(c))]);
    },
    // author and commit: of the claim that holds the problem
    rule: ({ mathematician, id32, round, vote, author, commit }) => {
      const id = Buffer.from(id32, "hex");
      return ix("eu:rule_", [acc(A.config), acc(mathematician, true, true), acc(A.ruling(id, round), true), acc(A.problem(id), true), acc(A.verdict(A.commit(author, Buffer.from(commit, "hex"))), true), acc(sys)],
        Buffer.from([VOTES[vote] ?? vote]));
    },
    // launch: anyone pays; the pool goes on Eureka's DBC config with the program's mint, the author becomes its creator
    launch: ({ id32, author, payer, dbcConfig }) => {
      const id = Buffer.from(id32, "hex");
      return ix("eu:launc", [acc(A.config), acc(A.problem(id), true), acc(author), acc(A.creator), acc(DBC), ...dbcPoolAccounts(dbcConfig, A.mint(id), payer, A.creator)], id);
    },
  };
}

// ---------- Meteora DBC accounts for initialize_virtual_pool_with_spl_token, in its order (derivations as in Meteora's tests)
const dbcPda = (...seeds) => PublicKey.findProgramAddressSync(seeds, DBC)[0];
export const dbcPoolAddress = (config, mint) => {
  const [a, b] = [new PublicKey(mint).toBuffer(), NATIVE_MINT.toBuffer()];
  const [hi, lo] = Buffer.compare(a, b) === 1 ? [a, b] : [b, a];
  return dbcPda(Buffer.from("pool"), new PublicKey(config).toBuffer(), hi, lo);
};
export function dbcPoolAccounts(config, mint, payer, creator) {
  const pool = dbcPoolAddress(config, mint);
  const vault = (m) => dbcPda(Buffer.from("token_vault"), new PublicKey(m).toBuffer(), pool.toBuffer());
  const metadata = PublicKey.findProgramAddressSync([Buffer.from("metadata"), METAPLEX.toBuffer(), new PublicKey(mint).toBuffer()], METAPLEX)[0];
  return [
    acc(config), acc(dbcPda(Buffer.from("pool_authority"))), acc(creator), acc(mint, true), acc(NATIVE_MINT), acc(pool, true),
    acc(vault(mint), true), acc(vault(NATIVE_MINT), true), acc(metadata, true), acc(METAPLEX), acc(payer, true, true),
    acc(TOKEN_PROGRAM), acc(TOKEN_PROGRAM), acc(SystemProgram.programId), acc(dbcPda(Buffer.from("__event_authority"))), acc(DBC),
  ];
}

// ---------- the coin after launch: Meteora's pool (offsets from the DBC IDL, bytemuck repr C) and the author's fee claim
export const ATA_PROGRAM = new PublicKey("ATokenGPvbdGVxr1b2hvZbsiqW5xWH25efTNsLJA8knL");
export const TOKEN_2022 = new PublicKey("TokenzQdBNbLqP5VEhdkAS6EPFLC1PHnBqCXEpPxuEb");
const POOL_DISC = Buffer.from([213, 224, 5, 209, 98, 69, 119, 92]);
export function decodePool(data) {
  const d = Buffer.from(data);
  if (d.length < 424 || !d.subarray(0, 8).equals(POOL_DISC)) return null;
  const key = (o) => new PublicKey(d.subarray(o, o + 32));
  return {
    config: key(72), creator: key(104), baseMint: key(136), baseVault: key(168), quoteVault: key(200),
    baseReserve: d.readBigUInt64LE(232), quoteReserve: d.readBigUInt64LE(240),
    isMigrated: d[305] === 1, migrationProgress: d[308],
    totalTradingQuoteFee: d.readBigUInt64LE(336), finishCurveTimestamp: d.readBigUInt64LE(344),
    creatorBaseFee: d.readBigUInt64LE(352), creatorQuoteFee: d.readBigUInt64LE(360),
  };
}
export const ata = (mint, owner, tokenProgram = TOKEN_PROGRAM) =>
  PublicKey.findProgramAddressSync([new PublicKey(owner).toBuffer(), new PublicKey(tokenProgram).toBuffer(), new PublicKey(mint).toBuffer()], ATA_PROGRAM)[0];
export const createAtaIdempotent = (payer, owner, mint, tokenProgram) => new TransactionInstruction({
  programId: ATA_PROGRAM, data: Buffer.from([1]),
  keys: [acc(payer, true, true), acc(ata(mint, owner, tokenProgram), true), acc(owner), acc(mint), acc(SystemProgram.programId), acc(tokenProgram)],
});
const closeAccount = (account, owner) => new TransactionInstruction({ programId: TOKEN_PROGRAM, data: Buffer.from([9]), keys: [acc(account, true), acc(owner, true), acc(owner, false, true)] });
/** the author's claim of the creator share: token accounts made if missing, both fees claimed, wSOL unwrapped back to SOL */
export function claimCreatorFeeInstructions({ creator, pool, poolState, baseTokenProgram = TOKEN_PROGRAM }) {
  const c = new PublicKey(creator), max = Buffer.alloc(16, 0xff);
  const baseAta = ata(poolState.baseMint, c, baseTokenProgram), quoteAta = ata(NATIVE_MINT, c);
  const dbcPda = (...seeds) => PublicKey.findProgramAddressSync(seeds, DBC)[0];
  const claim = new TransactionInstruction({
    programId: DBC, data: Buffer.concat([Buffer.from([82, 220, 250, 189, 3, 85, 107, 45]), max]),
    keys: [acc(dbcPda(Buffer.from("pool_authority"))), acc(pool, true), acc(baseAta, true), acc(quoteAta, true), acc(poolState.baseVault, true), acc(poolState.quoteVault, true),
      acc(poolState.baseMint), acc(NATIVE_MINT), acc(c, false, true), acc(baseTokenProgram), acc(TOKEN_PROGRAM), acc(dbcPda(Buffer.from("__event_authority"))), acc(DBC)],
  });
  return [createAtaIdempotent(c, c, poolState.baseMint, baseTokenProgram), createAtaIdempotent(c, c, NATIVE_MINT, TOKEN_PROGRAM), claim, closeAccount(quoteAta, c)];
}

/** every account the program owns, decoded, grouped by kind */
export async function readAll(connection, programId) {
  const out = { config: null, problems: [], commits: [], verdicts: [], rulings: [] };
  const pid = new PublicKey(programId);
  // one request for every account of the program (public nodes rate-limit this call hard), sorted by kind after
  const sizes = new Map(Object.entries(SIZES).map(([k, n]) => [n, k]));
  const accounts = await connection.getProgramAccounts(pid, { commitment: "confirmed" });
  for (const { pubkey, account } of accounts) {
    const kind = sizes.get(account.data.length), v = kind && decode(account.data);
    if (!v || v.kind !== kind) continue;
    v.address = pubkey.toBase58();
    if (kind === "config") out.config = v; else out[kind + "s"].push(v);
  }
  return out;
}

/** the commit hash a reveal must reproduce: sha256(proof bytes | wallet address in base58 | salt) */
export const commitHash = (proof, wallet, salt) => sha256(Buffer.from(proof), Buffer.from(new PublicKey(wallet).toBase58(), "utf8"), Buffer.from(salt));
