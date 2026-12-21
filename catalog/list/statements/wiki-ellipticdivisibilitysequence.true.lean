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

/-! Eureka open problem `wiki-ellipticdivisibilitysequence`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/EllipticDivisibilitySequence.lean` at 5f895c05f41b, theorem `einsiedler_everest_ward_finite_primes`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Prime values and primitive divisors in elliptic divisibility sequences

Morgan Ward (1948) studied integer divisibility sequences $(W_n)_{n \in \mathbb{Z}}$ satisfying
the elliptic recurrence $W_{m+n} W_{m-n} W_1^2 = W_{m+1} W_{m-1} W_n^2 - W_{n+1} W_{n-1} W_m^2$.
A normalized sequence ($W_1 = 1$) is *nonsingular* when its discriminant is nonzero—equivalently,
by Ward's representation theorem, when $(W_n)$ evaluates the division polynomials $\psi_n(x, y)$
at a rational point on an elliptic curve $E / \mathbb{Q}$ ($\Delta_E \ne 0$). In Ward's and
Einsiedler–Everest–Ward's (§2) terminology, an elliptic divisibility sequence is *proper* when
$W_0 = 0$, $W_1 = 1$, and $W_2 W_3 \ne 0$; for a normalized nonsingular sequence, non-periodicity
($W_n \ne 0$ for all $n \ne 0$, corresponding to a non-torsion rational point) automatically
ensures properness and positive quadratic logarithmic growth. Joseph H. Silverman (1988) proved
that all sufficiently large terms of a non-periodic nonsingular sequence admit primitive prime
divisors, while Manfred Einsiedler, Graham Everest, and Thomas Ward (2001) conjectured that
$|W_n|$ is prime for only finitely many indices $n \ge 1$.

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Elliptic_divisibility_sequence)
- M. Ward, *Memoir on elliptic divisibility sequences*, Amer. J. Math. **70** (1948), 31–74.
- J. H. Silverman, *Wieferich's criterion and the $abc$-conjecture*, J. Number Theory **30**
  (1988), no. 2, 226–237.
- M. Einsiedler, G. Everest, and T. Ward, *Primes in elliptic divisibility sequences*, LMS J.
  Comput. Math. **4** (2001), 1–13.
-/

section

namespace EllipticDivisibilitySequence

/-- `W : ℤ → ℤ` is a normalized nonsingular elliptic divisibility sequence: it satisfies
`IsEllipticDvdSequence W` with `W 1 = 1` and evaluates the division polynomials `E.ψ n` at an
affine rational point on a nonsingular curve `E : WeierstrassCurve ℚ` (`E.Δ ≠ 0`). -/
def IsNonsingularEDS (W : ℤ → ℤ) : Prop :=
  IsEllipticDvdSequence W ∧
  W 1 = 1 ∧
  ∃ (E : WeierstrassCurve ℚ) (x y : ℚ),
    E.Δ ≠ 0 ∧ E.toAffine.Equation x y ∧
    ∀ n : ℤ, (W n : ℚ) = (E.ψ n).evalEval x y

/-- Einsiedler–Everest–Ward Conjecture (2001): every non-periodic (`∀ n ≠ 0, W n ≠ 0`) normalized
nonsingular elliptic divisibility sequence takes prime values $|W_n|$ at finitely many indices
$n \ge 1$. (Einsiedler–Everest–Ward, eq. (10), p. 5 also study sequences obtained by dividing out
bad-reduction factors, which need not satisfy the elliptic divisibility recurrence.) -/
theorem _root_.eureka_wiki_ellipticdivisibilitysequence :
    ∀ W : ℤ → ℤ,
      IsNonsingularEDS W →
      (∀ n : ℤ, n ≠ 0 → W n ≠ 0) →
      {n : ℕ | 1 ≤ n ∧ (W n).natAbs.Prime}.Finite := by
  sorry
