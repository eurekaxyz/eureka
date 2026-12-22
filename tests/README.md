# On-chain tests

They run the whole path (list, commit, verdict, objections, launch, trading, fees) against Meteora's real program, so they live inside Meteora's repository and use its helpers.

1. Clone [dynamic-bonding-curve](https://github.com/MeteoraAg/dynamic-bonding-curve) (0.2.2) and prepare its own test build, as its README says.
2. Copy the two `.tests.ts` files into its `tests/` folder.
3. Put this repository's `program/`, `catalog/` and `backend/` where the paths at the top of each test point, and build the program first.
4. `bunx ts-mocha --runInBand -p ./tsconfig.json -t 1000000 tests/eureka_*.tests.ts`

| File | Covers |
|---|---|
| `eureka_flow.tests.ts` | roles, the list, commits, 2-of-3 verdicts, earlier commit wins, automatic pausing, rulings, the 3 minutes before launch, launch, the author's fees |
| `eureka_catalog.tests.ts` | every problem of the built list registers with its proof; a changed statement is refused |
