// Eureka stage 2: the open list built by catalog/tools/list.mjs is exactly what the program accepts.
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



const LIST = path.resolve(process.env.EUREKA ?? "../eureka", "catalog/list/list.json");
const H = (...parts: Buffer[]) => createHash("sha256").update(Buffer.concat(parts)).digest();
const PDA = (...seeds: Buffer[]) => PublicKey.findProgramAddressSync(seeds, EU)[0];
const problemPda = (id: Buffer) => PDA(Buffer.from("problem"), id);
const acc = (pubkey: PublicKey, isWritable = false, isSigner = false) => ({ pubkey, isSigner, isWritable });
const ix = (tag: string, keys: any[], ...data: Buffer[]) => new TransactionInstruction({ programId: EU, keys, data: Buffer.concat([Buffer.from(tag), ...data]) });
const i64 = (v: bigint) => { const b = Buffer.alloc(8); b.writeBigInt64LE(v); return b; };
const tx = (...ixs: TransactionInstruction[]) => new Transaction().add(ComputeBudgetProgram.setComputeUnitLimit({ units: 1_000_000 }), ...ixs);

describe("eureka stage 2: the catalog's open list on chain", () => {
  const list = JSON.parse(fs.readFileSync(LIST, "utf8"));
  let svm: LiteSVM, euAdmin: Keypair, payer: Keypair;
  const send = (signers: Keypair[], ...ixs: TransactionInstruction[]) => sendTransactionMaybeThrow(svm, tx(...ixs), signers);
  const probIx = (q: any, level = 0, t = q.statement_true) => ix("eu:probl",
    [acc(EU_CONFIG), acc(payer.publicKey, true, true), acc(problemPda(Buffer.from(q.id32, "hex")), true), acc(SystemProgram.programId)],
    Buffer.from(q.id32, "hex"), Buffer.from(t, "hex"), Buffer.from(q.statement_false, "hex"), Buffer.from([level]), ...q.proof.map((h: string) => Buffer.from(h, "hex")));

  before(() => {
    svm = startSvm();
    [euAdmin, payer] = [generateAndFund(svm), generateAndFund(svm)];
    deployEureka(svm, euAdmin);
    const keys = Array.from({ length: 6 }, () => Keypair.generate().publicKey);
    send([euAdmin], ix("eu:init_", [acc(EU_CONFIG, true), acc(euAdmin.publicKey, true, true), acc(PROGRAM_DATA), acc(SystemProgram.programId)],
      euAdmin.publicKey.toBuffer(), Keypair.generate().publicKey.toBuffer(), ...keys.map((k) => k.toBuffer()), i64(3600n)));
    send([euAdmin], ix("eu:list_", [acc(EU_CONFIG, true), acc(euAdmin.publicKey, false, true)], Buffer.from(list.root, "hex")));
  });

  it(`every problem of the built list registers with its proof (${list.problems?.length} problems)`, () => {
    for (const q of list.problems) {
      send([payer], probIx(q));
      const d = Buffer.from(svm.getAccount(problemPda(Buffer.from(q.id32, "hex")))!.data);
      expect(d.subarray(8, 40).toString("hex")).to.equal(q.id32);
      expect(d.subarray(40, 72).toString("hex")).to.equal(q.statement_true);
      expect(d[104]).to.equal(0);
    }
  });

  it("a changed statement or kind is refused: only what the list holds gets in", () => {
    const q = list.problems[0];
    const other = { ...q, id32: H(Buffer.from("edited")).toString("hex") };
    for (const bad of [probIx(other), probIx(q, 1), probIx(q, 0, H(Buffer.from("another statement")).toString("hex"))]) {
      try { send([payer], bad); throw new Error("accepted"); } catch (e) { expect(String(e)).to.include("custom program error: 0x16"); svm.expireBlockhash(); }
    }
  });
});
