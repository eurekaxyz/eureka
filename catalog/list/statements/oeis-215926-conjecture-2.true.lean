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

/-! Eureka open problem `oeis-215926-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/215926.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Smallest deficient multiplier for non-deficiency

For $n \ge 2$, $a(n)$ is the smallest deficient number $k$ such that the product $k \cdot n$ is
non-deficient (i.e., perfect or abundant).

*References:*
- [A215926](https://oeis.org/A215926)
-/

section

namespace OeisA215926

/-- Smallest deficient number $k$ such that $k \cdot n$ is non-deficient (perfect or abundant). -/
noncomputable def a (n : ℕ) : ℕ :=
  sInf {k : ℕ | k.Deficient ∧ ((k * n).Perfect ∨ (k * n).Abundant)}

/-- The smallest prime strictly greater than $2^m$ ([A014210](https://oeis.org/A014210)). -/
noncomputable def nextPrimeTwoPow (m : ℕ) : ℕ :=
  sInf {p : ℕ | 2 ^ m < p ∧ p.Prime}

/--
Conjecture: The first occurrence of $2^m$ happens at [A014210](https://oeis.org/A014210)$(m)$.

We require $m \ge 1$ because for $m = 0$, the first occurrence of $2^0 = 1$ is at $n = 6$, whereas
$\mathrm{A014210}(0) = 2$ gives $a(2) = 3$.
-/
theorem _root_.eureka_oeis_215926_conjecture_2 (m : ℕ) (hm : 1 ≤ m) :
    IsLeast {n : ℕ | 2 ≤ n ∧ a n = 2 ^ m} (nextPrimeTwoPow m) := by
  sorry
