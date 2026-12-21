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

/-! Eureka open problem `oeis-234246-conjecture-4`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/234246.lean` at 5f895c05f41b, theorem `conjecture_4`: the other theorems of the file and the project's own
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
Conjecture (ii): If $n > 60$, then $\sigma(k) + \phi(n - k)$ is a square for some $0 < k < n$,
where $\sigma(k)$ is the sum of all positive divisors of $k$.
-/
theorem _root_.eureka_oeis_234246_conjecture_4 (n : ℕ) (hn : 60 < n) :
    ∃ k, 0 < k ∧ k < n ∧ IsSquare (σ 1 k + (n - k).totient) := by
  sorry
