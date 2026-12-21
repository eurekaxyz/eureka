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

/-! Eureka open problem `oeis-95017`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/95017.lean` at 5f895c05f41b, theorem `lesser_twin_in_each_interval`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Lesser twin primes between consecutive powers of two

For $n \ge 1$, count the primes $p$ in $(2^n,2^{n+1}]$ for which $p+2$ is prime.
The larger prime can lie outside the interval, as in the pair $(3,5)$ for $n=1$.

*References:*
- [A095017](https://oeis.org/A095017)
- [A001359](https://oeis.org/A001359)
-/

section

namespace OeisA95017

/-- Count lesser twin primes in $(2^n,2^{n+1}]$. This formula gives $a(0)=0$. -/
def a (n : ℕ) : ℕ :=
  ((Finset.Ioc (2 ^ n) (2 ^ (n + 1))).filter fun p : ℕ => p.Prime ∧ (p + 2).Prime).card

/-- The negation of `eureka_oeis_95017`: settling the problem the other way. -/
theorem _root_.eureka_oeis_95017_false :
    ¬ (∀ n : ℕ, 1 ≤ n → 0 < a n) := by
  sorry
