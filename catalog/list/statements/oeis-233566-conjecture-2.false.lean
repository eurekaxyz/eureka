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

/-! Eureka open problem `oeis-233566-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/233566.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of primes $p < n$ such that $p \phi(n - p) - 1$ is also prime

Let $\phi$ denote Euler's totient function. The sequence $a(n)$ counts the primes $p < n$ such
that $p \phi(n - p) - 1$ is also prime.

*References:*
- [A233566](https://oeis.org/A233566)
-/

section

namespace OeisA233566

/--
Number of primes $p < n$ such that $p \phi(n - p) - 1$ is also prime,
where $\phi$ is Euler's totient function.
-/
def a (n : ℕ) : ℕ :=
  Finset.card <| Finset.filter (fun p =>
    p.Prime ∧ Nat.Prime (p * (n - p).totient - 1)
  ) (Finset.range n)

/-- The negation of `eureka_oeis_233566_conjecture_2`: settling the problem the other way. -/
theorem _root_.eureka_oeis_233566_conjecture_2_false :
    ¬ (∀ (n : ℕ) (hn : 2 < n), ∃ p < n, p.Prime ∧ Nat.Prime (p ^ 2 * (n - p).totient - 1)) := by
  sorry
