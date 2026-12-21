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

/-! Eureka open problem `erdos-44`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/44.lean` at 5f895c05f41b, theorem `erdos_44`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 44: Extending Sidon Sets

*References:*
- [erdosproblems.com/44](https://www.erdosproblems.com/44)
- [Si38] Singer, James, A theorem in finite projective geometry and some applications to number
  theory. Trans. Amer. Math. Soc. (1938), 377--385.
-/

section

open Function Set Finset

namespace Erdos44

-- Reference: https://arxiv.org/pdf/2103.15850

/-- The negation of `eureka_erdos_44`: settling the problem the other way. -/
theorem _root_.eureka_erdos_44_false :
    ¬ (∀ᵉ (N ≥ (1 : ℕ)) (A ⊆ Finset.Icc 1 N), IsSidon (A : Set ℕ) →
    ∀ᵉ (ε > (0 : ℝ)), ∃ᵉ (M > N) (B ⊆ Finset.Icc (N + 1) M),
      IsSidon (A ∪ B : Set ℕ) ∧ (1 - ε) * Real.sqrt M ≤ (A ∪ B).card) := by
  sorry
