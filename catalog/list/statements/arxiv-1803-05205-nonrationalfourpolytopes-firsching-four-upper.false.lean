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

/-! Eureka open problem `arxiv-1803-05205-nonrationalfourpolytopes-firsching-four-upper`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/1803.05205/NonrationalFourPolytopes.lean` at 5f895c05f41b, theorem `firsching_four.variants.upper`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# The smallest nonrational four-polytope

Firsching asks for the least number of vertices of a four-polytope whose face lattice
has no rational realization. The known interval is $11$ to $15$. The lower bound
uses rational realizability through ten vertices. With eleven vertices rationality is
also known in the presence of a simple vertex.

*References:*
* M. Firsching, [The complete enumeration of 4-polytopes and 3-spheres with
  nine vertices](https://arxiv.org/abs/1803.05205), Question 4.
* C. Folkerts, [Small nonrational
  four-polytopes](https://caiusfolkerts.com/research/papers/nonrational-four-polytopes/),
  Theorem 2 and Corollary 4. See also the [Lean statements of both results](https://github.com/caiusdfolkerts/research/blob/01f80411c2142b5de06bdc9140a626461b545292/small_nonrational/source/papers/small_nonrational.lean#L46).
* C. Folkerts, [A nonrational four-polytope with fifteen
  vertices](https://github.com/caiusdfolkerts/nonrational-four-polytope),
  Theorem 1.1.
-/

section

namespace NonrationalFourPolytopes

/-- Vertex sets of full-dimensional four-polytopes. Requiring the extreme points to be
exactly the listed points makes the vertex count independent of the chosen generators. -/
def IsVertexSet (V : Finset (Fin 4 → ℝ)) : Prop :=
  let P := convexHull ℝ (V : Set (Fin 4 → ℝ))
  affineSpan ℝ P = ⊤ ∧ P.extremePoints ℝ = (V : Set (Fin 4 → ℝ))

/-- The nonempty face poset of the hull of $V$, including its greatest face. -/
abbrev Faces (V : Finset (Fin 4 → ℝ)) :=
  {F : Set (Fin 4 → ℝ) // IsExposed ℝ (convexHull ℝ (V : Set (Fin 4 → ℝ))) F ∧ F.Nonempty}

/-- Vertex counts for which some combinatorial type has no rational realization. -/
def vertexCounts : Set ℕ :=
  {n | ∃ V : Finset (Fin 4 → ℝ), IsVertexSet V ∧ V.card = n ∧
    ¬ ∃ W : Finset (Fin 4 → ℝ), IsVertexSet W ∧
      (∀ w ∈ W, ∀ i, ∃ q : ℚ, (q : ℝ) = w i) ∧ Nonempty (Faces V ≃o Faces W)}

/-- The negation of `eureka_arxiv_1803_05205_nonrationalfourpolytopes_firsching_four_upper`: settling the problem the other way. -/
theorem _root_.eureka_arxiv_1803_05205_nonrationalfourpolytopes_firsching_four_upper_false :
    ¬ (∃ n ≤ 14, n ∈ vertexCounts) := by
  sorry
