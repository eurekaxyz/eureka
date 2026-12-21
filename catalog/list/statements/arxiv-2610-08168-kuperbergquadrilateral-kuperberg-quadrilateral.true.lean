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

/-! Eureka open problem `arxiv-2610-08168-kuperbergquadrilateral-kuperberg-quadrilateral`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2610.08168/KuperbergQuadrilateral.lean` at 5f895c05f41b, theorem `kuperberg_quadrilateral`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Kuperberg's quadrilateral conjecture and the chord conjecture

Kuperberg conjectured in 1983 that every convex body $K$ in the plane is contained in a
quadrilateral of area at most $3 / \sqrt{5} \cdot |K|$. The extremal bodies are the affine-regular
pentagons. The best known upper bound for the constant is the explicit
$(1 - 2.6 \cdot 10^{-7}) \sqrt{2}$ of Fodor and Grundbacher.

The paper proposes a stronger statement of a polygonal nature, the *chord conjecture*: every
convex polygon $P$ is contained in a quadrilateral of area at most $3 / \sqrt{5} \cdot |P|$ whose
sides are parallel to sides or diagonals of $P$. For pentagons it is a theorem of Hong, Ismailescu,
Kwak and Park. By Proposition 2.3 the chord conjecture implies Kuperberg's area bound. The argument
does not yield the equality characterization of the extremal bodies, so the declarations below are
the inequality parts of Conjectures 1.1 and 2.2 only.

In both statements a quadrilateral may be degenerate, so a triangle is allowed.

*Reference:* [arxiv/2610.08168](https://arxiv.org/abs/2610.08168)
**A note on Kuperberg's quadrilateral conjecture**
by *Viktor Vígh*
-/

section

namespace Arxiv.«2610.08168»

open MeasureTheory

/-- The Euclidean plane. -/
abbrev Plane := EuclideanSpace ℝ (Fin 2)

/--
**Kuperberg's quadrilateral conjecture** (the inequality part of Conjecture 1.1): every convex
body $K$ in the plane is contained in a quadrilateral of area at most $3 / \sqrt{5} \cdot |K|$.
-/
theorem _root_.eureka_arxiv_2610_08168_kuperbergquadrilateral_kuperberg_quadrilateral (K : Set Plane) (hK : Convex ℝ K) (hc : IsCompact K) (hi : (interior K).Nonempty) :
    ∃ q : Fin 4 → Plane, K ⊆ convexHull ℝ (Set.range q) ∧
      volume (convexHull ℝ (Set.range q)) ≤ ENNReal.ofReal (3 / √5) * volume K := by
  sorry
