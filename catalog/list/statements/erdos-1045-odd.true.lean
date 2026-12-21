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

/-! Eureka open problem `erdos-1045-odd`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1045.lean` at 5f895c05f41b, theorem `erdos_1045.variants.odd`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 1045

*References:*
- [erdosproblems.com/1045](https://www.erdosproblems.com/1045)
- [EHP58] P. Erdős, F. Herzog and G. Piranian, *Metric properties of polynomials*,
  J. Analyse Math. 6 (1958), 125–148.
- [Po61] Ch. Pommerenke, *On metric properties of complex polynomials*, Michigan Math. J. 8
  (1961), 97–115.
- [So25] N. Sothanaphan, *An improved lower bound to Erdős' problem concerning products of
  distances for fixed diameter*, [arXiv:2512.14251](https://arxiv.org/abs/2512.14251) (2025).
- [CDDHT26] S. Cambie, A. Decadt, Y. Dong, T. Hu and Q. Tang, *On the maximum product of distances
  of diameter $2$ point sets*, [arXiv:2603.07088](https://arxiv.org/abs/2603.07088) (2026).
-/

section

open Filter Topology

namespace Erdos1045

/-- $\Delta(z_1, \ldots, z_n) = \prod_{i \ne j} \lvert z_i - z_j\rvert$, over ordered pairs. -/
noncomputable def Δ {n : ℕ} (z : Fin n → ℂ) : ℝ :=
  ∏ i, ∏ j ∈ Finset.univ.erase i, ‖z i - z j‖

/-- The maximum of $\Delta$ over $z_1, \ldots, z_n$ with $\lvert z_i - z_j\rvert \le 2$. -/
noncomputable def M (n : ℕ) : ℝ :=
  sSup {d | ∃ z : Fin n → ℂ, (∀ i j, ‖z i - z j‖ ≤ 2) ∧ Δ z = d}

/--
For odd $n$ the regular polygon of diameter $2$ gives $\Delta = \cos(\pi/2n)^{-n(n-1)} n^n$.
Cambie, Decadt, Dong, Hu and Tang [CDDHT26] conjecture that it is a maximiser for odd $n$.
-/
theorem _root_.eureka_erdos_1045_odd (n : ℕ) (hn : 3 ≤ n) (hodd : Odd n) :
    M n = Real.cos (Real.pi / (2 * n)) ^ (-((n : ℝ) * (n - 1))) * (n : ℝ) ^ n := by
  sorry
