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

/-! Eureka open problem `oeis-219023-conjecture-4`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/219023.lean` at 5f895c05f41b, theorem `conjecture_4`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Primes $p < n$ with $n^2 - n + p$ and $n^2 + n - p$ prime

For $n \ge 1$, $a(n)$ is the number of primes $p < n$ such that $n^2 - n + p$ and $n^2 + n - p$
are both prime.

*References:*
- [A219023](https://oeis.org/A219023)
-/

section

namespace OeisA219023

/-- $a(n)$ is the number of primes $p < n$ such that $n^2 - n + p$ and $n^2 + n - p$
are both prime. -/
def a (n : ℕ) : ℕ :=
  ∑ p ∈ (Finset.range n).filter Nat.Prime,
    if Nat.Prime (n ^ 2 - n + p) ∧ Nat.Prime (n ^ 2 + n - p) then 1 else 0

/--
Conjecture: For $n > 4517$, there is a prime $p \in (n, 2n)$
such that both $n^2 - n - p$ and $n^2 + n + p$ are prime.
- _Zhi-Wei Sun_
-/
theorem _root_.eureka_oeis_219023_conjecture_4 (n : ℕ) (hn : 4517 < n) :
    ∃ p : ℕ, p.Prime ∧ n < p ∧ p < 2 * n ∧
      Nat.Prime (n ^ 2 - n - p) ∧ Nat.Prime (n ^ 2 + n + p) := by
  sorry
