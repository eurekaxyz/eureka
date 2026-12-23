# Run a checker

A coin can launch only after two of three checkers have run the proof on their own machines and signed what they saw. This folder turns a clean Linux machine into one.

```bash
curl -fsSLO https://eurekadotfun.xyz/checker.sh
less checker.sh          # read it first: it runs as root
sudo bash checker.sh
```

It ends with your checker's public address. Send us that. Until the address has a seat on chain, your machine observes: it checks every proof and signs nothing.

## What you need

| | |
|---|---|
| System | Ubuntu 22.04 or newer, or Debian 12 or newer, with systemd. A rented machine is fine, x86-64 or arm64 |
| Memory | 8 GB at least, 16 is better |
| Disk | 25 GB free |
| Time | about 10 minutes on four cores with a fast connection, up to an hour on a small machine: Mathlib is downloaded, the library of definitions is built on your machine |
| Money | once you have a seat, about 0.0012 SOL for each vote, so 0.1 SOL lasts for more than 80 proofs. Only the checker's own address pays |

It opens no ports: the checker only makes outgoing connections, to the launchpad's API and to a Solana node.

## What it does

`checker.sh` is [`install.sh`](install.sh). It takes the code from this repository, installs the Lean and Mathlib versions named in [`mathlib-version`](mathlib-version), makes your key, runs the [self-test](../backend/checker/selftest) and starts one service, the [checker agent](../backend/checker-agent.mjs). The service

1. takes each revealed proof and makes sure it gives the hash its author put on chain;
2. gets the problem's statement from our API and uses it only if its hash is the one on chain, so we cannot hand you another statement;
3. runs [the check](../backend/checker/check-lean.py) in a sandbox with no network, out of sight of your key;
4. votes on chain if the proof passes; if it does not, it casts no vote and sends the API a signed report of why;
5. stops a coin's clock when someone objects, and holds a launch back while an earlier proof is still being checked.

If your machine fails, no vote is given and it tries again.

## Using it

```
eureka-checker status               is it running, has it a seat, can it pay for its votes, what waits for a check
eureka-checker logs                 what it does, live
eureka-checker check <file> <id>    run the check on a proof file yourself, e.g. check Proof.lean erdos-242
eureka-checker check <commit>       run it again on a proof that was revealed, by its commit address
eureka-checker test                 the self-test
eureka-checker update               show what changed in the code, ask, then install it
eureka-checker remove               take everything off this machine
```

It never updates itself: a checker that ran whatever we push would not be independent. Look at the changes, then run `eureka-checker update`. When the library of definitions changes, a checker has to update before it can judge the new statements; until then it says so and signs nothing.

Settings are in `/opt/eureka-checker/checker.env`. A Solana node of your own is better than the public one: change `RPC_URL`, then `systemctl restart eureka-checker`.

## The key

It is made on your machine, in `/opt/eureka-checker/keys/checker.json`, and never leaves it. Nobody at Eureka needs it or will ask for it. Make a copy and keep it offline.

It can vote on proofs, stop a clock and hold a launch back. It cannot end a pause, launch a coin or move anybody's money but its own. Keep only small change on it.

## Why three

One checker alone can neither pass a proof nor stop it. The three seats belong to three people on three machines, at most one of them from our team. You do not have to trust us, and nobody has to trust you: every proof is public, and anyone can run the same check with this kit, seat or no seat.

A vote says one thing: Lean accepts this file as a proof of exactly this statement. Whether the result is new is for the public hour of objections and the mathematicians.
