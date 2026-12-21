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

/-! Eureka open problem `oeis-220272-conjecture-general`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/220272.lean` at 5f895c05f41b, theorem `conjecture.variants.general`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Writing $n = x^2 + y$ with $2xy - 1$ prime

$a(n)$ is the number of ways to write $n = x^2 + y$ with $x, y > 0$ such that $2xy - 1$ is prime.

*References:*
- [A220272](https://oeis.org/A220272)
- Zhi-Wei Sun, *Conjectures involving primes and quadratic forms*,
  [arXiv:1211.1588](https://arxiv.org/abs/1211.1588)
-/

section

namespace OeisA220272

open Filter

/-- The number of ways to write $n = x^2 + y$ with $x, y > 0$ and $2xy - 1$ prime.
Here $x$ ranges over the positive integers with $x^2 < n$, and $y = n - x^2$. -/
def a (n : ℕ) : ℕ :=
  ((Finset.Icc 1 n).filter fun x => x * x < n ∧ (2 * x * (n - x * x) - 1).Prime).card

/--
For each positive integer $m$ and each $r \in \{1, -1\}$, every sufficiently large integer $n$
can be written as $x^2 + y$ with $x, y > 0$ such that $mxy + r$ is prime.
- Zhi-Wei Sun
-/
theorem _root_.eureka_oeis_220272_conjecture_general (m : ℕ) (hm : 0 < m) (r : ℤ) (hr : r = 1 ∨ r = -1) :
    ∀ᶠ n in atTop, ∃ x y : ℕ, 0 < x ∧ 0 < y ∧ x ^ 2 + y = n ∧
      Prime ((m * x * y : ℤ) + r) := by
  sorry
