# Backend

The chain is the source of truth. The server holds no keys: it takes reveals, checks them against the on-chain commit and the 30-minute rule, publishes them, queues them for the checkers and collects objections and the mathematicians' reasons.

| File | What |
|---|---|
| `server.mjs` | the HTTP API |
| `chain.mjs` | addresses, instructions and account layouts, the same as in `program/src/lib.rs` |
| `checker-agent.mjs` | runs on a checker's own machine: takes the queue, checks the hash and the proof, signs the vote with that checker's key; stops the clock when someone objects, and holds a launch back while an earlier commit is being checked. A step that fails is tried again. With a key that has no seat it only observes. [`../checker`](../checker) sets it up on a machine |
| `checker-tool.mjs` | behind the `eureka-checker` command: status, and the check by hand |
| `dev.mjs` | the site and the API together on your own machine |
| `ops.mjs` | the mathematicians' tool: see objections, pause, vote and say why |
| `admin.mjs` | set up the program and put a new list root on chain |
| `card/` | the picture shown when a problem's link is posted; fonts under their own licenses beside them |
| `checker/check-lean.py` | the proof check itself |
| `checker/selftest/` | proofs the checker must accept and proofs it must refuse, including one that attacks the machine |
| `test/e2e.mjs` | the program, the API and two checker agents on a local validator |

## API

| | |
|---|---|
| `GET /api/health` | program address, list size and root |
| `GET /api/list` | the open list |
| `GET /api/state` | settings, registered problems, timers and launched coins |
| `GET /api/problems/:id` | one problem: statements, commits, votes, rulings, objections and the reasons |
| `GET /api/commits/:wallet/:hash` | one commit as the chain holds it: when it landed, how long is left to reveal, what became of it |
| `POST /api/reveal` | a proof and its salt for a commit already on chain |
| `GET /api/reveals/:commit` | the revealed proof and the checkers' signed reports |
| `GET /problems/:id` | the site's page with that problem's title and picture, for link previews |
| `GET /og/:id.png` | that picture |
| `GET /api/queue` | what waits for a check |
| `GET /api/objections`, `POST /api/objections` | objections with their answers; a new one |
| `POST /api/decisions` | a mathematician's signed reason (see `ops.mjs`) |

## The checker

A proof is a program: Lean runs whatever code it holds. So the check runs in a `bubblewrap` sandbox with no network, an empty environment and nothing of the machine in sight except Lean, the packages and the library, all read-only. The Lake cache is deleted before every check, so one proof cannot leave anything for the next. If the sandbox cannot start, or a run with nothing of the author's in it fails as well, the fault is the machine's: no verdict is given and the agent tries again.

Inside it, `lake comparator` (Lean 4.35 or newer) builds and exports the proof, compares the theorem and the definitions it uses with the listed statement, allows only `propext`, `Quot.sound` and `Classical.choice`, and replays everything in the kernel.

## Run it

```bash
npm ci
npm run dev     # the site and the API at http://localhost:8080
npm test        # needs solana-test-validator in PATH and ../program/build/eureka_launch.so
```

The site reads two files that are made at deployment and are not in this repository: `list.json` (a copy of `catalog/list/index.json`) and `eureka-lean.zip`, the authors' starter project, packed by `deploy/make-kit.py` on the Lean machine. The published ones are at [eurekadotfun.xyz/list.json](https://eurekadotfun.xyz/list.json) and [eurekadotfun.xyz/eureka-lean.zip](https://eurekadotfun.xyz/eureka-lean.zip); `npm run dev` takes care of both.

`deploy/` has a Dockerfile, a compose file and example settings. Real keys never belong in this folder.
