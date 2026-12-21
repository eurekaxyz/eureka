# Launch program

One Solana program in plain Rust, no framework. It keeps the list root, commits, votes and objections, and launches the coin on [Meteora DBC](https://github.com/MeteoraAg/dynamic-bonding-curve) through a CPI. The rules are in [docs/protocol.md](../docs/protocol.md).

```bash
cargo-build-sbf --tools-version v1.57 --arch v3 --sbf-out-dir build
```

Not audited yet, not on mainnet yet.
