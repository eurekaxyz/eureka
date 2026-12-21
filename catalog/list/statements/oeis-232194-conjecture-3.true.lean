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

/-! Eureka open problem `oeis-232194-conjecture-3`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/232194.lean` at 5f895c05f41b, theorem `conjecture_3`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ways to write $n = x + y$ with $nx + y$ and $ny - x$ both prime

Number of ways to write $n = x + y$ ($x, y > 0$) with $nx + y$ and $ny - x$ both prime.

*References:*
- [A232194](https://oeis.org/A232194)
-/

section

namespace OeisA232194

/-- Number of ways to write $n = x + y$ ($x, y > 0$) with $nx + y$ and $ny - x$ both prime. -/
def a (n : ℕ) : ℕ :=
  ∑ x ∈ Finset.Ico 1 n,
    let y := n - x
    if (n * x + y).Prime ∧ (n * y - x).Prime then 1 else 0

/--
Conjecture (ii): Any positive integer $n$ not among $1, 30, 54$ can be written as $x + y$
($x, y > 0$) with $nx + y$ and $ny + x$ both prime.
-/
theorem _root_.eureka_oeis_232194_conjecture_3 (n : ℕ) (hn : n > 0) (hne : n ∉ ({1, 30, 54} : Finset ℕ)) :
    ∃ x y : ℕ, 0 < x ∧ 0 < y ∧ x + y = n ∧
      (n * x + y).Prime ∧ (n * y + x).Prime := by
  sorry
