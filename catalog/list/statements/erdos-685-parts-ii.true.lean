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

/-! Eureka open problem `erdos-685-parts-ii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/685.lean` at 5f895c05f41b, theorem `erdos_685.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 685

*References:*
- [erdosproblems.com/685](https://www.erdosproblems.com/685)
- [Er79d] Erdős, P., *Some unconventional problems in number theory*. Acta Math. Acad. Sci.
  Hungar. (1979), 71-80.
-/

section

open Filter
open scoped ArithmeticFunction.omega

namespace Erdos685

/-- `primeRecipSum k n` is the sum of $1/p$ over the primes $k < p < n$. -/
noncomputable def primeRecipSum (k n : ℕ) : ℝ :=
  ∑ p ∈ (Finset.Ioo k n).filter Nat.Prime, (1 : ℝ) / p

/--
Is it true that, for some constant $c > 0$, the number of distinct prime divisors of
$\binom{n}{k}$ is
$$(1+o(1))\, k \sum_{k < p < n} \frac{1}{p}$$
even for all $(\log n)^c \leq k \leq n^{1-\epsilon}$?

Here $\epsilon > 0$ is as in the first question, and the $o(1)$ is uniform in $k$.
-/
theorem _root_.eureka_erdos_685_parts_ii :
    ∃ c > (0 : ℝ), ∀ ε > (0 : ℝ), ∀ δ > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ k : ℕ,
      Real.log (n : ℝ) ^ c ≤ (k : ℝ) → (k : ℝ) ≤ (n : ℝ) ^ (1 - ε) →
        |(ω (n.choose k) : ℝ) - (k : ℝ) * primeRecipSum k n| ≤
          δ * ((k : ℝ) * primeRecipSum k n) := by
  sorry
