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

/-! Eureka open problem `erdos-265-limsup-gt-one`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/265.lean` at 5f895c05f41b, theorem `erdos_265.variants.limsup_gt_one`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 265

*References:*
- [erdosproblems.com/265](https://www.erdosproblems.com/265)
- [ErGr80] Erdős, P. and Graham, R., *Old and new problems and results in combinatorial
  number theory*. Monographies de L'Enseignement Mathematique (1980).
- [Er88c] Erdős, P., *On the irrationality of certain series: problems and results*.
  New advances in transcendence theory (Durham, 1986) (1988), 102–109.
- [KoTa24] Kovač, V. and Tao, T., *On several irrationality problems for Ahmes series*.
  [arXiv:2406.17593](https://arxiv.org/abs/2406.17593) (2024).
-/

section

open Filter
open scoped Topology

namespace Erdos265

/-- A strictly increasing sequence of positive integers for which both reciprocal series
converge to rational numbers. If the sequence begins with $1$, that term is retained in the
first series and omitted from the second, where its denominator would be zero.
Deleting this finite prefix changes the first sum by a rational number. -/
def IsRationalPairSequence (a : ℕ → ℕ) : Prop :=
  StrictMono a ∧ 1 ≤ a 0 ∧
    (∃ q : ℚ, HasSum (fun n ↦ (1 : ℝ) / a n) (q : ℝ)) ∧
    (∃ q : ℚ, HasSum (fun n : {n : ℕ // a n ≠ 1} ↦
      (1 : ℝ) / ((a n : ℝ) - 1)) (q : ℝ))

/-- It remains open whether one can achieve $\limsup a_n^{1/2^n}>1$.
The infinitely-often formulation also covers an infinite limsup. -/
theorem _root_.eureka_erdos_265_limsup_gt_one :
    ∃ a : ℕ → ℕ, IsRationalPairSequence a ∧
      ∃ c : ℝ, 1 < c ∧ ∃ᶠ n in atTop, c ^ (2 ^ n) ≤ (a n : ℝ) := by
  sorry
