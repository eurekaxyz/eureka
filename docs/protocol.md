# Protocol

What the launch program ([`program/src/lib.rs`](../program/src/lib.rs)) enforces, and what it cannot.

## Hashes

| | |
|---|---|
| Problem id | `sha256(id as UTF-8)` |
| Statement | `sha256(bytes of the .lean file)`, one for each side |
| List leaf | `sha256(0x00 ‖ id ‖ true ‖ false ‖ 0x00)` |
| List node | `sha256(0x01 ‖ lower ‖ higher)`; an odd node pairs with itself |
| Commit | `sha256(proof file ‖ author's wallet address as text ‖ salt, 32 bytes)` |
| Coin address | PDA of the program, seeds `["mint", id]` |

The author's wallet is inside the commit, so a copied commit is useless to anyone else.

## Instructions

| Tag | Who | What |
|---|---|---|
| `eu:init_` | upgrade authority, once | admin, Meteora config, three checkers, three mathematicians, length of the objection window |
| `eu:list_` | admin | the Merkle root of the open list |
| `eu:probl` | anyone | registers a listed problem with its Merkle proof; its statements are fixed from here on |
| `eu:commt` | the author | records a commit |
| `eu:apprv` | a checker | votes on a commit: valid or not |
| `eu:pause` | a checker or a mathematician | stops the clock on an objection |
| `eu:rule_` | a mathematician | votes: reject the objection, withdraw the claim, or withdraw it and close the problem |
| `eu:launc` | anyone | creates the coin and its pool, and hands the creator role to the author |

## Rules the program enforces

- The six seats are six different keys.
- A problem gets in only if it is in the current list. A changed statement is refused.
- Two matching checker votes make a verdict. Each checker votes once.
- The earlier commit wins: its verdict replaces the verdict of a later one, never the other way round.
- A checker can only stop the clock. Ending a pause takes two mathematicians.
- Launch opens a twentieth of the window after the objections end (3 minutes for 60), so an objection sent in the last second can still stop it.
- While a claim is paused no time passes and it cannot launch. After a rejected objection the clock continues with the time that was left.
- Two votes withdraw a claim and the problem opens again. Two votes to close shut the problem for good.
- One launch per problem. After it, no second coin, no new commits, no new claims.

## What stays on trust

- **The 2-hour reveal.** The chain does not see the proof. The API refuses a late reveal, so it never reaches the checkers; the program itself cannot enforce this rule.
- **The checkers.** Two of three could sign a false verdict. Every proof is public, so anyone can check it and object.
- **Objections reach the chain through people's machines.** Our API takes an objection; each checker's agent looks for new ones every 15 seconds and stops the clock with its own key, no mathematician needed. One honest agent of three is enough. If our API hid an objection, a mathematician can still pause directly. After three decided objections to the same claim further pauses are made by hand, so that junk cannot block a coin forever.
- **Novelty.** Lean decides whether a proof is right. Whether it is new is for people to say, within the 60 minutes.
- **The admin.** It can change the list, but not a problem that already has a commit. It cannot launch early, launch twice or take the author's fees.
- **Upgrades.** Until its upgrade authority is given up, the program can be changed by whoever holds it. The same is true of Meteora's programs.
- **No audit yet.** An outside audit comes before the first real launch.
