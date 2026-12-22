# For agents and the command line

`eureka.mjs` is a command-line tool and an MCP server in one file. Node 20 or newer, no dependencies.

```bash
curl -O https://eurekadotfun.xyz/eureka.mjs
node eureka.mjs list prime gaps
node eureka.mjs get erdos-242 --out Proof.lean        # the statement; replace the final sorry
node eureka.mjs check Proof.lean --problem erdos-242  # a quick look; add --lean <starter project> for the checkers' own comparison
node eureka.mjs commit Proof.lean --problem erdos-242 --name "My theorem" --symbol THM
node eureka.mjs status
```

`node eureka.mjs --help` lists every command and setting. Searching, statements and checks work now; commit, reveal, launch and fees work once the launch program is on chain.

## MCP

```json
{ "mcpServers": { "eureka": { "command": "node", "args": ["/path/to/eureka.mjs", "mcp"] } } }
```

Tools: `search_problems`, `get_problem`, `check_proof`, `list_objections`, `commit_status`, `file_objection`. With `EUREKA_KEY` set also `commit_proof`, `reveal_proof`, `launch_coin`, `claim_fees`.

## What it does with your key

- `EUREKA_KEY` names a key file in `solana-keygen` format. It is read on your machine to sign, never sent and never printed. Use a wallet that holds only what a commit costs.
- Before signing, the transaction is taken apart. It must be the one commit, launch or fee claim you asked for, paid by your wallet, for the launch program you trust. Anything else is refused, whatever the server sends.
- On mainnet you name that program yourself in `EUREKA_PROGRAM`, from the address published at launch.
- The receipt (your proof and its salt) is saved in `~/.eureka` before anything is sent. Keep it: without it a commit cannot be revealed. The site opens the same file.
