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

/-! Eureka open problem `oeis-238568-conjecture-5`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/238568.lean` at 5f895c05f41b, theorem `conjecture_5`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of positive integers $k < n$ such that $n^2 - \pi(k n)$ is prime

The sequence $a(n)$ counts the number of positive integers $k < n$ such that
$n^2 - \pi(k n)$ is prime, where $\pi(x)$ is the prime counting function:
$$a(n) = |\{0 < k < n : n^2 - \pi(k n) \text{ is prime}\}|$$

*References:*
- [A238568](https://oeis.org/A238568)
- [Problems on combinatorial properties of primes](https://arxiv.org/abs/1402.6641)
  by *Zhi-Wei Sun* (2014)
-/

section

namespace OeisA238568

open Finset

/-- Number of positive integers $k < n$ such that $n^2 - \pi(k n)$ is prime. -/
def a (n : ℕ) : ℕ :=
  ((Ico 1 n).filter fun k => Nat.Prime (n ^ 2 - Nat.primeCounting (k * n))).card

/--
Conjecture (iii), part 2: If $n > 1$, then $\pi(n^2) + \pi(k n) - 1$ is prime for some $0 < k < n$.
-/
theorem _root_.eureka_oeis_238568_conjecture_5 (n : ℕ) (hn : 1 < n) :
    ∃ k : ℕ, 0 < k ∧ k < n ∧
      Nat.Prime (Nat.primeCounting (n ^ 2) + Nat.primeCounting (k * n) - 1) := by
  sorry
