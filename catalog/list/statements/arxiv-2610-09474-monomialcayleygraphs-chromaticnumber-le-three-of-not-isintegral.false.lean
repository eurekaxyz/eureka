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

/-! Eureka open problem `arxiv-2610-09474-monomialcayleygraphs-chromaticnumber-le-three-of-not-isintegral`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2610.09474/MonomialCayleyGraphs.lean` at 5f895c05f41b, theorem `chromaticNumber_le_three_of_not_isIntegral`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Coloring monomial Cayley graphs

For a complex number $\alpha$ of modulus one, the monomial Cayley graph $\Gamma_\alpha$ has the ring
$\mathbb{Z}[\alpha]$ as its vertex set, and two vertices are adjacent when their difference is
$\pm \alpha^n$ for some $n \ge 0$. Every edge has length one, so $\Gamma_\alpha$ is a unit-distance
graph in the plane.

The paper shows that $\chi(\Gamma_\alpha) \le 4$ when $\alpha$ is algebraic and not an algebraic
integer, and that $\chi(\Gamma_\alpha) \le 3$ when the primitive integer minimal polynomial of
$\alpha$ has leading coefficient at least three. It conjectures that three colors suffice for every
algebraic $\alpha$ that is not an algebraic integer, and that four colors suffice for every $\alpha$
of modulus one.

*Reference:* [arxiv/2610.09474](https://arxiv.org/abs/2610.09474)
**Coloring Monomial Cayley Graphs: The One-Parameter Case**
by *Jonathan Davidson*
-/

section

namespace Arxiv.«2610.09474»

open SimpleGraph

/-- The monomial Cayley graph $\Gamma_\alpha$: the vertices are the elements of
$\mathbb{Z}[\alpha]$, and `u` and `v` are adjacent when $v - u = \pm \alpha^n$ for some `n : ℕ`. -/
def monomialCayleyGraph (α : ℂ) : SimpleGraph (Algebra.adjoin ℤ {α}) :=
  SimpleGraph.fromRel fun u v => ∃ n : ℕ, (v : ℂ) - u = α ^ n ∨ (v : ℂ) - u = -α ^ n

/-- The negation of `eureka_arxiv_2610_09474_monomialcayleygraphs_chromaticnumber_le_three_of_not_isintegral`: settling the problem the other way. -/
theorem _root_.eureka_arxiv_2610_09474_monomialcayleygraphs_chromaticnumber_le_three_of_not_isintegral_false :
    ¬ (∀ (α : ℂ) (hα : ‖α‖ = 1) (halg : IsAlgebraic ℚ α) (hint : ¬ IsIntegral ℤ α), (monomialCayleyGraph α).chromaticNumber ≤ 3) := by
  sorry
