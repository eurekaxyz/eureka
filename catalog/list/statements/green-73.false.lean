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

/-! Eureka open problem `green-73`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/GreensOpenProblems/73.lean` at 5f895c05f41b, theorem `green_73`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ben Green's Open Problem 73

*References:*
- [Gr24] [Green, Ben. "100 open problems." (2024).](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.73)
- [Th69] Thom, R., *Sur les variétés d'ordre fini*. Global Analysis (Papers in Honor of K. Kodaira),
  Univ. Tokyo Press, Tokyo (1969), 397-401.
- [CM09] Chaperon, M. and Meyer, D., *On a theorem of René Thom in "géométrie finie"*.
  Enseign. Math. (2) 55 (2009), no. 3-4, 329-357.
  [doi:10.5169/seals-110107](https://doi.org/10.5169/seals-110107)
- [DL12] Dvir, Z. and Lovett, S., *Subspace evasive sets*. STOC '12, ACM (2012), 351-358.
  [arXiv:1110.5696](https://arxiv.org/abs/1110.5696)
-/

section

open ContDiff Set

namespace Green73

/-- The ambient space $\mathbb{R}^{m+2} = \mathbb{R}^m \times \mathbb{R}^2$. -/
abbrev Ambient (m : ℕ) : Type := (Fin m → ℝ) × (Fin 2 → ℝ)

/-- The open cube $(-r, r)^m \subset \mathbb{R}^m$. -/
def cube (m : ℕ) (r : ℝ) : Set (Fin m → ℝ) :=
  Set.pi univ fun _ ↦ Ioo (-r) r

/--
The local piece $\Gamma = \{(x, f(x)) : x \in (-1, 1)^m\}$ of the codimension $2$ surface given by
the graph of `f`, as a subset of $\mathbb{R}^m \times \mathbb{R}^2$.
-/
def graphPiece {m : ℕ} (f : (Fin m → ℝ) → (Fin 2 → ℝ)) : Set (Ambient m) :=
  {p | p.1 ∈ cube m 1 ∧ p.2 = f p.1}

/-- The negation of `eureka_green_73`: settling the problem the other way. -/
theorem _root_.eureka_green_73_false :
    ¬ (∃ m₀ : ℕ, ∀ m ≥ m₀, ∀ f : (Fin m → ℝ) → (Fin 2 → ℝ),
      ContDiffOn ℝ ∞ f (cube m 2) → f 0 = 0 →
        ∃ P : AffineSubspace ℝ (Ambient m), Module.finrank ℝ P.direction = 2 ∧
          5 ≤ (graphPiece f ∩ (P : Set (Ambient m))).encard) := by
  sorry
