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

/-! Eureka open problem `erdos-1039`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1039.lean` at 5f895c05f41b, theorem `erdos_1039`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 1039

*References:*
- [erdosproblems.com/1039](https://www.erdosproblems.com/1039)
- [EHP58] P. Erdős, F. Herzog and G. Piranian, *Metric properties of polynomials*,
  J. Analyse Math. 6 (1958), 125–148.
- [Po61] Ch. Pommerenke, *On metric properties of complex polynomials*, Michigan Math. J. 8
  (1961), 97–115.
- [KLR25] M. Krishnapur, E. Lundberg and K. Ramachandran, *On the area of polynomial
  lemniscates*, [arXiv:2503.18270](https://arxiv.org/abs/2503.18270) (2025).
-/

section

namespace Erdos1039

/-- The radius $\rho$ of the largest open disc contained in $\{w : \lvert\prod_i (w - z_i)\rvert < 1\}$.
-/
noncomputable def ρ {n : ℕ} (z : Fin n → ℂ) : ℝ :=
  sSup {r : ℝ | ∃ c : ℂ, Metric.ball c r ⊆ {w : ℂ | ‖∏ i, (w - z i)‖ < 1}}

/--
Let $f(z) = \prod_{i=1}^n (z - z_i) \in \mathbb{C}[z]$ with $\lvert z_i\rvert \le 1$ for all $i$.
Let $\rho(f)$ be the radius of the largest disc contained in $\{z : \lvert f(z)\rvert < 1\}$.
Is $\rho(f) \gg 1/n$?
-/
theorem _root_.eureka_erdos_1039 :
    ∃ c : ℝ, 0 < c ∧ ∀ n : ℕ, 1 ≤ n →
    ∀ z : Fin n → ℂ, (∀ i, ‖z i‖ ≤ 1) → c / n ≤ ρ z := by
  sorry
