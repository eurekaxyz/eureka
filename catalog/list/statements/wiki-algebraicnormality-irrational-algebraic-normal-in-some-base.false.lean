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

/-! Eureka open problem `wiki-algebraicnormality-irrational-algebraic-normal-in-some-base`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/AlgebraicNormality.lean` at 5f895c05f41b, theorem `irrational_algebraic_normal_in_some_base`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Normality of Irrational Algebraic Numbers

It is unknown whether every irrational algebraic real number is normal in any integer base.
Here a real number is *normal in base* $b$ if, for every $k \ge 1$, every string of $k$ digits
appears in its base-$b$ expansion with asymptotic frequency $1/b^k$.
The stronger conjecture that every irrational algebraic real number is absolutely normal is stated
separately: normality in one base and normality in every base are not equivalent definitions.

In a 1950 note on the decimal digits of $\sqrt{2}$, Borel [Bor50] conjectured that every
irrational algebraic number is normal in every base. This was the first publication to address
the expansion of an irrational algebraic number [AB07].

For the characterisation of normality by uniform distribution modulo $1$, see
`FormalConjectures/Books/BugeaudDistributionModuloOne/NormalAndRich.lean`.

*References:*
- [Wikipedia: Normal number](https://en.wikipedia.org/wiki/Normal_number)
- [Bor50] Borel, Émile. "Sur les chiffres décimaux de $\sqrt{2}$ et divers problèmes de
  probabilités en chaîne." C. R. Acad. Sci. Paris 230 (1950): 591-593.
- [AB07] Adamczewski, Boris, and Yann Bugeaud. "On the complexity of algebraic numbers I.
  Expansions in integer bases." Annals of Mathematics 165.2 (2007): 547-565.
- [BC01] Bailey, David H., and Richard E. Crandall. "On the random character of fundamental constant
  expansions." Experimental Mathematics 10.2 (2001): 175-190.
  https://projecteuclid.org/journals/experimental-mathematics/volume-10/issue-2/On-the-random-character-of-fundamental-constant-expansions/em/999188630.full
-/

section

open NormalNumber

namespace AlgebraicNormality

/-- A real number is irrational algebraic if it is algebraic over `ℚ` but not rational. -/
def IsIrrationalAlgebraic (x : ℝ) : Prop :=
  IsAlgebraic ℚ x ∧ Irrational x

/-- The negation of `eureka_wiki_algebraicnormality_irrational_algebraic_normal_in_some_base`: settling the problem the other way. -/
theorem _root_.eureka_wiki_algebraicnormality_irrational_algebraic_normal_in_some_base_false :
    ¬ (∀ x : ℝ, IsIrrationalAlgebraic x → ∃ b : ℕ, 2 ≤ b ∧ IsNormalInBase b x) := by
  sorry
