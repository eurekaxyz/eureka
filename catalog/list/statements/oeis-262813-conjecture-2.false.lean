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

/-! Eureka open problem `oeis-262813-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/262813.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Sums of a cube, a square, and a positive triangular number

Number of ordered ways to write $n$ as $x^3 + y^2 + \frac{z(z+1)}{2}$ with $x \ge 0$, $y \ge 0$,
and $z > 0$.

*References:*
- [A262813](https://oeis.org/A262813)
-/

section

namespace OeisA262813

/--
Number of ordered ways to write $n$ as $x^3 + y^2 + \frac{z(z+1)}{2}$ with $x \ge 0$, $y \ge 0$,
and $z > 0$.
-/
def a (n : ℕ) : ℕ :=
  ∑ x ∈ Finset.range (n + 1),
    ∑ y ∈ Finset.range (n + 1),
      ∑ z ∈ Finset.Ico 1 (n + 1),
        if x ^ 3 + y ^ 2 + Nat.triangular z == n then 1 else 0

/-- The set of exceptional positive integers $n$ for which $a(n) = 1$. -/
def singletons : Finset ℕ :=
  {1, 9, 21, 35, 98, 152, 306}

/-- The negation of `eureka_oeis_262813_conjecture_2`: settling the problem the other way. -/
theorem _root_.eureka_oeis_262813_conjecture_2_false :
    ¬ (∀ (n : ℕ) (hn : 0 < n), a n = 1 ↔ n ∈ singletons) := by
  sorry
