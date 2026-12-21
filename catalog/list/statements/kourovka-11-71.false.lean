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

/-! Eureka open problem `kourovka-11-71`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/11_71.lean` at 5f895c05f41b, theorem `kourovka_11_71`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 11.71

by P. M. Neumann, C. E. Praeger

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 11.71.

- [FPS24] M. Fusari, A. Previtali and P. Spiga, *Cliques in derangement graphs for innately
  transitive groups*, J. Group Theory, 27, no. 5 (2024), 929–965,
  [arXiv:2311.05575](https://arxiv.org/abs/2311.05575).
- [CGS26] M. Cazzola, L. Gogniat and P. Spiga, *Kronecker classes and cliques in derangement
  graphs*, J. Aust. Math. Soc., 121 (2026), 307–335,
  [arXiv:2502.01287](https://arxiv.org/abs/2502.01287).
- [FHS26] M. Fusari, S. Harper and P. Spiga, *Kronecker classes, normal coverings and chief
  factors of groups*, Bull. Aust. Math. Soc., 113, no. 1 (2026), 108–115,
  [arXiv:2410.02569](https://arxiv.org/abs/2410.02569).
-/

section

namespace Kourovka.«11.71»

/-- The negation of `eureka_kourovka_11_71`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_11_71_false :
    ¬ (∃ f : ℕ → ℕ, ∀ (A : Type) (_ : Group A), Finite A →
      ∀ H U : Subgroup A, H.Normal → U < H → H < ⊤ →
        (∀ h ∈ H, ∃ a : A, a * h * a⁻¹ ∈ U) →
        U.relIndex H ≤ f H.index) := by
  sorry
