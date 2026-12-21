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

/-! Eureka open problem `oeis-229969-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/229969.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ways to write $n = x + y + z$ with six linear and quadratic forms prime

Number of ways to write $n = x + y + z$ with $0 < x \le y \le z$ such that all the six numbers
$2x-1, 2y-1, 2z-1, 2xy-1, 2xz-1, 2yz-1$ are prime.

*References:*
- [A229969](https://oeis.org/A229969)
-/

section

namespace OeisA229969

/-- Number of ways to write $n = x + y + z$ with $0 < x \le y \le z$ such that all the six numbers
$2x-1, 2y-1, 2z-1, 2xy-1, 2xz-1, 2yz-1$ are prime. -/
def a (n : ℕ) : ℕ :=
  ∑ x ∈ Finset.Icc 1 (n / 3),
    ∑ y ∈ Finset.Icc x ((n - x) / 2),
      let z := n - x - y
      if (2 * x - 1).Prime ∧ (2 * y - 1).Prime ∧ (2 * z - 1).Prime ∧
         (2 * x * y - 1).Prime ∧ (2 * x * z - 1).Prime ∧ (2 * y * z - 1).Prime
      then 1 else 0

/--
Moreover, any integer $n > 6$ can be written as $x + y + z$ with $x$ among $3, 4, 6, 10, 15$ such
that $2y-1, 2z-1, 2xy-1, 2xz-1, 2yz-1$ are prime.
-/
theorem _root_.eureka_oeis_229969_conjecture_2 (n : ℕ) (hn : n > 6) :
    ∃ x y z : ℕ, 0 < y ∧ 0 < z ∧ x + y + z = n ∧
      x ∈ ({3, 4, 6, 10, 15} : Finset ℕ) ∧
      (2 * y - 1).Prime ∧ (2 * z - 1).Prime ∧
      (2 * x * y - 1).Prime ∧ (2 * x * z - 1).Prime ∧ (2 * y * z - 1).Prime := by
  sorry
