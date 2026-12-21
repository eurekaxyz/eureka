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

/-! Eureka open problem `green-56-fixed-prime`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/GreensOpenProblems/56.lean` at 5f895c05f41b, theorem `green_56.variants.fixed_prime`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Ben Green's Open Problem 56

*References:*
- [Gr24] [Green, Ben. "100 open problems." (2024).](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.56)
- [GGMT25] W. T. Gowers, B. Green, F. Manners and T. Tao, *On a conjecture of Marton*.
  Ann. of Math. (2) 201 (2025), no. 2, 515-549. [arXiv:2311.05762](https://arxiv.org/abs/2311.05762)
- [GGMT24] W. T. Gowers, B. Green, F. Manners and T. Tao, *Marton's Conjecture in abelian groups
  with bounded torsion*. [arXiv:2404.02244](https://arxiv.org/abs/2404.02244) (2024).
- [GT10] B. Green and T. Tao, *An equivalence between inverse sumset theorems and inverse
  conjectures for the $U^3$ norm*. Math. Proc. Cambridge Philos. Soc. 149 (2010), no. 1, 1-19.
  [arXiv:0906.3100](https://arxiv.org/abs/0906.3100)
-/

section

namespace Green56

/--
`iterDeriv k h f` is the iterated multiplicative derivative
$\Delta_{h_1} \Delta_{h_2} \cdots \Delta_{h_k} f$ of $f : G \to \mathbb{C}$, where
$\Delta_h f(x) = f(x) \overline{f(x + h)}$ (`multiplicativeDerivative`) and `h : Fin k → G`.
The derivatives commute, so the order of the steps is immaterial.
-/
noncomputable def iterDeriv {G : Type*} [AddCommGroup G] :
    (k : ℕ) → (Fin k → G) → (G → ℂ) → (G → ℂ)
  | 0, _, f => f
  | k + 1, h, f => multiplicativeDerivative (h 0) (iterDeriv k (Fin.tail h) f)

/--
`gowersNormPow k f` is $\lVert f \rVert_{U^k}^{2^k}$ for $f : G \to \mathbb{C}$ on a finite
abelian group $G$, namely
$\mathbb{E}_{x, h_1, \dots, h_k \in G} \Delta_{h_1} \cdots \Delta_{h_k} f(x)$
(the real part of this average, which is a non-negative real number). We work with the
$2^k$-th power so that no roots are needed: $\lVert f \rVert_{U^k} \ge \delta$ for
$\delta \ge 0$ is the same as `δ ^ 2 ^ k ≤ gowersNormPow k f`.
-/
noncomputable def gowersNormPow {G : Type*} [AddCommGroup G] [Fintype G] (k : ℕ) (f : G → ℂ) :
    ℝ :=
  (((Fintype.card G : ℂ) ^ (k + 1))⁻¹ * ∑ x : G, ∑ h : Fin k → G, iterDeriv k h f x).re

/--
`phaseCorrelation p n f ψ` is $\left|\mathbb{E}_{x \in \mathbb{F}_p^n} f(x) e(-\psi(x)/p)\right|$
for a polynomial $\psi \in \mathbb{F}_p[x_1, \dots, x_n]$ evaluated at $x$, where
$e(t/p) = \exp(2 \pi i t / p)$ (`ZMod.stdAddChar`).
-/
noncomputable def phaseCorrelation (p n : ℕ) [Fact p.Prime] (f : 𝔽 p n → ℂ)
    (ψ : MvPolynomial (Fin n) (ZMod p)) : ℝ :=
  ‖(1 / (p ^ n : ℂ)) * ∑ x : 𝔽 p n, f x * ZMod.stdAddChar (-(MvPolynomial.eval x ψ))‖

/--
The Polynomial Gowers Inverse Conjecture for a fixed prime $p$, in which the exponent may also
depend on $p$, for $s \ge 3$ (for $s = 2$ this form is known, see below). It is weaker than
`green_56`, where the exponent depends on $s$ only.

This reading is supported by the source. For the equivalence of the case $s = 2$ with Marton's
conjecture, [Gr24] cites [GT10] (and, independently, Lovett), and the remark after Theorem 1.12 of
[GT10] says that "a similar result would hold over $\mathbb{F}_p$, for any fixed prime $p$, though
the exponents obtained would depend on $p$". The 2023 update of [Gr24] counts the bounds that
follow from [GGMT25] and [GGMT24] as polynomially effective bounds for the case $s = 2$; in
[GGMT24] the exponent is $O(p^3)$.

[Gr24, Problem 56] reports quantitative (but not polynomial) bounds for $s \ge 3$ from
Gowers–Milićević and quasipolynomial bounds for $s = 3$ from Milićević.
-/
theorem _root_.eureka_green_56_fixed_prime :
    ∀ s : ℕ, 3 ≤ s → ∀ (p : ℕ) [Fact p.Prime], s < p → ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
      ∀ (n : ℕ) (f : 𝔽 p n → ℂ), (∀ x, ‖f x‖ ≤ 1) →
        ∀ δ : ℝ, 0 < δ → δ ≤ 1 → δ ^ 2 ^ (s + 1) ≤ gowersNormPow (s + 1) f →
          ∃ ψ : MvPolynomial (Fin n) (ZMod p), ψ.totalDegree ≤ s ∧
            c * δ ^ C ≤ phaseCorrelation p n f ψ := by
  sorry
