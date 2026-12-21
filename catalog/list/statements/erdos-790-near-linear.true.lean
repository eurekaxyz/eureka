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

/-! Eureka open problem `erdos-790-near-linear`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/790.lean` at 5f895c05f41b, theorem `erdos_790.variants.near_linear`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 790

*References:*
- [erdosproblems.com/790](https://www.erdosproblems.com/790)
- [Er65] Erdős, P., _Extremal problems in number theory_. Proc. Sympos. Pure Math.
  8 (1965), 181–189, p. 188.
- [Er73] Erdős, P., _Problems and results on combinatorial number theory_.
  A Survey of Combinatorial Theory (1973), 117–138, p. 130.
- [CKS75] Choi, S. L. G., Komlós, J. and Szemerédi, E., _On sum-free subsequences_.
  Trans. Amer. Math. Soc. 212 (1975), 307–313.
  [DOI](https://doi.org/10.1090/S0002-9947-1975-0376594-1).
-/

section

open Filter
open scoped Asymptotics

namespace Erdos790


/-- No element equals a sum of two or more distinct other elements.
All integers, including zero, are allowed. -/
def DistinctSubsetSumFree (B : Finset ℤ) : Prop :=
  ∀ a ∈ B, ∀ S : Finset ℤ,
    S ⊆ B.erase a → 2 ≤ S.card → (∑ x ∈ S, x) ≠ a

def Guarantees (n k : ℕ) : Prop :=
  ∀ A : Finset ℤ, A.card = n →
    ∃ B ⊆ A, DistinctSubsetSumFree B ∧ k ≤ B.card

noncomputable def l (n : ℕ) : ℕ := by
  classical
  exact Nat.findGreatest (Guarantees n) n

/-- Choi, Komlós and Szemerédi suggest in the closing paragraph of [CKS75]
that $l(n)\geq n^{1-o(1)}$.
-/
theorem _root_.eureka_erdos_790_near_linear :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
      (n : ℝ) ^ (1 - ε) ≤ (l n : ℝ) := by
  sorry
