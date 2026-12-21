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
import EurekaLib

set_option autoImplicit false

/-! Eureka open problem `erdos-660`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/660.lean` at 5f895c05f41b, theorem `erdos_660`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 660

*References:*
- [erdosproblems.com/660](https://www.erdosproblems.com/660)
- [Er97e] Erdős, Paul, *Some of my favorite problems and results*, The mathematics of Paul Erdős,
  I (1997), 47–67.
- [Al63] Altman, E., *On a problem of P. Erdős*, Amer. Math. Monthly (1963), 148–157.
- [Er75f] Erdős, Paul, *On some problems of elementary and combinatorial geometry*, Ann. Mat. Pura
  Appl. (4) (1975), 99–108.
-/

section

open scoped EuclideanGeometry

namespace Erdos660

/--
`P` is the set of vertices of a (full-dimensional) convex polyhedron in $\mathbb{R}^3$: the points
are in convex position and they affinely span $\mathbb{R}^3$ (so the polyhedron is genuinely
three-dimensional).
-/
def IsPolyhedronVertices (P : Finset ℝ³) : Prop :=
  ConvexIndependent ℝ ((↑) : ↥(P : Set ℝ³) → ℝ³) ∧ affineSpan ℝ (P : Set ℝ³) = ⊤

/--
Let $x_1, \ldots, x_n \in \mathbb{R}^3$ be the vertices of a convex polyhedron. Are there at least
$$(1 - o(1)) \frac{n}{2}$$
many distinct distances between the $x_i$?

The $(1 - o(1)) \frac{n}{2}$ lower bound is formalised as: for every $\varepsilon > 0$, every set
of $n$ vertices of a convex polyhedron with $n$ sufficiently large determines at least
$(1 - \varepsilon) \frac{n}{2}$ distinct distances.
-/
theorem _root_.eureka_erdos_660 :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n in Filter.atTop, ∀ P : Finset ℝ³,
      P.card = n → IsPolyhedronVertices P →
      (1 - ε) * ((n : ℝ) / 2) ≤ (distinctDistances P : ℝ) := by
  sorry
