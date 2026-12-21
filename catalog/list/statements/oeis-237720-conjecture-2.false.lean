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

/-! Eureka open problem `oeis-237720-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/237720.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of primes $p \le (n+1)/2$ with $\lfloor\sqrt{n-p}\rfloor$ prime

The sequence $a(n)$ counts the number of primes $p \le \lfloor (n+1)/2 \rfloor$ such that
$\lfloor\sqrt{n-p}\rfloor$ is prime.

*References:*
- [A237720](https://oeis.org/A237720)
-/

section

namespace OeisA237720

/-- $a(n)$ is the number of primes $p \le \lfloor (n+1)/2 \rfloor$ with $\lfloor\sqrt{n-p}\rfloor$
prime. -/
def a (n : ℕ) : ℕ :=
  ∑ p ∈ Finset.Icc 1 ((n + 1) / 2),
    if p.Prime ∧ (Nat.sqrt (n - p)).Prime then 1 else 0

/-- The negation of `eureka_oeis_237720_conjecture_2`: settling the problem the other way. -/
theorem _root_.eureka_oeis_237720_conjecture_2_false :
    ¬ (∀ (n : ℕ), a n = 1 ↔ n = 6 ∨ n = 23 ∨ n = 24 ∨ (111 ≤ n ∧ n ≤ 120)) := by
  sorry
