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

/-! Eureka open problem `paper-partitionparity-ono-polynomial`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Paper/PartitionParity.lean` at 5f895c05f41b, theorem `ono.polynomial`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Parities of partition numbers

There are several conjectures on parities of partition numbers. The most famous conjecture is the
Parkin-Shanks conjecture, which states that the natural density of `n` where the partition number
`p(n)` is even (resp. odd) exists and equals `1/2`.

There are several related (weaker) results toward the conjecture. Kolberg showed that `p(n)` takes
each parity infinitely often. Subbarao conjectured that every arithmetic progression `r (mod t)`
contains infinitely many `n` with `p(n)` even and infinitely many `n` with `p(n)` odd; the even
case was proved by Ono and the odd case by Radu. Quantitative lower bounds for the number of
`n ≤ X` with `p(n)` even (resp. odd) have also been studied. The best known bounds are
`≫ √X log log X` for even values (Bellaïche–Nicolas) and `≫ √X` for odd values (Zheng, in an
appendix to Ono–Swaminathan). Ono–Swaminathan also proved that both parities occur infinitely often
along the quadratic progressions `(D m² + 1) / 24`, and Ono conjectured the same for every nonconstant
integer-valued polynomial that is eventually positive.

*References:*
* [On the distribution of parity in the partition function](https://www.jstor.org/stable/2003251),
  T. R. Parkin, D. Shanks, Math. Comp. 21 (1967), 466–480.
* [Note on the parity of the partition function](https://doi.org/10.7146/math.scand.a-10584),
  O. Kolberg, Math. Scand. 7 (1959), 377–378.
* Some remarks on the partition function, M. V. Subbarao, Amer. Math. Monthly 73 (1966), 851–854.
* [Parity of the partition function in arithmetic progressions](https://doi.org/10.1515/crll.1996.472.1),
  K. Ono, J. Reine Angew. Math. 472 (1996), 1–16.
* [Distribution of parity of the partition function in arithmetic progressions](https://doi.org/10.1016/S0019-3577(99)80014-7),
  S. Ahlgren, Indag. Math. (N.S.) 10 (1999), 173–181.
* [Parity of the partition function](https://doi.org/10.1016/j.aim.2010.02.023), K. Ono,
  Adv. Math. 225 (2010), 349–366.
* [A proof of Subbarao's conjecture](https://doi.org/10.1515/CRELLE.2011.165), C.-S. Radu,
  J. Reine Angew. Math. 672 (2012), 161–175.
* [Parité des coefficients de formes modulaires](https://doi.org/10.1007/s11139-014-9645-9),
  J. Bellaïche, J.-L. Nicolas, Ramanujan J. 40 (2016), 1–44.
* [Nonzero coefficients of half-integral weight modular forms mod ℓ](https://arxiv.org/abs/1704.07440),
  J. Bellaïche, B. Green, K. Soundararajan, Res. Math. Sci. 5 (2018), Paper No. 6.
* [Parity of the partition function in quadratic progressions](https://arxiv.org/abs/2509.09553)
  (with an appendix by Q.-Y. Zheng), K. Ono, A. Swaminathan, arXiv:2509.09553.
* [Cox] D. A. Cox, Primes of the Form $x^2 + ny^2$, 2nd ed., Wiley, 2013.
-/

section

namespace PartitionParity

open Nat Real Filter Topology Asymptotics Polynomial

/-- `[a, b, c]` is a reduced primitive positive-definite binary quadratic form of discriminant
`-D`: `b² - 4ac = -D`, `|b| ≤ a ≤ c`, `gcd(a, b, c) = 1`, and `b ≥ 0` if `|b| = a` or `a = c`. -/
def IsReducedForm (D : ℕ) (a b c : ℤ) : Prop :=
  b ^ 2 - 4 * a * c = -D ∧ |b| ≤ a ∧ a ≤ c ∧ Int.gcd (Int.gcd a b) c = 1 ∧
    (|b| = a ∨ a = c → 0 ≤ b)

/-- Ono's conjecture, as stated in Section 1 of Ono–Swaminathan: if `g` is a nonconstant
integer-valued polynomial that is eventually positive, then `p(g(n))` is even for infinitely many
`n` and odd for infinitely many `n`. -/
theorem _root_.eureka_paper_partitionparity_ono_polynomial (g : ℚ[X]) (hg : 0 < g.natDegree) (hint : ∀ n : ℕ, ∃ k : ℤ, g.eval (n : ℚ) = k) (hpos : ∀ᶠ n : ℕ in atTop, 0 < g.eval (n : ℚ)) :
    {n : ℕ | Even (partitionNumber ⌊g.eval (n : ℚ)⌋₊)}.Infinite ∧
    {n : ℕ | Odd (partitionNumber ⌊g.eval (n : ℚ)⌋₊)}.Infinite := by
  sorry
