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

/-! Eureka open problem `oeis-233544-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/233544.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Representations $n = k^2 + m$ ($0 < k^2 \le m$) with $\sigma(k^2) + \phi(m)$ prime

Let $\sigma$ denote the sum-of-divisors function and $\phi$ denote Euler's totient function.
The sequence $a(n)$ counts the representations $n = k^2 + m$ ($0 < k^2 \le m$) such that
$\sigma(k^2) + \phi(m)$ is prime.

*References:*
- [A233544](https://oeis.org/A233544)
-/

section

namespace OeisA233544

open ArithmeticFunction
open scoped ArithmeticFunction.sigma

/--
Number of ways to write $n = k^2 + m$ with $k > 0$ and $m \ge k^2$ such that
$\sigma(k^2) + \phi(m)$ is prime, where $\sigma(k^2)$ is the sum of all positive divisors of $k^2$,
and $\phi$ is Euler's totient function.
-/
def a (n : ℕ) : ℕ :=
  ∑ k ∈ (Finset.Icc 1 n).filter (fun k => 2 * k ^ 2 ≤ n),
    let m := n - k ^ 2
    if Nat.Prime (σ 1 (k ^ 2) + m.totient) then 1 else 0

/--
Conjecture (ii): Any integer $n > 1$ can be written as $k + m$ with $k > 0$ and $m > 0$
such that $\sigma(k)^2 + \phi(m)$ is prime.
- _Zhi-Wei Sun_
-/
theorem _root_.eureka_oeis_233544_conjecture_2 (n : ℕ) (hn : 1 < n) :
    ∃ k m : ℕ, 0 < k ∧ 0 < m ∧ n = k + m ∧ Nat.Prime (σ 1 k ^ 2 + m.totient) := by
  sorry
