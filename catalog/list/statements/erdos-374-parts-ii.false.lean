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

/-! Eureka open problem `erdos-374-parts-ii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/374.lean` at 5f895c05f41b, theorem `erdos_374.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 374

*References:*
- [erdosproblems.com/374](https://www.erdosproblems.com/374)
- [ErGr76] Erdős, P. and Graham, R. L., On products of factorials.
  Bull. Inst. Math. Acad. Sinica (1976), 337–355.
- [LSS14] Luca, F. and Saradha, N. and Shorey, T. N., Squares and factorials in
  products of factorials. Monatsh. Math. (2014), 385–400.
-/
section

namespace Erdos374

open scoped BigOperators

/-- A square product of exactly $k$ distinct positive factorial arguments with maximum $m$. -/
def HasRepresentation (m k : ℕ) : Prop :=
  ∃ s : Finset ℕ, s.card = k ∧ m ∈ s ∧
    (∀ a ∈ s, 0 < a ∧ a ≤ m) ∧ IsSquare (∏ a ∈ s, Nat.factorial a)

/-- The endpoint $m$ has minimum representation cardinality $k \geq 2$. -/
def HasMinimum (m k : ℕ) : Prop :=
  2 ≤ k ∧ HasRepresentation m k ∧ ∀ j, 2 ≤ j → j < k → ¬ HasRepresentation m j

/-- The endpoints with minimum representation cardinality $k$. -/
def D (k : ℕ) : Set ℕ := {m | HasMinimum m k}

/-- The number of elements of $D_k$ in $\{1,\ldots,n\}$. -/
noncomputable def countD (k n : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 1 n).filter (fun m => HasMinimum m k)).card

/-- The set $D_6$ has positive lower density. -/
def PositiveLowerDensitySix : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ, ∀ n : ℕ, N ≤ n → c * (n : ℝ) ≤ (countD 6 n : ℝ)

/-- The negation of `eureka_erdos_374_parts_ii`: settling the problem the other way. -/
theorem _root_.eureka_erdos_374_parts_ii_false :
    ¬ (PositiveLowerDensitySix) := by
  sorry
