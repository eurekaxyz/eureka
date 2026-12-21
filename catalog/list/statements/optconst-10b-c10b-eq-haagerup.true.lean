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

/-! Eureka open problem `optconst-10b-c10b-eq-haagerup`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OptimizationConstants/10b.lean` at 5f895c05f41b, theorem `c10b_eq_haagerup`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Tao's Optimization Constant 10b / Complex Grothendieck Constant

*Reference:* [Tao's optimization constant 10b](https://teorth.github.io/optimizationproblems/constants/10b.html)

Formulation from [MathWorld](https://mathworld.wolfram.com/GrothendiecksConstant.html):
Let `m ∈ ℕ` and `A` be a complex `m × m` matrix such that for all complex numbers `s 1,...,s m`
and `t 1,...,t m` satisfying `|s i|, |t j|≤ 1` it holds `|∑ (A i j) * (s i) * (t j)| ≤ 1`.
Let `n ∈ ℕ` and `x 1,...,x m` and `y 1,...,y m` be complex vectors in `ℂ ^ n` with
`‖x i‖, ‖y j‖ ≤ 1`. The complex Grothendieck constant `C10b` is the smallest number independent
of `n` and `m` for which  `|∑ (A i j) * ⟪x i, y j⟫_ℂ| ≤ C10b` for every such matrix `A` and all
such vectors `x i, y j`.

In [Haa87] Haagerup doubted that his upper bound is the exact value of `C10b`
and proposed the smaller candidate `1/(∫_0^(π/2) (cos^2 θ)/√(1+sin^2 θ) dθ) ≈ 1.40458`

Recent progress [HJM26] showed `1.4 < C10b < 1.404898554745441`, though the computational result
is yet to be independently verified. Haagerup's candidate lies in between these bounds.

*Remarks:* Shifting to 0 indexing in this formalization to follow lean conventions.
By zero padding, the square matrix formulation used in this file immediately generalizes to a
rectangular matrix formulation.
The inequality is normalized for matrices where the factor after the constant on the right hand
side is one, captured by the matrix property (see `HasMatrixProperty`).
[Tao's optimization constant 10b] asks for `m` and `n` to be positive integers.
However, them being zero leads to trivial cases, so allowing `m n : ℕ` is an equivalent
formulation, which is used here for simplicity.

## References

- [GFL26] Guo, S., Fang, E. X., Lu, J. An Improved Lower Bound for the Complex Grothendieck
  Constant (2026) arXiv:2609.07000 [math.FA]
- [Gro53] A. Grothendieck, Résumé de la théorie métrique des produits tensoriels topologiques,
  Bol. Soc. Mat. São Paulo 8 (1953), 1-79.
- [Haa87] U. Haagerup, A new upper bound for the complex Grothendieck constant,
  Israel J. Math. 60 (1987), 199–224.
- [HJM26] S. Heilman and C. Jones and G. Malavolta, Sharper Bounds for the Complex Grothendieck Constant, arXiv:2609.25462 [math.FA].
- [Pis12] G. Pisier, Grothendieck’s theorem, past and present,
  Bull. Amer. Math. Soc. 49 (2012), 237-323.
-/

section

namespace Constant10b

open Complex Matrix
open scoped InnerProductSpace

/--
The matrix property that normalizes the Grothendieck inequality. It expresses that the infinity norm of `A` is lesser or equal to one.

Let `m ∈ ℕ` and `A` be a complex `m × m` matrix. Then it has the matrix property iff for all
complex numbers `s 1,...,s m` and `t 1,...,t m` satisfying `|s i|, |t j|≤ 1` it holds
`|∑ (A i j) * (s i) * (t j)| ≤ 1`.
-/
def hasMatrixProperty {m : ℕ} (A : Matrix (Fin m) (Fin m) ℂ) : Prop :=
  ∀ s t : Fin m → ℂ,
    ((∀ i, ‖s i‖ ≤ 1) ∧ (∀ j, ‖t j‖ ≤ 1)) →
      ‖∑ i, ∑ j, A i j * s i * t j‖ ≤ 1

/--
The set of all values `‖∑ i, ∑ j, A i j * ⟪x i, y j⟫_ℂ‖` for arbitrary dimensions, complex `m × m`
matrices `A` with `hasMatrixProperty A` and complex vectors `x 1,...,x m` and `y 1,...,y m` in
`ℂ ^ n` with `‖x i‖, ‖y j‖ ≤ 1`.

The complex Grothendieck constant `C10b` is the supremum of this set.
-/
def grothendieckSet : Set ℝ :=
  {value | ∃ (m n : ℕ) (A : Matrix (Fin m) (Fin m) ℂ)
      (x y : Fin m → EuclideanSpace ℂ (Fin n)),
    hasMatrixProperty A ∧ (∀ i, ‖x i‖ ≤ 1) ∧ (∀ j, ‖y j‖ ≤ 1) ∧
    value = ‖∑ i, ∑ j, A i j * ⟪x i, y j⟫_ℂ‖}

/--
The complex Grothendieck Constant. There exists a unique such
constant, since the supremum is bounded as established in `grothendieck_set_bounded`.
-/
noncomputable def C10b : ℝ := sSup grothendieckSet

/--
Haagerups "sensible candidate" conjectured as complex Grothendieck Constant in [Haa87], defined as
`1/(∫_0^(π/2) (cos^2 θ)/√(1+sin^2 θ) dθ) ≈ 1.40458`
-/
noncomputable def haagerup_c10b_candidate : ℝ :=
  (∫ θ in (0:ℝ)..(Real.pi / 2),
    Real.cos θ ^ 2 / √(1 + Real.sin θ ^ 2))⁻¹

/--
The conjecture that the complex Grothendieck Constant equals `1/(∫_0^(π/2) (cos^2 θ)/√(1+sin^2 θ) dθ) ≈ 1.40458`.

This was proposed as "sensible candidate" by Haagerup in [Haa87].
-/
theorem _root_.eureka_optconst_10b_c10b_eq_haagerup :
    C10b = haagerup_c10b_candidate := by
  sorry
