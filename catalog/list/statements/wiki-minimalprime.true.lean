/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/

import Mathlib

set_option autoImplicit false

/-! Eureka open problem `wiki-minimalprime`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/MinimalPrime.lean` at 5f895c05f41b, theorem `base_seventeen_f19_family_minimal_prime_question`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Minimal primes in radix bases

Fix an integer base $b \ge 2$. A prime $p$ is *minimal in base $b$* if no proper subsequence (not
necessarily contiguous) of its canonical base-$b$ expansion represents a prime—equivalently, no
prime $q \neq p$ has its canonical base-$b$ digit list as a sublist of `Nat.digits b p`. By
Higman's lemma, the set of minimal primes in base $b$ is finite for every $b \ge 2$. Jeffrey
Shallit (2000) classified all $26$ base-$10$ minimal primes (`OEIS A071062`, up to $66600049$).
Curtis Bright, Raymond Devillers, and Shallit (2016) extended minimal-prime classifications to
larger bases; in base $17$, they already reduced the classification to $1279$ minimal probable
primes (not all certified prime) together with the single unresolved candidate family
$\mathrm{F}1\{9\}$ (base-$17$ digits $15, 1, 9, \dots, 9$).

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Minimal_prime_(recreational_mathematics))
- [OEIS A071062](https://oeis.org/A071062)
- J. Shallit, *Minimal primes*, J. Recreational Math. **30** (1999–2000), 113–117.
- C. Bright, R. Devillers, and J. Shallit, *Minimal elements for the prime numbers*, Exp. Math.
  **25** (2016), 321–331.
-/

section

namespace MinimalPrime

/-- Prime $p$ is minimal in base $b \ge 2$ when no prime $q \neq p$ has `Nat.digits b q` as a
sublist of `Nat.digits b p`. -/
def IsMinimalPrimeInBase (b p : ℕ) : Prop :=
  2 ≤ b ∧ p.Prime ∧ ¬∃ q : ℕ, q.Prime ∧ q ≠ p ∧ (Nat.digits b q).Sublist (Nat.digits b p)

/-- Unresolved base-$17$ candidate family $\mathrm{F}1\{9\}$: does there exist $k \in \mathbb{N}$
such that the integer with base-$17$ digits $15, 1, \underbrace{9, \dots, 9}_{k}$ (namely
$15 \cdot 17^{k + 1} + 17^k + \sum_{i < k} 9 \cdot 17^i$) satisfies
`IsMinimalPrimeInBase 17`? -/
theorem _root_.eureka_wiki_minimalprime :
    ∃ k : ℕ, IsMinimalPrimeInBase 17
      (15 * 17 ^ (k + 1) + 17 ^ k + ∑ i ∈ Finset.range k, 9 * 17 ^ i) := by
  sorry
