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

/-! Eureka open problem `oeis-234246-conjecture-6`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/234246.lean` at 5f895c05f41b, theorem `conjecture_6`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of integers $0 < k < n$ such that $k \phi(n - k) + 1$ is a square

Let $\phi$ denote Euler's totient function. The sequence $a(n)$ counts the integers $0 < k < n$
such that $k \phi(n - k) + 1$ is a square.

*References:*
- [A234246](https://oeis.org/A234246)
-/

section

namespace OeisA234246

open ArithmeticFunction
open scoped ArithmeticFunction.sigma

/--
Number of integers $0 < k < n$ such that $k \phi(n - k) + 1$ is a square,
where $\phi$ is Euler's totient function.
-/
def a (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.Ico 1 n,
    let m := k * (n - k).totient + 1
    if ∃ r ≤ m, r * r = m then 1 else 0

/--
Conjecture (iv): If $n > 7$ is not equal to $10$ or $19$, then $(\phi(k) + \phi(n - k)) / 2$
is a triangular number for some $0 < k < n$.
-/
theorem _root_.eureka_oeis_234246_conjecture_6 (n : ℕ) (hn : 7 < n) (hne10 : n ≠ 10) (hne19 : n ≠ 19) :
    ∃ k, 0 < k ∧ k < n ∧ ∃ m : ℕ, k.totient + (n - k).totient = m * (m + 1) := by
  sorry
