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

/-! Eureka open problem `oeis-262824-conjecture-5`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/262824.lean` at 5f895c05f41b, theorem `conjecture_5`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Sums of a square and three weighted cubes

Number of ordered ways to write $n$ as $w^2 + x^3 + 2y^3 + 3z^3$, where $w, x, y$ and $z$ are
nonnegative integers.

*References:*
- [A262824](https://oeis.org/A262824)
-/

section

namespace OeisA262824

/--
Number of ordered ways to write $n$ as $w^2 + x^3 + 2y^3 + 3z^3$ with nonnegative integers
$w, x, y, z$.
-/
def a (n : ℕ) : ℕ :=
  ∑ w ∈ Finset.range (n + 1),
    ∑ x ∈ Finset.range (n + 1),
      ∑ y ∈ Finset.range (n + 1),
        ∑ z ∈ Finset.range (n + 1),
          if w ^ 2 + x ^ 3 + 2 * y ^ 3 + 3 * z ^ 3 == n then 1 else 0

/--
Conjecture (ii): Every nonnegative integer $n$ can be written as $2w^2 + x^3 + 4y^3 + z^4$
for some nonnegative integers $w, x, y, z$.
-/
theorem _root_.eureka_oeis_262824_conjecture_5 (n : ℕ) :
    ∃ w x y z : ℕ, n = 2 * w ^ 2 + x ^ 3 + 4 * y ^ 3 + z ^ 4 := by
  sorry
