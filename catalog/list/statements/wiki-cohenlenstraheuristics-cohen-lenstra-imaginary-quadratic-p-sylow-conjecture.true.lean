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

/-! Eureka open problem `wiki-cohenlenstraheuristics-cohen-lenstra-imaginary-quadratic-p-sylow-conjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/CohenLenstraHeuristics.lean` at 5f895c05f41b, theorem `cohen_lenstra_imaginary_quadratic_p_sylow_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Cohen–Lenstra Heuristics for Quadratic Class Groups

Henri Cohen and Hendrik W. Lenstra Jr. [CL84, Co93] formulated probabilistic heuristics for the
odd part of the ideal class group $\operatorname{Cl}(\mathcal{O}_{\mathbb{Q}(\sqrt{d})})$ as
$\mathbb{Q}(\sqrt{d})$ varies over imaginary ($d < 0$) or real ($d > 0$) quadratic fields ordered
by absolute fundamental discriminant $|D(d)|$.

For an odd prime $p$ and a finite abelian $p$-group $G$, the heuristic at unit rank $u$ ($u = 0$
when $d < 0$, $u = 1$ when $d > 0$) predicts that the proportion of quadratic fields whose
$p$-Sylow class-group subgroup is isomorphic to $G$ converges to
$$w_{p, u}(G) =
  \frac{\prod_{k=1}^\infty \left(1 - p^{-(k + u)}\right)}{|G|^u \cdot |\operatorname{Aut}(G)|}.$$
The cited Wikipedia section mentions only that these heuristics exist and quotes their $\approx
75.45\%$ class-number-$1$ prediction for prime-radicand real quadratic fields; the explicit odd
$p$-part formulas formalized below come from [CL84] and [Co93, §5.10].

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Class_number_problem#Real_quadratic_fields)
- [CL84] H. Cohen and H. W. Lenstra Jr. (1984), Lecture Notes in Math. **1068**, Springer, 33–62.
- [Co93] H. Cohen (1993), Grad. Texts in Math. **138**, Springer, §5.10.
-/

section

namespace CohenLenstraHeuristics

open NumberField
open scoped NumberField

open scoped Classical in
/-- Negative squarefree radicands $d < 0$ with $|D(d)| \le X$. -/
noncomputable def imagQuadRadicandsUpTo (X : ℕ) : Finset ℤ :=
  (Finset.Icc (-(X : ℤ)) (-1)).filter (fun d => Squarefree d ∧ (quadFundDisc d).natAbs ≤ X)

open scoped Classical in
/-- Positive squarefree radicands $d \ge 2$ with $D(d) \le X$. -/
noncomputable def realQuadRadicandsUpTo (X : ℕ) : Finset ℤ :=
  (Finset.Icc 2 (X : ℤ)).filter (fun d => Squarefree d ∧ (quadFundDisc d).natAbs ≤ X)

/-- Predicate that $d \ne 1$ is squarefree and the $p$-Sylow subgroup of
$\operatorname{Cl}(\mathcal{O}_{\mathbb{Q}(\sqrt{d})})$ is isomorphic to $G$. -/
def HasQuadPSylowIso (p : ℕ) (G : Type*) [CommGroup G] (d : ℤ) : Prop :=
  ∃ (hsf : Squarefree d) (hne : d ≠ 1),
    letI : Fact (Squarefree d) := ⟨hsf⟩
    letI : Fact (d ≠ 1) := ⟨hne⟩
    ∃ P : Sylow p (ClassGroup (𝓞 (QuadraticAlgebra ℚ d 0))), Nonempty (P ≃* G)

/-- Cohen–Lenstra $p$-Sylow probability weight
$w_{p, u}(G) = \frac{\prod_{k=1}^\infty (1 - p^{-(k+u)})}{|G|^u \cdot |\operatorname{Aut}(G)|}$
at unit rank $u$ ($u = 0$ in the imaginary case, $u = 1$ in the real case). -/
noncomputable def cohenLenstraWeight (p u : ℕ) (G : Type*) [CommGroup G] [Finite G] : ℝ :=
  (∏' k : ℕ, (1 - (p : ℝ) ^ (-((k + u + 1 : ℕ) : ℤ)))) /
    (((Nat.card G) ^ u * Nat.card (G ≃* G) : ℕ) : ℝ)

open scoped Classical in
/-- **Cohen–Lenstra Heuristic (Imaginary Quadratic Case, $u = 0$)** [CL84; Co93, §5.10]: given an
odd prime $p$ and finite abelian $p$-group $G$, the fraction of imaginary quadratic discriminants
$|D(d)| \le X$ whose $p$-Sylow class-group subgroup is isomorphic to $G$ tends to
`cohenLenstraWeight p 0 G`. (Wikipedia notes only the existence of the heuristics and their
$\approx 75.45\%$ real-quadratic prediction; this odd-$p$-part formula comes from [CL84] and
[Co93, §5.10].) -/
theorem _root_.eureka_wiki_cohenlenstraheuristics_cohen_lenstra_imaginary_quadratic_p_sylow_conjecture (p : ℕ) [Fact p.Prime] (hp : p ≠ 2) (G : Type*) [CommGroup G] [Fintype G] (hG : IsPGroup p G) :
    Filter.Tendsto
      (fun X : ℕ =>
        (((imagQuadRadicandsUpTo X).filter (HasQuadPSylowIso p G)).card : ℝ) /
          ((imagQuadRadicandsUpTo X).card : ℝ))
      Filter.atTop (nhds (cohenLenstraWeight p 0 G)) := by
  sorry
