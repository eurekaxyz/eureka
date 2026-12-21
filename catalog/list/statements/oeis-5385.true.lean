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

/-! Eureka open problem `oeis-5385`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/5385.lean` at 5f895c05f41b, theorem `safe_prime_between`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Safe primes

A safe prime is a prime $p$ for which $(p-1)/2$ is also prime. The sequence lists these
primes in increasing order.

*References:*
- [A005385](https://oeis.org/A005385)
-/

section

namespace OeisA5385

/-- Both $p$ and $(p-1)/2$ are prime. -/
def A (p : ℕ) : Prop := p.Prime ∧ ((p - 1) / 2).Prime

/--
"Conjecture: there is a strengthening of the Bertrand postulate for n >= 24: the interval
(n, 2*n) contains a safe prime."
- Vladimir Shevelev, Jul 06 2015
-/
theorem _root_.eureka_oeis_5385 :
    ∀ n : ℕ, 24 ≤ n → ∃ p, n < p ∧ p < 2 * n ∧ A p := by
  sorry
