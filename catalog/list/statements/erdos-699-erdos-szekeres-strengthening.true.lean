/-
Copyright 2025 The Formal Conjectures Authors.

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

/-! Eureka open problem `erdos-699-erdos-szekeres-strengthening`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/699.lean` at 5f895c05f41b, theorem `erdos_szekeres_strengthening`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 699

*References:*
 * [erdosproblems.com/699](https://www.erdosproblems.com/699)
 * [ErSz78] Erdős, P. and Szekeres, G., _Some number theoretic problems on binomial
   coefficients_. Austral. Math. Soc. Gaz. **5** (1978), 97-99.
 * [Le26] Lee, P., _Erdős Problem 699 in Lean: every counterexample has
   $n \le j^2$_ (2026).
   [github.com/Paulee314/erdos699-lean](https://github.com/Paulee314/erdos699-lean)
 * [PALOMAR-2026-10-27-000020](https://palomar-registry.org/entry.html?id=PALOMAR-2026-10-27-000020&version=1)
-/

section

namespace Erdos699

/-- Erdős and Szekeres conjectured that, apart from a finite exceptional set of triples `(n, i, j)`,
one can always take `p > i` in the prime divisor statement. -/
theorem _root_.eureka_erdos_699_erdos_szekeres_strengthening :
    ∃ E : Finset (ℕ × ℕ × ℕ), ∀ n i j : ℕ,
      1 ≤ i →
      i < j →
      j ≤ n / 2 →
      (n, i, j) ∉ E →
      ∃ p : ℕ, p.Prime ∧ i < p ∧ p ∣ Nat.gcd (Nat.choose n i) (Nat.choose n j) := by
  sorry
