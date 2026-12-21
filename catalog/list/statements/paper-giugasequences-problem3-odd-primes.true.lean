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

/-! Eureka open problem `paper-giugasequences-problem3-odd-primes`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Paper/GiugaSequences.lean` at 5f895c05f41b, theorem `problem3_odd_primes`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Open problems on Giuga sequences

*Reference:* D. Borwein, J. M. Borwein, P. B. Borwein and R. Girgensohn,
*Giuga's conjecture on primality*, Amer. Math. Monthly **103** (1996), 40–50, §4 "Open problems".

A *Giuga sequence* is a finite increasing sequence of integers `n₁ < ⋯ < nₘ` with
`∑ 1/nᵢ - ∏ 1/nᵢ` a natural number. A counterexample to Giuga's conjecture (see
`FormalConjectures/Wikipedia/AgohGiuga.lean`) would have its prime factors forming a Giuga sequence
consisting of primes (a *proper* Giuga sequence).
-/

section

namespace GiugaSequences

/--
`S` is a Giuga sequence of value `v`: its elements are integers `> 1` and
`∑_{x ∈ S} 1/x - ∏_{x ∈ S} 1/x = v`.

Formalisation note: we require `0 < v`. With `v = 0` allowed, every singleton `{n}` would be a
Giuga sequence (`1/n - 1/n = 0`), which would make Problem 9 trivial; the sequences studied in the
reference all have positive value.
-/
def IsGiugaSequence (S : Finset ℕ) (v : ℕ) : Prop :=
  0 < v ∧ (∀ x ∈ S, 1 < x) ∧ (∑ x ∈ S, (x : ℚ)⁻¹) - (∏ x ∈ S, (x : ℚ))⁻¹ = v

/--
Problem 3 (odd primes): find a Giuga sequence which consists of odd primes only, or prove that none
exist. If there were none, Giuga's conjecture would be proved.
-/
theorem _root_.eureka_paper_giugasequences_problem3_odd_primes :
    ∃ S : Finset ℕ, ∃ v, IsGiugaSequence S v ∧ ∀ x ∈ S, Odd x ∧ x.Prime := by
  sorry
