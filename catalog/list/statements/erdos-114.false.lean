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

/-! Eureka open problem `erdos-114`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/114.lean` at 5f895c05f41b, theorem `erdos_114`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 114

*References:*
- [erdosproblems.com/114](https://www.erdosproblems.com/114)
- [EHP58] Erdős, P., Herzog, F. and Piranian, G., *Metric properties of polynomials*.
  J. Analyse Math. (1958), 125-148.
- [ErHa99] Eremenko, A. and Hayman, W., *On the length of lemniscates*. Michigan Math. J. (1999),
  409-415. [arXiv:0805.2295](https://arxiv.org/abs/0805.2295)
- [Ta25] Tao, T., *The maximal length of the Erdős–Herzog–Piranian lemniscate in high degree*
  (2025). [arXiv:2512.12455](https://arxiv.org/abs/2512.12455)
-/

section

open Polynomial MeasureTheory Filter

namespace Erdos114

/-- The lemniscate $\{z \in \mathbb{C} : \lvert p(z)\rvert = 1\}$ of a complex polynomial $p$. -/
def lemniscate (p : ℂ[X]) : Set ℂ := {z | ‖p.eval z‖ = 1}

/-- The length of the lemniscate of $p$, as its one-dimensional Hausdorff measure. -/
noncomputable def lemniscateLength (p : ℂ[X]) : ENNReal := μH[1] (lemniscate p)

/-- The negation of `eureka_erdos_114`: settling the problem the other way. -/
theorem _root_.eureka_erdos_114_false :
    ¬ (∀ n : ℕ, 1 ≤ n → ∀ p : ℂ[X], p.Monic → p.natDegree = n →
      lemniscateLength p ≤ lemniscateLength (X ^ n - 1)) := by
  sorry
