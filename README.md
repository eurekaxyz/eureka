<p align="center"><a href="https://eurekadotfun.xyz"><img src="assets/banner.png" alt="Eureka. Every coin is a theorem."></a></p>

<p align="center"><b>No proof, no coin.</b><br>
A Solana launchpad where a coin can only be launched by proving something nobody has proved before.</p>

<p align="center"><a href="https://eurekadotfun.xyz">Site</a> &nbsp;·&nbsp; <a href="https://eurekadotfun.xyz/docs">Docs</a> &nbsp;·&nbsp; <a href="https://x.com/eurekadotfun">X</a> &nbsp;·&nbsp; <a href="catalog">The open list</a> &nbsp;·&nbsp; <a href="docs/protocol.md">Protocol</a></p>

> [!IMPORTANT]
> **Pre-launch.** The list of open problems is public now. The launch program is not on mainnet and has not been audited yet; its address will be published at launch. Until then no theorem coin exists, so any coin that claims to be one is a fake.

## How it works

<p align="center"><img src="assets/how-it-works.png" alt="Prove either side of an open problem in Lean. Commit a hash from your wallet to Solana. Lean replays the proof and 2 of 3 checkers sign. 60 minutes of public objections. Launch one coin at one known address."></p>

1. **Prove.** Pick a problem and prove one of its two Lean statements: that it is true, or that it is false.
2. **Commit.** Your wallet sends `sha256(proof ‖ wallet ‖ salt)` to Solana. That fixes your place in line without showing the proof. You then have 30 minutes to reveal it.
3. **Check.** The proof runs in a sandbox with no network. Lean's `comparator` matches it against the listed statement, lists its axioms and replays it in the kernel. A verdict needs two of three checkers.
4. **Review.** For 60 minutes the proof is public and anyone can object: already proved, wrong statement, not the author's. An objection stops the clock on chain by itself, until three mathematicians from outside the team decide by majority and publish why.
5. **Launch.** It opens 3 minutes after the hour, so the last objection still counts. Anyone can press the button. The program creates the coin and its SOL pool on Meteora, and the author holds the creator's fees.

One problem gets one coin, once. The mint address is derived from the program and the problem's id, so it is known before launch and nobody else can create it.

## The open list

**1,513 problems** from [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures), Google DeepMind's collection of conjectures stated in Lean. Every statement here compiles on our checker.

| Source | Problems |
|---|---:|
| Erdős problems | 521 |
| OEIS conjectures | 372 |
| Open problems on Wikipedia | 231 |
| arXiv papers | 104 |
| Books | 77 |
| Kourovka notebook | 64 |
| Ben Green's 100 open problems | 63 |
| Other papers | 38 |
| Open quantum problems | 10 |
| Everything else | 33 |

| A few of them | Statements |
|---|---|
| Collatz conjecture | [true](catalog/list/statements/wiki-collatzconjecture-collatz-conjecture.true.lean) / [false](catalog/list/statements/wiki-collatzconjecture-collatz-conjecture.false.lean) |
| Goldbach's conjecture | [true](catalog/list/statements/wiki-goldbachconjecture-goldbach.true.lean) / [false](catalog/list/statements/wiki-goldbachconjecture-goldbach.false.lean) |
| Twin primes | [true](catalog/list/statements/wiki-twinprimes.true.lean) / [false](catalog/list/statements/wiki-twinprimes.false.lean) |
| P versus NP | [true](catalog/list/statements/millennium-pvsnp.true.lean) / [false](catalog/list/statements/millennium-pvsnp.false.lean) |
| Erdős–Straus conjecture | [true](catalog/list/statements/erdos-242.true.lean) / [false](catalog/list/statements/erdos-242.false.lean) |

The list is compared with Formal Conjectures every day: solved problems leave, new ones join, and the Merkle root goes on chain with every change. A problem's statements are fixed forever by the first commit on it. This copy was built on 23 December 2026.

Know that a problem is already solved, or see a statement that does not match it? [Tell us](https://github.com/eurekaxyz/eureka/issues/new/choose).

## Who gets the fees

Every trade on the curve pays 2%.

| | Share of the trade |
|---|---:|
| Author of the proof | 0.96% |
| Eureka | 0.64% |
| Meteora | 0.40% |

When the curve fills, the pool moves to Meteora DAMM v2 and its liquidity is locked forever. The author keeps earning there.

## Write a proof

You need [Lean](https://lean-lang.org/install/) and a few GB for Mathlib.

```bash
curl -LO https://eurekadotfun.xyz/eureka-lean.zip && unzip eureka-lean.zip && cd eureka-lean
lake exe cache get && lake build eureka_lib/EurekaLib
cp /path/to/statement.true.lean Proof.lean   # any file from catalog/list/statements
lake build                                   # replace the final `sorry`, then build again
```

Then run what the checkers run, and commit, with one file ([more](agent)):

```bash
curl -O https://eurekadotfun.xyz/eureka.mjs
node eureka.mjs check Proof.lean --problem <id> --lean .
```

The starter project has the same Lean, Mathlib and definitions as the checkers. You may add lemmas. Not allowed: `sorry`, new axioms, `native_decide`, or any change to the statement.

## Check our work

**The list.** Recompute every hash and the root. Node only, nothing to install:

```bash
node catalog/tools/list.mjs verify
```

**The site.** Run it with its API on your own machine at http://localhost:8080 (Node 22):

```bash
cd backend && npm ci && npm run dev
```

**The program.** Build it and run the backend against it on a local validator (needs Rust, the Solana CLI and Node 22):

```bash
cd program && cargo-build-sbf --tools-version v1.57 --arch v3 --sbf-out-dir build
cd ../backend && npm ci && npm test
```

**The proofs.** Turn a clean Linux machine into a checker, with a seat or without one ([more](checker)):

```bash
curl -fsSLO https://eurekadotfun.xyz/checker.sh
sudo bash checker.sh
```

## What is in here

| Path | What |
|---|---|
| [`program/`](program) | The launch program, in Rust, no framework |
| [`catalog/`](catalog) | The open list, both Lean statements of every problem, and the tools that build it |
| [`checker/`](checker) | One script that sets up a checker on your own machine |
| [`backend/checker/`](backend/checker) | The proof checker, its sandbox and its self-test |
| [`backend/`](backend) | The API, the checker agent and the mathematicians' tool |
| [`agent/`](agent) | A command-line tool and MCP server for AI agents and people, one file |
| [`site/`](site) | [eurekadotfun.xyz](https://eurekadotfun.xyz), plain HTML |
| [`tests/`](tests) | On-chain tests of the whole path, run against Meteora's own program |
| [`docs/protocol.md`](docs/protocol.md) | Hashes, instructions, roles and what stays on trust |

## License

Our code is [MIT](LICENSE). The problem statements and `catalog/lib` come from Formal Conjectures and stay under [Apache-2.0](catalog/lib/LICENSE); see [NOTICE](NOTICE). Eureka is not affiliated with Google DeepMind, the Lean project or Meteora.

Nothing here is investment advice.
