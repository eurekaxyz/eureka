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

/-! Eureka open problem `wiki-multivariablemahlermeasure-boyd-mahler-measure-set-closed-conjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/MultivariableMahlerMeasure.lean` at 5f895c05f41b, theorem `boyd_mahler_measure_set_closed_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Lawton's Multivariable Mahler Limit and Boyd's Range Conjectures

Given a nonzero polynomial $P \in \mathbb{C}[X_0, \dots, X_{n-1}]$, its logarithmic Mahler measure
integrates $\log \|P\|$ across the complex unit $n$-torus $\mathbb{T}^n$:
$$m(P) = \int_{[0, 1]^n}
  \log \|P(e^{2\pi i \theta_0}, \dots, e^{2\pi i \theta_{n-1}})\| \, d\theta.$$
David W. Boyd (1981) conjectured—and Wayne M. Lawton (1983) proved—that $m(P)$ equals the limit of
specialized univariate measures $m(P(t^{r_0}, \dots, t^{r_{n-1}}))$ once the shortest nonzero
integer relation norm $q(r) = \min \{ \max_j |s_j| : s \in \mathbb{Z}^n \setminus \{0\},
\sum_j s_j r_j = 0 \}$ grows unboundedly. Writing $L_n$ for the values $m(P)$ over nonzero
$P \in \mathbb{Z}[X_0, \dots, X_{n-1}]$ and $L_\infty = \bigcup_n L_n$, Boyd conjectured both that
$L_\infty$ is closed in $\mathbb{R}$ (which implies
`LehmerMahlerMeasureProblem.lehmer_mahler_measure_problem`) and that
$L_1 \subsetneq L_2 \subsetneq L_3 \subsetneq \cdots$. Christopher J. Smyth (1981) established
$m(1 + X_0 + X_1 + X_2) = \frac{7}{2\pi^2} \zeta(3)$.

*References:*
- [Wikipedia: Mahler measure](https://en.wikipedia.org/wiki/Mahler_measure)
- D. W. Boyd (1981), Canad. Math. Bull. **24**, no. 4, 453–469, DOI: `10.4153/cmb-1981-069-5`.
- C. J. Smyth (1981), Bull. Austral. Math. Soc. **23**, no. 1, 49–63.
- W. M. Lawton (1983), J. Number Theory **16**, no. 3, 356–362,
  DOI: `10.1016/0022-314X(83)90063-X`.
-/

section

namespace MultivariableMahlerMeasure

open MeasureTheory MvPolynomial

/-- Univariate circle integral
$\int_0^1 \log \|P(e^{2\pi i r_0 t}, \dots, e^{2\pi i r_{n-1} t})\| \, dt$
associated with an exponent tuple $r \in \mathbb{Z}^n$. -/
noncomputable def univariateSpecLogMahler {n : ℕ} (P : MvPolynomial (Fin n) ℂ)
    (r : Fin n → ℤ) : ℝ :=
  ∫ t in Set.Icc (0 : ℝ) 1, Real.log ‖MvPolynomial.eval (torusPoint (fun j ↦ (r j : ℝ) * t)) P‖

/-- Lawton's relation-norm condition $q(r) > B$: every nonzero integer tuple $s \in \mathbb{Z}^n$
satisfying $\sum_j s_j r_j = 0$ has some coordinate with $|s_j| > B$. -/
def HasNoShortRelation {n : ℕ} (B : ℕ) (r : Fin n → ℤ) : Prop :=
  ∀ s : Fin n → ℤ, s ≠ 0 → ∑ j, s j * r j = 0 → ∃ j, (B : ℤ) < |s j|

/-- Boyd's value set $L_n = \{m(P) : P \in \mathbb{Z}[X_0, \dots, X_{n-1}] \setminus \{0\}\}$. -/
def intLogMahlerSet (n : ℕ) : Set ℝ :=
  {m : ℝ | ∃ P : MvPolynomial (Fin n) ℤ,
    P ≠ 0 ∧ m = logMahlerMeasure (MvPolynomial.map (Int.castRingHom ℂ) P)}

/-- **Boyd's Closedness Conjecture** (1981): $L_\infty = \bigcup_{n \in \mathbb{N}} L_n$ (which
equals $\bigcup_{n \ge 1} L_n$ since $L_0 \subseteq L_1$ via constant polynomials) is closed inside
$\mathbb{R}$. This implies `LehmerMahlerMeasureProblem.lehmer_mahler_measure_problem`. -/
theorem _root_.eureka_wiki_multivariablemahlermeasure_boyd_mahler_measure_set_closed_conjecture :
    IsClosed (⋃ n, intLogMahlerSet n) := by
  sorry
