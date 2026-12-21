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

/-! Eureka open problem `oeis-224748`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/224748.lean` at 5f895c05f41b, theorem `kamenetsky_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Prime values of $p_n + q - 1$ for smaller primes $q$

Let $p_n$ be the $n$th prime, with $p_1 = 2$. The sequence counts the primes of the form
$p_n + q - 1$ as $q$ ranges over the primes strictly below $p_n$.

*References:*
- [A224748](https://oeis.org/A224748)
- [A000040](https://oeis.org/A000040)
-/

section

namespace OeisA224748

/-- The prime values of $p + q - 1$ as $q$ ranges over primes less than $p$. -/
def primeValues (p : ℕ) : Finset ℕ :=
  ((Nat.primesBelow p).image fun q => p + q - 1).filter Nat.Prime

/-- The number of prime values at the $n$th prime, extended by $a(0) = 0$. -/
noncomputable def a : ℕ → ℕ
  | 0 => 0
  | n + 1 => (primeValues (Nat.nth Nat.Prime n)).card

/-- The negation of `eureka_oeis_224748`: settling the problem the other way. -/
theorem _root_.eureka_oeis_224748_false :
    ¬ (∀ (n : ℕ) (hn : 2 < n), 0 < a n) := by
  sorry
