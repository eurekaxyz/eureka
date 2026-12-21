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

/-! Eureka open problem `erdos-1120-tendsto-top`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1120.lean` at 5f895c05f41b, theorem `erdos_1120.variants.tendsto_top`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 1120

*References:*
- [erdosproblems.com/1120](https://www.erdosproblems.com/1120)
- [Ha74] Hayman, W. K., *Research problems in function theory: new problems*. Proceedings of
  the Symposium on Complex Analysis (Canterbury, 1973), London Math. Soc. Lecture Note Ser. 12
  (1974), 155--180.
-/

section

open Polynomial MeasureTheory ENNReal Filter Topology

namespace Erdos1120

/-- The length of a subset of $\mathbb{C}$: its one-dimensional Hausdorff measure, as in
`Erdos1041`. -/
noncomputable def length (s : Set ℂ) : ℝ≥0∞ := μH[1] s

/-- The shortest length of a path in $E = \{z : \lvert f(z)\rvert \le 1\}$ joining $0$ to the unit
circle. -/
noncomputable def L (f : ℂ[X]) : ℝ≥0∞ :=
  ⨅ (w : ℂ) (_ : ‖w‖ = 1) (γ : Path (0 : ℂ) w) (_ : Set.range γ ⊆ {z | ‖f.eval z‖ ≤ 1}),
    length (Set.range γ)

/-- The worst case of `L f` over monic polynomials of degree $n$ with all roots in
$\lvert z\rvert \le 1$. -/
noncomputable def W (n : ℕ) : ℝ≥0∞ :=
  ⨆ (f : ℂ[X]) (_ : f.Monic ∧ f.natDegree = n ∧ f.rootSet ℂ ⊆ Metric.closedBall 0 1), L f

/-- The negation of `eureka_erdos_1120_tendsto_top`: settling the problem the other way. -/
theorem _root_.eureka_erdos_1120_tendsto_top_false :
    ¬ (Tendsto W atTop (𝓝 ⊤)) := by
  sorry
