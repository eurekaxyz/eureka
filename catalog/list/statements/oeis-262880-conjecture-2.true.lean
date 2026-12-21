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

/-! Eureka open problem `oeis-262880-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/262880.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Sums of a triangular number and three weighted cubes

Number of ordered ways to write $n$ as $\frac{w(w+1)}{2} + x^3 + y^3 + 2z^3$ with $w > 0$,
$0 \le x \le y$, and $z \ge 0$.

*References:*
- [A262880](https://oeis.org/A262880)
-/

section

namespace OeisA262880

/--
Number of ordered ways to write $n$ as $\frac{w(w+1)}{2} + x^3 + y^3 + 2z^3$ with $w > 0$,
$0 \le x \le y$, and $z \ge 0$.
-/
def a (n : ℕ) : ℕ :=
  ∑ w ∈ Finset.Ico 1 (n + 1),
    ∑ x ∈ Finset.range (n + 1),
      ∑ y ∈ Finset.Ico x (n + 1),
        ∑ z ∈ Finset.range (n + 1),
          if Nat.triangular w + x ^ 3 + y ^ 3 + 2 * z ^ 3 == n then 1 else 0

/-- The set of coefficient pairs $(b, c)$ for part (i) of the conjecture. -/
def pairs1 : Finset (ℕ × ℕ) :=
  {(1, 2), (1, 3), (1, 4), (1, 6),
   (2, 2), (2, 3), (2, 4), (2, 5), (2, 6), (2, 7), (2, 20), (2, 21), (2, 34),
   (3, 3), (3, 4), (3, 5), (3, 6),
   (4, 10)}

/-- The set of coefficient pairs $(b, c)$ for part (ii) of the conjecture. -/
def pairs2 : Finset (ℕ × ℕ) :=
  {(3, 4), (3, 6), (4, 8)}

/--
Conjecture (ii): For $(b, c) \in \{(3,4), (3,6), (4,8)\}$, every nonnegative integer $n$ is of
the form $\frac{w(w+1)}{2} + 2x^3 + by^3 + cz^3$ for some nonnegative integers $w, x, y, z$.
-/
theorem _root_.eureka_oeis_262880_conjecture_2 (p : ℕ × ℕ) (hp : p ∈ pairs2) (n : ℕ) :
    ∃ w x y z : ℕ, n = Nat.triangular w + 2 * x ^ 3 + p.1 * y ^ 3 + p.2 * z ^ 3 := by
  sorry
