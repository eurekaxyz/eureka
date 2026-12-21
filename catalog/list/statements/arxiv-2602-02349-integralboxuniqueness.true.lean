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

/-! Eureka open problem `arxiv-2602-02349-integralboxuniqueness`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2602.02349/IntegralBoxUniqueness.lean` at 5f895c05f41b, theorem `minimum_surface_box_unique`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Uniqueness of minimum-surface integral boxes

For positive volume $n$ and dimension $k\ge 2$, minimize the surface of a box with positive
integer edges and product exactly $n$. Rotgé and Tenenbaum ask whether the minimizing tuple
of edge lengths is unique after arranging its entries in increasing order. They prove
uniqueness in dimension two and report numerical verification for dimensions three through
five and volumes at most $10^8$.

Every edge of a positive integer box of volume $n$ is at most $n$, so a finite tuple type
contains every admissible box. The objective is half the surface, which has the same
minimizers as the surface itself.

*References:*
* J. Rotgé and G. Tenenbaum,
  [On integral boxes of minimal surface](https://arxiv.org/abs/2602.02349),
  Introduction, the question following equation (1.1).
* [OEIS A075777](https://oeis.org/A075777), the three-dimensional exact-volume surface count.
* [OEIS A400004](https://oeis.org/A400004), a related problem allowing volume at least $n$.
-/

section

namespace Arxiv.«2602.02349»

/-- A finite domain containing every positive integer edge tuple of volume $n$. -/
abbrev SideTuple (n k : ℕ) := Fin k → Fin (n + 1)

/-- Half the surface of a box is the sum of the products of all but one of its edges. -/
def halfSurfaceArea {n k : ℕ} (d : SideTuple n k) : ℕ :=
  ∑ i : Fin k, ∏ j ∈ Finset.univ.erase i, (d j : ℕ)

/-- Admissible edge tuples are positive, sorted, and have product exactly the given volume. -/
def IsAdmissible {n k : ℕ} (d : SideTuple n k) : Prop :=
  (∀ i, 0 < (d i : ℕ)) ∧ Monotone d ∧ (∏ i, (d i : ℕ)) = n

instance {n k : ℕ} (d : SideTuple n k) : Decidable (IsAdmissible d) := by
  unfold IsAdmissible Monotone
  infer_instance

/-- An admissible tuple minimizes the surface among every admissible tuple of the same volume. -/
def IsMinimizer {n k : ℕ} (d : SideTuple n k) : Prop :=
  IsAdmissible d ∧
    ∀ e : SideTuple n k, IsAdmissible e → halfSurfaceArea d ≤ halfSurfaceArea e

instance {n k : ℕ} (d : SideTuple n k) : Decidable (IsMinimizer d) := by
  unfold IsMinimizer
  infer_instance

/--
Is the sorted tuple of edge lengths of a minimum-surface integral box unique for every
positive volume and every dimension at least two? Rotgé and Tenenbaum write:
"We leave this question open for the time being" after discussing uniqueness of $(P_{n,k})$.
-/
theorem _root_.eureka_arxiv_2602_02349_integralboxuniqueness :
    ∀ n : ℕ, 1 ≤ n → ∀ k : ℕ, 2 ≤ k → ∃! d : SideTuple n k, IsMinimizer d := by
  sorry
