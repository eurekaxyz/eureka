// Eureka stage 3: the whole path on chain, from the open problem list to the launched coin.
// The mint is a PDA of the program (one coin per theorem, address known in advance); the program
// signs for the pool creator, then hands the creator role to the author. The author claims the
// creator share of trading fees on the curve, and position fees on DAMM v2 after migration.
import { getAssociatedTokenAddressSync, NATIVE_MINT, TOKEN_PROGRAM_ID, createAssociatedTokenAccountIdempotentInstruction } from "@solana/spl-token";
import { ComputeBudgetProgram, Keypair, LAMPORTS_PER_SOL, PublicKey, SystemProgram, Transaction, TransactionInstruction } from "@solana/web3.js";
import { BN } from "@anchor-lang/core";
import { expect } from "chai";
import { createHash } from "crypto";
import fs from "fs";
import path from "path";
import {
  BaseFee,
  claimCreatorTradingFee,
  ConfigParameters,
  createConfig,
  CreateConfigParams,
  swap,
  SwapMode,
} from "./instructions";
import { createMeteoraDammV2Metadata, derivePositionNftAccount, migrateToDammV2 } from "./instructions/dammV2Migration";
import {
  createDammV2Config,
  createDammV2Operator,
  createDammV2Program,
  createVirtualCurveProgram,
  DammV2OperatorPermission,
  deriveMetadataAccount,
  derivePoolAddress,
  derivePoolAuthority,
  deriveTokenVaultAddress,
  encodePermissions,
  generateAndFund,
  getTokenAccount,
  MAX_SQRT_PRICE,
  MIN_SQRT_PRICE,
  sendTransactionMaybeThrow,
  startSvm,
  U64_MAX,
} from "./utils";
import { getVirtualPool } from "./utils/fetcher";
import { VirtualCurveProgram } from "./utils/types";
import { LiteSVM } from "./utils/litesvmCompat";
import { wrapSOL } from "./utils/token";

const SO = path.resolve(process.env.EUREKA ?? "../eureka", "program/build/eureka_launch.so");
const LOADER = new PublicKey("BPFLoaderUpgradeab1e11111111111111111111111");
const DBC = new PublicKey("dbcij3LWUppWqq96dh6gJWwBifmcGfLSB5D4DuSMaqN");
const METAPLEX = new PublicKey("metaqbxxUerdq28cj1RbAWkYQm3ybzjb6a8bt518x1s");
const PROGRAM_KP = Keypair.generate();
const EU = PROGRAM_KP.publicKey;
const [PROGRAM_DATA] = PublicKey.findProgramAddressSync([EU.toBuffer()], LOADER);
const [EU_CONFIG] = PublicKey.findProgramAddressSync([Buffer.from("config")], EU);
const [CREATOR] = PublicKey.findProgramAddressSync([Buffer.from("creator")], EU);
const mintPda = (id: Buffer) => PublicKey.findProgramAddressSync([Buffer.from("mint"), id], EU)[0];
const [DBC_EVENT_AUTHORITY] = PublicKey.findProgramAddressSync([Buffer.from("__event_authority")], DBC);

function deployEureka(svm: LiteSVM, authority: Keypair) {
  const so = fs.readFileSync(SO);
  const buffer = Keypair.generate();
  const send = (ixs: TransactionInstruction[], signers: Keypair[]) => sendTransactionMaybeThrow(svm, new Transaction().add(...ixs), signers);
  const bufLen = 37 + so.length;
  send([
    SystemProgram.createAccount({ fromPubkey: authority.publicKey, newAccountPubkey: buffer.publicKey, lamports: Number(svm.getRent().minimumBalance(BigInt(bufLen))), space: bufLen, programId: LOADER }),
    new TransactionInstruction({ programId: LOADER, keys: [{ pubkey: buffer.publicKey, isSigner: false, isWritable: true }, { pubkey: authority.publicKey, isSigner: false, isWritable: false }], data: Buffer.alloc(4) }),
  ], [authority, buffer]);
  for (let o = 0; o < so.length; o += 900) {
    const bytes = so.subarray(o, o + 900);
    const data = Buffer.alloc(16 + bytes.length);
    data.writeUInt32LE(1, 0); data.writeUInt32LE(o, 4); data.writeBigUInt64LE(BigInt(bytes.length), 8); bytes.copy(data, 16);
    send([new TransactionInstruction({ programId: LOADER, keys: [{ pubkey: buffer.publicKey, isSigner: false, isWritable: true }, { pubkey: authority.publicKey, isSigner: true, isWritable: false }], data })], [authority]);
  }
  const d = Buffer.alloc(12); d.writeUInt32LE(2, 0); d.writeBigUInt64LE(BigInt(so.length), 4);
  send([
    SystemProgram.createAccount({ fromPubkey: authority.publicKey, newAccountPubkey: EU, lamports: Number(svm.getRent().minimumBalance(36n)), space: 36, programId: LOADER }),
    new TransactionInstruction({
      programId: LOADER,
      keys: [
        { pubkey: authority.publicKey, isSigner: true, isWritable: true },
        { pubkey: PROGRAM_DATA, isSigner: false, isWritable: true },
        { pubkey: EU, isSigner: false, isWritable: true },
        { pubkey: buffer.publicKey, isSigner: false, isWritable: true },
        { pubkey: new PublicKey("SysvarRent111111111111111111111111111111111"), isSigner: false, isWritable: false },
        { pubkey: new PublicKey("SysvarC1ock11111111111111111111111111111111"), isSigner: false, isWritable: false },
        { pubkey: SystemProgram.programId, isSigner: false, isWritable: false },
        { pubkey: authority.publicKey, isSigner: true, isWritable: false },
      ],
      data: d,
    }),
  ], [authority, PROGRAM_KP]);
  svm.warpToSlot(svm.getClock().slot + 2n);
}


const H = (...parts: Buffer[]) => createHash("sha256").update(Buffer.concat(parts)).digest();
const PDA = (...seeds: Buffer[]) => PublicKey.findProgramAddressSync(seeds, EU)[0];
const problemPda = (id: Buffer) => PDA(Buffer.from("problem"), id);
const commitPda = (author: PublicKey, h: Buffer) => PDA(Buffer.from("commit"), author.toBuffer(), h);
const verdictPda = (commit: PublicKey) => PDA(Buffer.from("verdict"), commit.toBuffer());
const rulingPda = (id: Buffer, round: number) => { const r = Buffer.alloc(2); r.writeUInt16LE(round); return PDA(Buffer.from("ruling"), id, r); };
const authorOf = new Map<string, PublicKey>(); // commit hash -> its author, for the tests
const strField = (s: string, cap: number) => {
  const b = Buffer.from(s, "utf8");
  if (b.length > cap) throw new Error("too long");
  return Buffer.concat([Buffer.from([b.length]), b, Buffer.alloc(cap - b.length)]);
};
const i64 = (v: bigint) => { const b = Buffer.alloc(8); b.writeBigInt64LE(v); return b; };
const acc = (pubkey: PublicKey, isWritable = false, isSigner = false) => ({ pubkey, isSigner, isWritable });
const ix = (tag: string, keys: any[], ...data: Buffer[]) => new TransactionInstruction({ programId: EU, keys, data: Buffer.concat([Buffer.from(tag), ...data]) });

// the open list: leaf = sha256(0 | id | true | false | kind), node = sha256(1 | low | high)
type Leaf = { id: Buffer; t: Buffer; f: Buffer; level: number };
const leafBody = (p: Leaf) => Buffer.concat([p.id, p.t, p.f, Buffer.from([p.level])]);
function merkle(leaves: Leaf[]) {
  let level = leaves.map((p) => H(Buffer.from([0]), leafBody(p)));
  const layers = [level];
  while (level.length > 1) {
    const next: Buffer[] = [];
    for (let i = 0; i < level.length; i += 2) {
      const a = level[i], b = level[i + 1] ?? level[i];
      next.push(Buffer.compare(a, b) <= 0 ? H(Buffer.from([1]), a, b) : H(Buffer.from([1]), b, a));
    }
    layers.push(next); level = next;
  }
  const proof = (i: number) => layers.slice(0, -1).map((l, d) => { const j = (i >> d) ^ 1; return l[j] ?? l[j - 1]; });
  return { root: level[0], proof };
}

const initIx = (authority: PublicKey, admin: PublicKey, dbcConfig: PublicKey, checkers: PublicKey[], maths: PublicKey[], window: bigint) =>
  ix("eu:init_", [acc(EU_CONFIG, true), acc(authority, true, true), acc(PROGRAM_DATA), acc(SystemProgram.programId)],
    admin.toBuffer(), dbcConfig.toBuffer(), ...checkers.map((k) => k.toBuffer()), ...maths.map((k) => k.toBuffer()), i64(window));
const listIx = (admin: PublicKey, root: Buffer) => ix("eu:list_", [acc(EU_CONFIG, true), acc(admin, false, true)], root);
const problemIx = (payer: PublicKey, p: Leaf, proof: Buffer[]) =>
  ix("eu:probl", [acc(EU_CONFIG), acc(payer, true, true), acc(problemPda(p.id), true), acc(SystemProgram.programId)], leafBody(p), ...proof);
const commitIx = (author: PublicKey, h: Buffer, id: Buffer, name: string, symbol: string, uri: string) =>
  (authorOf.has(h.toString("hex")) || authorOf.set(h.toString("hex"), author), ix("eu:commt", [acc(EU_CONFIG), acc(author, true, true), acc(commitPda(author, h), true), acc(problemPda(id)), acc(SystemProgram.programId)],
    h, id, strField(name, 32), strField(symbol, 10), strField(uri, 200)));
const approveIx = (checker: PublicKey, h: Buffer, id: Buffer, side: number, author: PublicKey = authorOf.get(h.toString("hex"))!) =>
  ix("eu:apprv", [acc(EU_CONFIG), acc(checker, true, true), acc(verdictPda(commitPda(author, h)), true), acc(commitPda(author, h)), acc(problemPda(id), true), acc(SystemProgram.programId)], Buffer.from([side]));
let chainOf: LiteSVM; // the tests' chain: a ruling names the verdict of the claim that holds the problem
const holderVerdict = (id: Buffer) => { const s = problemState(chainOf, id); return verdictPda(commitPda(s.author, Buffer.from(s.commit))); };
const holdIx = (checker: PublicKey, id: Buffer, earlier: PublicKey) => ix("eu:hold_", [acc(EU_CONFIG), acc(checker, false, true), acc(problemPda(id), true), acc(earlier), acc(verdictPda(earlier))]);
const pauseIx = (math: PublicKey, id: Buffer) => ix("eu:pause", [acc(EU_CONFIG), acc(math, false, true), acc(problemPda(id), true)]);
const ruleIx = (math: PublicKey, id: Buffer, round: number, uphold: number) =>
  ix("eu:rule_", [acc(EU_CONFIG), acc(math, true, true), acc(rulingPda(id, round), true), acc(problemPda(id), true), acc(holderVerdict(id), true), acc(SystemProgram.programId)], Buffer.from([uphold]));
function launchIx(id: Buffer, author: PublicKey, payer: PublicKey, dbcConfig: PublicKey, mint = mintPda(id)) {
  const pool = derivePoolAddress(dbcConfig, mint, NATIVE_MINT);
  return ix("eu:launc", [
    acc(EU_CONFIG), acc(problemPda(id), true), acc(author), acc(CREATOR), acc(DBC),
    acc(dbcConfig), acc(derivePoolAuthority()), acc(CREATOR), acc(mint, true), acc(NATIVE_MINT), acc(pool, true),
    acc(deriveTokenVaultAddress(mint, pool), true), acc(deriveTokenVaultAddress(NATIVE_MINT, pool), true),
    acc(deriveMetadataAccount(mint), true), acc(METAPLEX), acc(payer, true, true), acc(TOKEN_PROGRAM_ID), acc(TOKEN_PROGRAM_ID),
    acc(SystemProgram.programId), acc(DBC_EVENT_AUTHORITY), acc(DBC),
  ], id);
}
const tx = (...ixs: TransactionInstruction[]) => new Transaction().add(ComputeBudgetProgram.setComputeUnitLimit({ units: 1_000_000 }), ...ixs);
const err = (n: number) => `custom program error: 0x${n.toString(16)}`;
const E = { NotAdmin: 2, BadAccount: 3, AlreadyRegistered: 7, AlreadyLaunched: 8, TooEarly: 9, WrongAuthor: 10, NotChecker: 13, NotMathematician: 14, AlreadyVoted: 15, Withdrawn: 16, LaterCommit: 17, NotClaimed: 18, NotPaused: 19, ListUnchanged: 20, ListNotSet: 21, NotInList: 22, WrongProblem: 23, Paused: 24, WindowOver: 25, Closed: 26, BadInput: 4, NothingToHoldFor: 27 };
const WINDOW = 3600n; // the objection window: 60 minutes
const GRACE = WINDOW / 20n; // launch opens 3 minutes later

// problem record fields (see the layout in lib.rs)
function problemState(svm: LiteSVM, id: Buffer) {
  const d = Buffer.from(svm.getAccount(problemPda(id))!.data);
  return { status: d[105], side: d[106], round: d.readUInt16LE(107), author: new PublicKey(d.subarray(109, 141)), commit: d.subarray(141, 173), readyAt: d.readBigInt64LE(181), pausedAt: d.readBigInt64LE(189) };
}

describe("eureka stage 3: open list, commit, 2-of-3 verdict, 60 minutes of objections, launch", () => {
  let svm: LiteSVM, program: VirtualCurveProgram;
  let meteoraAdmin: Keypair, partner: Keypair, euAdmin: Keypair, alice: Keypair, bob: Keypair, carol: Keypair, launcher: Keypair, buyer: Keypair, stranger: Keypair;
  let checkers: Keypair[], maths: Keypair[];
  let dbcConfig: PublicKey, pool: PublicKey;
  const leaf = (s: string): Leaf => ({ id: H(Buffer.from(s)), t: H(Buffer.from(s + ":true")), f: H(Buffer.from(s + ":false")), level: 0 });
  const P = ["erdos-1", "oeis-2", "wiki-3", "arxiv-4"].map(leaf);
  const tree = merkle(P);
  const ID = P[0].id;
  const now = () => svm.getClock().unixTimestamp;
  const warp = (secs: bigint) => { const c = svm.getClock(); c.unixTimestamp += secs; c.slot += 1n; svm.setClock(c); };
  const send = (signers: Keypair[], ...ixs: TransactionInstruction[]) => sendTransactionMaybeThrow(svm, tx(...ixs), signers);
  const fails = (code: number, signers: Keypair[], ...ixs: TransactionInstruction[]) => {
    try { send(signers, ...ixs); } catch (e) { expect(String(e)).to.include(err(code)); svm.expireBlockhash(); return; }
    throw new Error(`expected ${err(code)}`);
  };
  // a commit hash is sha256(proof | wallet | salt): the wallet is inside, so a copied hash is useless to anyone else
  const commitHash = (proof: string, wallet: PublicKey, salt: string) => H(Buffer.from(proof), wallet.toBuffer(), Buffer.from(salt));
  const hA = () => commitHash("theorem erdos_1 : True := by trivial", alice.publicKey, "salt-a");
  const hB = () => commitHash("theorem erdos_1 : True := by simp", bob.publicKey, "salt-b");
  const hC = () => commitHash("theorem erdos_1 : True := by decide", carol.publicKey, "salt-c");

  before(async () => {
    svm = startSvm(); chainOf = svm;
    program = createVirtualCurveProgram();
    [meteoraAdmin, partner, euAdmin, alice, bob, carol, launcher, buyer, stranger] = Array.from({ length: 9 }, () => generateAndFund(svm));
    checkers = [0, 1, 2].map(() => generateAndFund(svm));
    maths = [0, 1, 2].map(() => generateAndFund(svm));
    await createDammV2Operator(svm, { whitelistAddress: meteoraAdmin.publicKey, admin: meteoraAdmin, permission: encodePermissions([DammV2OperatorPermission.CreateConfigKey]) });
    deployEureka(svm, euAdmin);
    const baseFee: BaseFee = { cliffFeeNumerator: new BN(20_000_000), firstFactor: 0, secondFactor: new BN(0), thirdFactor: new BN(0), baseFeeMode: 0 };
    const curves = [];
    for (let i = 1; i <= 16; i++) curves.push({ sqrtPrice: i == 16 ? MAX_SQRT_PRICE : MAX_SQRT_PRICE.muln(i * 5).divn(100), liquidity: U64_MAX.shln(30 + i) });
    const none = { vestingPercentage: 0, cliffDurationFromMigrationTime: 0, bpsPerPeriod: 0, numberOfPeriods: 0, frequency: 0 };
    const instructionParams: ConfigParameters = {
      poolFees: { baseFee, dynamicFee: null },
      activationType: 0, collectFeeMode: 0, migrationOption: 1, tokenType: 0, tokenDecimal: 6,
      migrationQuoteThreshold: new BN(LAMPORTS_PER_SOL * 5),
      partnerLiquidityPercentage: 0, creatorLiquidityPercentage: 0,
      partnerPermanentLockedLiquidityPercentage: 40, creatorPermanentLockedLiquidityPercentage: 60,
      sqrtStartPrice: MIN_SQRT_PRICE.shln(32),
      lockedVesting: { amountPerPeriod: new BN(0), cliffDurationFromMigrationTime: new BN(0), frequency: new BN(0), numberOfPeriod: new BN(0), cliffUnlockAmount: new BN(0) },
      migrationFeeOption: 0, tokenSupply: null, creatorTradingFeePercentage: 60, tokenUpdateAuthority: 1,
      migrationFee: { feePercentage: 0, creatorFeePercentage: 0 },
      migratedPoolFee: { collectFeeMode: 0, dynamicFee: 0, poolFeeBps: 0 },
      creatorLiquidityVestingInfo: none, partnerLiquidityVestingInfo: none,
      poolCreationFee: new BN(0), curve: curves, enableFirstSwapWithMinFee: false, compoundingFeeBps: 0,
      migratedPoolBaseFeeMode: 0, migratedPoolMarketCapFeeSchedulerParams: null,
    };
    const params: CreateConfigParams<ConfigParameters> = { payer: partner, leftoverReceiver: partner.publicKey, feeClaimer: partner.publicKey, quoteMint: NATIVE_MINT, instructionParams };
    dbcConfig = await createConfig(svm, program, params);
  });

  it("config: only the upgrade authority creates it; six distinct keys, no seat twice", () => {
    const ck = checkers.map((k) => k.publicKey), mk = maths.map((k) => k.publicKey);
    fails(6, [stranger], initIx(stranger.publicKey, euAdmin.publicKey, dbcConfig, ck, mk, WINDOW));
    fails(E.BadInput, [euAdmin], initIx(euAdmin.publicKey, euAdmin.publicKey, dbcConfig, ck, [mk[0], mk[1], ck[0]], WINDOW));
    send([euAdmin], initIx(euAdmin.publicKey, euAdmin.publicKey, dbcConfig, ck, mk, WINDOW));
  });

  it("list: nothing can be registered before there is a list; only the admin sets it", () => {
    fails(E.ListNotSet, [stranger], problemIx(stranger.publicKey, P[0], tree.proof(0)));
    fails(E.NotAdmin, [stranger], listIx(stranger.publicKey, tree.root));
    send([euAdmin], listIx(euAdmin.publicKey, tree.root));
    fails(E.ListUnchanged, [euAdmin], listIx(euAdmin.publicKey, tree.root));
  });

  it("problems: anyone registers a listed problem with its Merkle proof; nothing else gets in", () => {
    const fake: Leaf = { ...P[0], id: H(Buffer.from("not in the list")) };
    fails(E.NotInList, [stranger], problemIx(stranger.publicKey, fake, tree.proof(0)));
    fails(E.NotInList, [stranger], problemIx(stranger.publicKey, { ...P[0], level: 1 }, tree.proof(0)));
    [0, 1, 2].forEach((i) => send([stranger], problemIx(stranger.publicKey, P[i], tree.proof(i))));
    fails(E.AlreadyRegistered, [stranger], problemIx(stranger.publicKey, P[0], tree.proof(0)));
    expect(problemState(svm, ID).status).to.equal(0);
  });

  it("the list grows and shrinks: new problems get in, dropped ones no longer register, registered ones stay as they are", () => {
    // arxiv-4 was solved elsewhere and leaves the list before anyone registered it; kourovka-5 is new
    const next = [P[0], P[1], P[2], leaf("kourovka-5")];
    const t2 = merkle(next);
    send([euAdmin], listIx(euAdmin.publicKey, t2.root));
    fails(E.NotInList, [stranger], problemIx(stranger.publicKey, P[3], tree.proof(3)));
    send([stranger], problemIx(stranger.publicKey, next[3], t2.proof(3)));
    // a registered problem keeps its statements: a list that changes them cannot touch it
    const edited = [{ ...P[0], t: H(Buffer.from("an easier statement")) }, P[1], P[2], next[3]];
    send([euAdmin], listIx(euAdmin.publicKey, merkle(edited).root));
    fails(E.AlreadyRegistered, [stranger], problemIx(stranger.publicKey, edited[0], merkle(edited).proof(0)));
    expect(Buffer.from(svm.getAccount(problemPda(ID))!.data).subarray(40, 72).equals(P[0].t)).to.equal(true);
    send([euAdmin], listIx(euAdmin.publicKey, t2.root));
  });

  it("commits: Bob commits first, then Alice; a commit needs a registered problem and is recorded once", () => {
    const meta = ["Erdos 1", "ERD1", "https://eureka.example/erdos-1.json"] as const;
    // the data names one problem, the account is another
    const wrong = commitIx(bob.publicKey, hB(), P[1].id, ...meta);
    wrong.keys[3] = acc(problemPda(ID));
    fails(E.WrongProblem, [bob], wrong);
    // someone copies Alice's hash from the mempool and commits it first: it does not block her, and is worthless to him
    send([stranger], commitIx(stranger.publicKey, hA(), ID, ...meta));
    authorOf.delete(hA().toString("hex"));
    send([bob], commitIx(bob.publicKey, hB(), ID, "Bob's theorem", "BOB", "https://eureka.example/bob.json"));
    warp(60n);
    send([alice], commitIx(alice.publicKey, hA(), ID, "Alice's theorem", "ALICE", "https://eureka.example/alice.json"));
    fails(E.AlreadyRegistered, [alice], commitIx(alice.publicKey, hA(), ID, "Alice again", "ALICE", "https://eureka.example/alice.json"));
    warp(60n);
    send([carol], commitIx(carol.publicKey, hC(), ID, "Carol's theorem", "CAROL", "https://eureka.example/carol.json"));
  });

  it("verdict: only checkers vote, once each; one vote for each side is not a verdict", () => {
    fails(E.NotChecker, [stranger], approveIx(stranger.publicKey, hA(), ID, 1));
    fails(E.NotChecker, [maths[0]], approveIx(maths[0].publicKey, hA(), ID, 1));
    send([checkers[0]], approveIx(checkers[0].publicKey, hA(), ID, 1));
    fails(E.AlreadyVoted, [checkers[0]], approveIx(checkers[0].publicKey, hA(), ID, 1));
    send([checkers[1]], approveIx(checkers[1].publicKey, hA(), ID, 0)); // the other side: counted apart, one each
    fails(E.AlreadyVoted, [checkers[1]], approveIx(checkers[1].publicKey, hA(), ID, 1)); // and nobody changes his vote
    expect(problemState(svm, ID).status).to.equal(0);
  });

  it("the second matching vote applies it: Alice holds the problem, 60 minutes start", () => {
    send([checkers[2]], approveIx(checkers[2].publicKey, hA(), ID, 1));
    const s = problemState(svm, ID);
    expect(s.status).to.equal(1);
    expect(s.side).to.equal(1);
    expect(s.author.equals(alice.publicKey)).to.be.true;
    expect(s.readyAt).to.equal(now() + WINDOW);
    fails(E.TooEarly, [launcher], launchIx(ID, alice.publicKey, launcher.publicKey, dbcConfig));
  });

  it("an earlier commit wins: Bob's verdict replaces Alice; Carol's later one is refused", () => {
    send([checkers[0]], approveIx(checkers[0].publicKey, hB(), ID, 1));
    send([checkers[1]], approveIx(checkers[1].publicKey, hB(), ID, 1));
    const s = problemState(svm, ID);
    expect(s.author.equals(bob.publicKey)).to.be.true;
    expect(s.commit.equals(hB())).to.be.true;
    send([checkers[0]], approveIx(checkers[0].publicKey, hC(), ID, 1));
    fails(E.LaterCommit, [checkers[1]], approveIx(checkers[1].publicKey, hC(), ID, 1));
    expect(problemState(svm, ID).author.equals(bob.publicKey)).to.be.true;
  });

  it("objection: a checker's machine or a mathematician pauses, nobody else; only mathematicians rule; a paused claim cannot launch; 2 of 3 rejections resume the clock with the time left", () => {
    warp(600n); // 10 minutes into the window
    const before = problemState(svm, ID).readyAt;
    fails(E.NotMathematician, [stranger], pauseIx(stranger.publicKey, ID));
    fails(E.NotPaused, [maths[0]], ruleIx(maths[0].publicKey, ID, problemState(svm, ID).round, 0));
    send([checkers[0]], pauseIx(checkers[0].publicKey, ID)); // its agent does this by itself for every objection
    fails(E.Paused, [maths[1]], pauseIx(maths[1].publicKey, ID));
    fails(E.NotMathematician, [checkers[0]], ruleIx(checkers[0].publicKey, ID, problemState(svm, ID).round, 0)); // but it cannot end the pause
    warp(WINDOW); // the paused clock does not run out
    fails(E.Paused, [launcher], launchIx(ID, bob.publicKey, launcher.publicKey, dbcConfig));
    const round = problemState(svm, ID).round;
    send([maths[1]], ruleIx(maths[1].publicKey, ID, round, 0));
    fails(E.AlreadyVoted, [maths[1]], ruleIx(maths[1].publicKey, ID, round, 1));
    send([maths[2]], ruleIx(maths[2].publicKey, ID, round, 0));
    const s = problemState(svm, ID);
    expect(s.pausedAt).to.equal(0n);
    expect(s.round).to.equal(round + 1);
    expect(s.readyAt).to.equal(before + WINDOW); // shifted by exactly the paused time
    fails(E.TooEarly, [launcher], launchIx(ID, bob.publicKey, launcher.publicKey, dbcConfig));
  });

  it("an upheld objection withdraws the claim: the problem is open again, the old verdict cannot come back", () => {
    send([maths[2]], pauseIx(maths[2].publicKey, ID));
    const round = problemState(svm, ID).round;
    send([maths[0]], ruleIx(maths[0].publicKey, ID, round, 1));
    send([maths[1]], ruleIx(maths[1].publicKey, ID, round, 1));
    const s = problemState(svm, ID);
    expect(s.status).to.equal(0);
    expect(s.author.equals(PublicKey.default)).to.be.true;
    fails(E.NotClaimed, [launcher], launchIx(ID, bob.publicKey, launcher.publicKey, dbcConfig));
    fails(E.Withdrawn, [checkers[1]], approveIx(checkers[1].publicKey, hB(), ID, 1)); // sent again
    fails(E.Withdrawn, [checkers[2]], approveIx(checkers[2].publicKey, hB(), ID, 1)); // and a third vote is too late
  });

  it("Carol's commit gets its second vote now and holds the problem; after 60 untouched minutes and the 3 for a last objection anyone launches", () => {
    send([checkers[2]], approveIx(checkers[2].publicKey, hC(), ID, 1));
    expect(problemState(svm, ID).author.equals(carol.publicKey)).to.be.true;
    warp(WINDOW - 5n);
    fails(E.TooEarly, [launcher], launchIx(ID, carol.publicKey, launcher.publicKey, dbcConfig));
    warp(10n); // the objections are over, the last one may still be on its way to the chain
    fails(E.TooEarly, [launcher], launchIx(ID, carol.publicKey, launcher.publicKey, dbcConfig));
    warp(GRACE);
    fails(E.WindowOver, [maths[0]], pauseIx(maths[0].publicKey, ID));
    fails(E.WrongAuthor, [launcher], launchIx(ID, alice.publicKey, launcher.publicKey, dbcConfig));
    send([launcher], launchIx(ID, carol.publicKey, launcher.publicKey, dbcConfig));
    pool = derivePoolAddress(dbcConfig, mintPda(ID), NATIVE_MINT);
    const state = getVirtualPool(svm, program, pool);
    expect(state.baseMint.equals(mintPda(ID))).to.be.true;
    expect(state.creator.equals(carol.publicKey)).to.be.true;
    expect(state.config.equals(dbcConfig)).to.be.true;
    expect(problemState(svm, ID).status).to.equal(2);
  });

  it("an objection that the statement is wrong closes the problem for good: two \"close\" votes", () => {
    const id = P[1].id, h = commitHash("theorem oeis_2 : False := ...", alice.publicKey, "salt-2");
    send([alice], commitIx(alice.publicKey, h, id, "Weeks 002", "WK002", "https://eureka.example/wk002.json"));
    send([checkers[0]], approveIx(checkers[0].publicKey, h, id, 0));
    send([checkers[1]], approveIx(checkers[1].publicKey, h, id, 0));
    send([maths[1]], pauseIx(maths[1].publicKey, id));
    const round = problemState(svm, id).round;
    send([maths[0]], ruleIx(maths[0].publicKey, id, round, 2));
    send([maths[1]], ruleIx(maths[1].publicKey, id, round, 1)); // upheld by two, but only one says close: reopened
    expect(problemState(svm, id).status).to.equal(0);
    // a new claim, a new objection; this time two say close
    const h2 = commitHash("theorem oeis_2 : False := ... v2", bob.publicKey, "salt-3");
    send([bob], commitIx(bob.publicKey, h2, id, "Weeks 002", "WK002", "https://eureka.example/wk002.json"));
    send([checkers[1]], approveIx(checkers[1].publicKey, h2, id, 0));
    send([checkers[2]], approveIx(checkers[2].publicKey, h2, id, 0));
    warp(WINDOW + GRACE - 1n); // the very last second: the pause still gets in before a launch can
    fails(E.TooEarly, [launcher], launchIx(id, bob.publicKey, launcher.publicKey, dbcConfig));
    send([checkers[2]], pauseIx(checkers[2].publicKey, id));
    warp(WINDOW);
    fails(E.Paused, [launcher], launchIx(id, bob.publicKey, launcher.publicKey, dbcConfig));
    const r2 = problemState(svm, id).round;
    send([maths[0]], ruleIx(maths[0].publicKey, id, r2, 2));
    send([maths[2]], ruleIx(maths[2].publicKey, id, r2, 2));
    expect(problemState(svm, id).status).to.equal(3);
    fails(E.Closed, [carol], commitIx(carol.publicKey, H(Buffer.from("after close")), id, "X", "X", "https://eureka.example/x.json"));
    fails(E.NotClaimed, [launcher], launchIx(id, bob.publicKey, launcher.publicKey, dbcConfig));
  });

  it("the backend builds the same launch instruction as these tests (backend/chain.mjs)", async () => {
    const { instructions } = await (new Function("p", "return import(p)"))(path.resolve(process.env.EUREKA ?? "../eureka", "backend/chain.mjs"));
    const mine = instructions(EU.toBase58()).launch({ id32: ID.toString("hex"), author: carol.publicKey, payer: launcher.publicKey, dbcConfig });
    const ref = launchIx(ID, carol.publicKey, launcher.publicKey, dbcConfig);
    expect(Buffer.from(mine.data).equals(Buffer.from(ref.data))).to.be.true;
    expect(mine.keys.map((k: any) => [k.pubkey.toBase58(), k.isSigner, k.isWritable])).to.deep.equal(ref.keys.map((k) => [k.pubkey.toBase58(), k.isSigner, k.isWritable]));
  });

  it("the backend builds the same ruling and hold as these tests (backend/chain.mjs)", async () => {
    const { instructions } = await (new Function("p", "return import(p)"))(path.resolve(process.env.EUREKA ?? "../eureka", "backend/chain.mjs"));
    const I = instructions(EU.toBase58()), s = problemState(svm, ID), keys = (x: any) => x.keys.map((k: any) => [k.pubkey.toBase58(), k.isSigner, k.isWritable]);
    const rule = I.rule({ mathematician: maths[0].publicKey, id32: ID.toString("hex"), round: 7, vote: "close", author: s.author, commit: Buffer.from(s.commit).toString("hex") }), ref = ruleIx(maths[0].publicKey, ID, 7, 2);
    expect(keys(rule)).to.deep.equal(keys(ref)); expect(Buffer.from(rule.data).equals(Buffer.from(ref.data))).to.be.true;
    const hold = I.hold({ checker: checkers[0].publicKey, id32: ID.toString("hex"), author: alice.publicKey, hash: hA().toString("hex") }), ref2 = holdIx(checkers[0].publicKey, ID, commitPda(alice.publicKey, hA()));
    expect(keys(hold)).to.deep.equal(keys(ref2)); expect(Buffer.from(hold.data).equals(Buffer.from(ref2.data))).to.be.true;
  });

  it("after launch: no second coin, no new commits, no new claims on that problem", () => {
    fails(E.AlreadyLaunched, [launcher], launchIx(ID, carol.publicKey, launcher.publicKey, dbcConfig));
    fails(E.AlreadyLaunched, [alice], commitIx(alice.publicKey, H(Buffer.from("late")), ID, "Late", "LATE", "https://eureka.example/late.json"));
  });

  it("the author earns the creator share of every trade", async () => {
    await swap(svm, program, { config: dbcConfig, payer: buyer, pool, inputTokenMint: NATIVE_MINT, outputTokenMint: mintPda(ID), amountIn: new BN(LAMPORTS_PER_SOL), minimumAmountOut: new BN(0), swapMode: SwapMode.ExactIn, referralTokenAccount: null });
    await claimCreatorTradingFee(svm, program, { creator: carol, pool, maxBaseAmount: new BN(U64_MAX), maxQuoteAmount: new BN(U64_MAX) });
    const got = BigInt(getTokenAccount(svm, getAssociatedTokenAddressSync(NATIVE_MINT, carol.publicKey))?.amount ?? 0);
    console.log(`      the author got ${got} lamports (wSOL) from a 1 SOL buy`);
    expect(got > 0n).to.be.true;
  });

  it("the backend reads the pool and builds the author's fee claim; it pays out in SOL (backend/chain.mjs)", async () => {
    const chain = await (new Function("p", "return import(p)"))(path.resolve(process.env.EUREKA ?? "../eureka", "backend/chain.mjs"));
    await swap(svm, program, { config: dbcConfig, payer: buyer, pool, inputTokenMint: NATIVE_MINT, outputTokenMint: mintPda(ID), amountIn: new BN(2n * BigInt(LAMPORTS_PER_SOL)), minimumAmountOut: new BN(0), swapMode: SwapMode.ExactIn, referralTokenAccount: null });
    expect(chain.dbcPoolAddress(dbcConfig, mintPda(ID)).toBase58()).to.equal(pool.toBase58());
    const ps = chain.decodePool(svm.getAccount(pool)!.data);
    const ref = getVirtualPool(svm, program, pool);
    expect(ps.creator.toBase58()).to.equal(carol.publicKey.toBase58());
    expect(ps.baseMint.toBase58()).to.equal(mintPda(ID).toBase58());
    expect(ps.quoteReserve.toString()).to.equal(ref.quoteReserve.toString());
    expect(ps.creatorQuoteFee.toString()).to.equal(ref.creatorQuoteFee.toString());
    expect(ps.creatorQuoteFee > 0n).to.be.true;
    const wsol = getAssociatedTokenAddressSync(NATIVE_MINT, carol.publicKey);
    const before = BigInt(svm.getBalance(carol.publicKey)!), wsolLamports = BigInt(svm.getAccount(wsol)?.lamports ?? 0);
    send([carol], ...chain.claimCreatorFeeInstructions({ creator: carol.publicKey, pool, poolState: ps }));
    const after = BigInt(svm.getBalance(carol.publicKey)!);
    expect(chain.decodePool(svm.getAccount(pool)!.data).creatorQuoteFee).to.equal(0n);
    expect(svm.getAccount(wsol)?.lamports ?? 0).to.equal(0);
    console.log(`      claimed ${ps.creatorQuoteFee} lamports as SOL (+ ${wsolLamports} from the earlier wSOL account)`);
    expect(after - before + 10_000n >= ps.creatorQuoteFee + wsolLamports).to.be.true;
  });

  // ---- found in the review of 22 December: each of these went wrong before
  const m3 = ["n", "S", "https://eureka.example/x.json"] as const;
  const h3 = (who: Keypair, s: string) => commitHash("proof " + s, who.publicKey, s);
  const vote = (k: number, hash: Buffer, id: Buffer, side = 1) => send([checkers[k]], approveIx(checkers[k].publicKey, hash, id, side));
  const Q = ["r-1", "r-2", "r-3", "r-4"].map(leaf), qTree = merkle(Q);
  it("(more problems join the list for the next tests)", () => {
    send([euAdmin], listIx(euAdmin.publicKey, qTree.root));
    Q.forEach((q, i) => send([stranger], problemIx(stranger.publicKey, q, qTree.proof(i))));
  });

  it("one checker who signs the wrong side, even first, does not stop a right proof", () => {
    const id = Q[0].id, a = h3(alice, "q1"); send([alice], commitIx(alice.publicKey, a, id, ...m3));
    vote(2, a, id, 0); vote(0, a, id); expect(problemState(svm, id).status).to.equal(0);
    vote(1, a, id);
    const s = problemState(svm, id); expect(s.status).to.equal(1); expect(s.side).to.equal(1); expect(s.author.equals(alice.publicKey)).to.be.true;
  });

  it("next in line: a claim that was replaced gets the problem back when the earlier one is withdrawn; the withdrawn one never does", () => {
    const id = Q[1].id, thief = h3(bob, "q2b"), a = h3(alice, "q2a"), c = h3(carol, "q2c");
    send([bob], commitIx(bob.publicKey, thief, id, ...m3)); warp(60n); send([alice], commitIx(alice.publicKey, a, id, ...m3)); warp(60n); send([carol], commitIx(carol.publicKey, c, id, ...m3));
    vote(0, c, id); vote(1, c, id); vote(0, a, id); vote(1, a, id);
    fails(E.LaterCommit, [checkers[0]], approveIx(checkers[0].publicKey, c, id, 1)); // Carol cannot take it back while Alice holds it
    vote(0, thief, id); vote(1, thief, id);
    expect(problemState(svm, id).author.equals(bob.publicKey)).to.be.true;
    send([maths[0]], pauseIx(maths[0].publicKey, id)); const r = problemState(svm, id).round;
    // the ruling must name the verdict of the claim that holds the problem, not another one
    const bad = ruleIx(maths[0].publicKey, id, r, 1); bad.keys[4] = acc(verdictPda(commitPda(alice.publicKey, a)), true); fails(E.BadAccount, [maths[0]], bad);
    send([maths[0]], ruleIx(maths[0].publicKey, id, r, 1)); send([maths[1]], ruleIx(maths[1].publicKey, id, r, 1));
    expect(problemState(svm, id).status).to.equal(0);
    // no new vote is needed: a checker sends his old one again
    vote(0, c, id); expect(problemState(svm, id).author.equals(carol.publicKey)).to.be.true;
    vote(0, a, id); const s = problemState(svm, id);
    expect(s.author.equals(alice.publicKey)).to.be.true; expect(s.readyAt).to.equal(now() + WINDOW); // earlier than Carol, and a full new hour
    fails(E.AlreadyVoted, [checkers[1]], approveIx(checkers[1].publicKey, a, id, 1)); // sending it again does not restart the clock
    fails(E.Withdrawn, [checkers[0]], approveIx(checkers[0].publicKey, thief, id, 1));
  });

  it("an earlier commit still being checked holds the later claim's launch back, but not for ever", () => {
    const id = Q[2].id, a = h3(alice, "q3a"), b = h3(bob, "q3b"), c = h3(carol, "q3c"), t0 = now();
    const A = commitPda(alice.publicKey, a), B = commitPda(bob.publicKey, b), C = commitPda(carol.publicKey, c);
    send([alice], commitIx(alice.publicKey, a, id, ...m3)); warp(60n); send([bob], commitIx(bob.publicKey, b, id, ...m3)); warp(60n); send([carol], commitIx(carol.publicKey, c, id, ...m3));
    fails(E.NotClaimed, [checkers[0]], holdIx(checkers[0].publicKey, id, A));
    vote(0, b, id); vote(1, b, id);
    fails(E.NothingToHoldFor, [checkers[0]], holdIx(checkers[0].publicKey, id, A)); // plenty of time left
    warp(WINDOW - 60n);
    fails(E.NotChecker, [stranger], holdIx(stranger.publicKey, id, A));
    fails(E.NotChecker, [maths[0]], holdIx(maths[0].publicKey, id, A));
    fails(E.NothingToHoldFor, [checkers[0]], holdIx(checkers[0].publicKey, id, C)); // Carol came later
    fails(E.NothingToHoldFor, [checkers[0]], holdIx(checkers[0].publicKey, id, B)); // the claim itself
    fails(E.WrongProblem, [checkers[0]], holdIx(checkers[0].publicKey, id, commitPda(alice.publicKey, h3(alice, "q1"))));
    send([checkers[0]], holdIx(checkers[0].publicKey, id, A));
    expect(problemState(svm, id).readyAt).to.equal(now() + WINDOW / 4n);
    warp(WINDOW / 8n); fails(E.TooEarly, [launcher], launchIx(id, bob.publicKey, launcher.publicKey, dbcConfig));
    let holds = 1; // the checker goes on as long as he can
    for (;;) { warp(WINDOW / 8n); try { send([checkers[0]], holdIx(checkers[0].publicKey, id, A)); holds++; } catch (e) { expect(String(e)).to.include(err(E.NothingToHoldFor)); svm.expireBlockhash(); break; } if (holds > 100) throw new Error("no end"); }
    expect(problemState(svm, id).readyAt).to.equal(t0 + 6n * WINDOW);
    // the earlier proof passes at last: it takes the problem
    vote(0, a, id); vote(2, a, id); expect(problemState(svm, id).author.equals(alice.publicKey)).to.be.true;
  });

  it("no hold for a withdrawn commit, on a paused clock, or once the launch is open", () => {
    const id = Q[3].id, a = h3(alice, "q4a"), b = h3(bob, "q4b"), A = commitPda(alice.publicKey, a);
    send([alice], commitIx(alice.publicKey, a, id, ...m3)); warp(60n); send([bob], commitIx(bob.publicKey, b, id, ...m3));
    vote(0, a, id); vote(1, a, id); send([maths[0]], pauseIx(maths[0].publicKey, id)); let r = problemState(svm, id).round;
    send([maths[0]], ruleIx(maths[0].publicKey, id, r, 1)); send([maths[1]], ruleIx(maths[1].publicKey, id, r, 1));
    vote(0, b, id); vote(1, b, id); warp(WINDOW - 60n);
    fails(E.Withdrawn, [checkers[0]], holdIx(checkers[0].publicKey, id, A));
    send([checkers[0]], pauseIx(checkers[0].publicKey, id)); fails(E.Withdrawn, [checkers[0]], holdIx(checkers[0].publicKey, id, A));
    r = problemState(svm, id).round; send([maths[0]], ruleIx(maths[0].publicKey, id, r, 0)); send([maths[1]], ruleIx(maths[1].publicKey, id, r, 0));
    warp(60n + GRACE); send([launcher], launchIx(id, bob.publicKey, launcher.publicKey, dbcConfig));
    vote(2, b, id); // the third checker comes after the launch: written down, nothing breaks
    expect(problemState(svm, id).status).to.equal(2);
  });
});
