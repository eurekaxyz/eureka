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
import EurekaLib

set_option autoImplicit false

/-! Eureka open problem `erdos-779-polynomial-bound`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/779.lean` at 5f895c05f41b, theorem `erdos_779.variants.polynomial_bound`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 779

*Reference:* [erdosproblems.com/779](https://www.erdosproblems.com/779)
-/

section

open Nat

namespace Erdos779

/-- For the first $n$ primes with product $P$, a prime $p$ strictly between $p_n$ and $P$
such that $P+p$ is also prime. The prime sequence in Lean starts at index zero. -/
def IsWitness (n p : ℕ) : Prop :=
  p.Prime ∧ (kthPrimorial n + p).Prime ∧ nth Nat.Prime (n - 1) < p ∧ p < kthPrimorial n

/--
Erdős expected that the least such prime satisfies $p\leq n^{O(1)}$.
Since $n\geq 2$, a multiplicative constant can be absorbed into the exponent.
-/
theorem _root_.eureka_erdos_779_polynomial_bound :
    ∃ C : ℕ, ∀ n : ℕ, 1 < n → ∃ p, IsWitness n p ∧ p ≤ n ^ C := by
  sorry
