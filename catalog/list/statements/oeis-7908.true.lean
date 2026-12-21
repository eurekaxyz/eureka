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

/-! Eureka open problem `oeis-7908`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/7908.lean` at 5f895c05f41b, theorem `infinitely_many_primes`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Decimal concatenations of consecutive positive integers

For $n\ge 1$, the term $a(n)$ is the decimal concatenation of $1,2,\ldots,n$ in order.
The sequence begins $1,12,123,1234,12345,\ldots$. We set $a(0)=0$ for the empty prefix.

*References:*
- [A007908](https://oeis.org/A007908)
- R. K. Guy, *Unsolved Problems in Number Theory*, 3rd ed., Section A3, p. 15.
-/

section

namespace OeisA7908

/-- Append each successive positive integer using its full decimal width. -/
def a : ℕ → ℕ
  | 0 => 0
  | n + 1 => a n * 10 ^ (Nat.digits 10 (n + 1)).length + (n + 1)

/--
"Charles Nicol and John Selfridge ask if there are infinitely many primes in this sequence -
see the Guy reference."
— [A007908](https://oeis.org/A007908).
-/
theorem _root_.eureka_oeis_7908 :
    {p : ℕ | p.Prime ∧ ∃ n ≥ 1, a n = p}.Infinite := by
  sorry
