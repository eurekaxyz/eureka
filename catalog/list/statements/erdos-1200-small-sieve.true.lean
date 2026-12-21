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

/-! Eureka open problem `erdos-1200-small-sieve`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1200.lean` at 5f895c05f41b, theorem `erdos_1200.variants.small_sieve`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 1200

*References:*
- [erdosproblems.com/1200](https://www.erdosproblems.com/1200)
- [Er80] Erdős, Paul, *A survey of problems in combinatorial number theory*. Ann. Discrete Math.
  (1980), 89-115.
- [ErRu80] Erdős, P. and Ruzsa, I. Z., *On the small sieve. I. Sifting by primes*. J. Number
  Theory (1980), 385--394.
-/

section

open Filter

namespace Erdos1200

/--
In [ErRu80] the question is asked in the opposite direction: if $p_1<\cdots<p_k<x$ are primes
with $\sum\frac{1}{p_i}\leq C$ and $a_i\pmod{p_i}$ are any residue classes, must there always be
$\gg_C x$ many integers $1 \leq n<x$ avoiding all of them? A positive answer disproves
`erdos_1200`.
-/
theorem _root_.eureka_erdos_1200_small_sieve :
    ∀ C : ℝ, ∃ c > (0 : ℝ), ∀ᶠ x : ℕ in atTop, ∀ P : Finset ℕ, (∀ p ∈ P, p.Prime ∧ p < x) →
      ∑ p ∈ P, (1 : ℝ) / p ≤ C → ∀ a : ℕ → ℕ,
        c * x ≤ ((Finset.Ico 1 x).filter fun n ↦ ∀ p ∈ P, ¬ n ≡ a p [MOD p]).card := by
  sorry
