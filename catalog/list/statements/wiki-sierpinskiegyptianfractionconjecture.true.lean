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

/-! Eureka open problem `wiki-sierpinskiegyptianfractionconjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/SierpinskiEgyptianFractionConjecture.lean` at 5f895c05f41b, theorem `sierpinski_egyptian_fraction_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Sierpiński's $5/n$ Egyptian Fraction Conjecture

Analogously to the $4/n$ problem (`Erdos242.erdos_242` in `FormalConjectures.ErdosProblems.«242»`),
Wacław Sierpiński [Si56] conjectured in 1956 that each integer $n \ge 2$ admits positive integers
$x, y, z \ge 1$ satisfying $5 / n = 1 / x + 1 / y + 1 / z$ (see
`Erdos242.erdos_242.variants.schinzel_generalization` for Andrzej Schinzel's asymptotic
generalization to arbitrary numerators). Sieve methods due to William A. Webb [We70] and Robert C.
Vaughan [Va70] establish sublinear upper bounds on the count of unexpandable denominators $n \le N$,
implying natural density zero, yet Sierpiński's conjecture for all $n \ge 2$ remains open.

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Erd%C5%91s%E2%80%93Straus_conjecture#Generalizations)
- [Si56] W. Sierpiński (1956), *Mathesis* **65**, 16–32.
- [We70] W. A. Webb (1970), *Proc. Amer. Math. Soc.* **25**, 578–584.
- [Va70] R. C. Vaughan (1970), *Mathematika* **17**, 193–198.
-/

section

namespace SierpinskiEgyptianFractionConjecture

/-- `HasSierpinskiDecomposition n` holds when $5 / n = 1 / x + 1 / y + 1 / z$ for positive integers
$x, y, z \ge 1$. -/
def HasSierpinskiDecomposition (n : ℕ) : Prop :=
  ∃ x y z : ℕ, 1 ≤ x ∧ 1 ≤ y ∧ 1 ≤ z ∧
    (5 : ℚ) / (n : ℚ) = 1 / (x : ℚ) + 1 / (y : ℚ) + 1 / (z : ℚ)

/-- **Sierpiński's $5 / n$ Conjecture** [Si56]: Each integer $n \ge 2$ admits positive integers
$x, y, z \ge 1$ satisfying $5 / n = 1 / x + 1 / y + 1 / z$. -/
theorem _root_.eureka_wiki_sierpinskiegyptianfractionconjecture {n : ℕ} (hn : 2 ≤ n) :
    HasSierpinskiDecomposition n := by
  sorry
