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

/-! Eureka open problem `oeis-134876`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/134876.lean` at 5f895c05f41b, theorem `proth_prime_count_asymptotic`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of Proth primes with a fixed exponent

For a positive integer $n$, count the odd integers $k < 2^n$ for which $k2^n+1$ is prime.
These counts form OEIS A134876.

*References:*
- [A134876](https://oeis.org/A134876)
-/

section

namespace OeisA134876

/-- The number of odd $k < 2^n$ such that $k2^n+1$ is prime. -/
def a (n : ℕ) : ℕ :=
  ((Finset.range (2 ^ n)).filter fun k => k % 2 = 1 ∧ (k * 2 ^ n + 1).Prime).card

/--
"Conjecture: $a(n) \sim C \cdot 2^n / n$, where $C = 1/(2 \log 2) = 0.7213475\ldots$"
-/
theorem _root_.eureka_oeis_134876 :
    Filter.Tendsto (fun n : ℕ =>
      (a n : ℝ) / ((2 : ℝ) ^ n / (2 * Real.log 2 * (n : ℝ))))
      Filter.atTop (nhds 1) := by
  sorry
