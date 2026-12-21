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

/-! Eureka open problem `erdos-326`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/326.lean` at 5f895c05f41b, theorem `erdos_326`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 326

*References:*
- [erdosproblems.com/326](https://www.erdosproblems.com/326)
- [ErGr80] Erdős, P. and Graham, R. L., *Old and new problems and results in combinatorial number
  theory*. Monographies de L'Enseignement Mathématique (1980), p. 47.
- [Ca57] Cassels, J. W. S., *Über Basen der natürlichen Zahlenreihe*.
  Abh. Math. Sem. Univ. Hamburg (1957), 247-257.
-/

section

open Filter

open scoped Topology

namespace Erdos326

/-- The negation of `eureka_erdos_326`: settling the problem the other way. -/
theorem _root_.eureka_erdos_326_false :
    ¬ (∃ (a : ℕ → ℕ), StrictMono a ∧
    Minimal (fun A : Set ℕ ↦ A.IsAsymptoticAddBasisOfOrder 2) (Set.range a) ∧
      ∃ (c : ℝ), c ≠ 0 ∧ Tendsto (fun n ↦ (a n : ℝ) / n ^ 2) atTop (𝓝 c)) := by
  sorry
