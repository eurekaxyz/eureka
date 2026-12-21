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

/-! Eureka open problem `oeis-400895`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/400895.lean` at 5f895c05f41b, theorem `gupta_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Odd primes giving a nonprime difference and a prime difference

For each $n \ge 2$, the sequence counts the odd primes $p < 2n$ for which $2n-p$ is
nonprime and $4n-p$ is prime. In particular, $2n-p$ may equal $1$.

*References:*
- [A400895](https://oeis.org/A400895)
-/

section

namespace OeisA400895

/-- The odd primes below $2n$ that satisfy both conditions on the differences. -/
def witnesses (n : ℕ) : Finset ℕ :=
  (Nat.primesBelow (2 * n)).filter fun p =>
    p % 2 = 1 ∧ ¬ (2 * n - p).Prime ∧ (4 * n - p).Prime

/-- The number of such primes, extended by $a(0) = a(1) = 0$. -/
def a (n : ℕ) : ℕ := (witnesses n).card

/--
"Conjecture: a(n) > 0 for all n > 12 (i.e., for every even integer m > 24, there exists at least
one odd prime p < m such that m - p is not prime and 2m - p is prime)."
-/
theorem _root_.eureka_oeis_400895 (n : ℕ) (hn : 12 < n) :
    0 < a n := by
  sorry
