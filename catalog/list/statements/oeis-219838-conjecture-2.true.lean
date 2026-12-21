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

/-! Eureka open problem `oeis-219838-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/219838.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Partitions of $n$ into $x + y$ with $(xy)^2 + xy + 1$ prime

Number of ways to write $n$ as $x + y$ with $0 < x \le y$ and $(xy)^2 + xy + 1$ prime.

*References:*
- [A219838](https://oeis.org/A219838)
-/

section

namespace OeisA219838

/-- Number of ways to write $n$ as $x + y$ with $0 < x \le y$ and $(xy)^2 + xy + 1$ prime. -/
def a (n : ℕ) : ℕ :=
  (Finset.Icc 1 (n / 2)).filter (fun x : ℕ =>
    let xy := x * (n - x)
    Nat.Prime (xy ^ 2 + xy + 1)
  ) |>.card

/--
The author also guesses that any integer $n > 1157$ can be written as $x + y$ with $x$ and $y$
positive integers, and $(xy)^2 + xy + 1$ and $(xy)^2 + xy - 1$ twin primes.
-/
theorem _root_.eureka_oeis_219838_conjecture_2 (n : ℕ) (hn : n > 1157) :
    ∃ x y : ℕ, 0 < x ∧ 0 < y ∧ x + y = n ∧
      Nat.Prime ((x * y) ^ 2 + x * y - 1) ∧ Nat.Prime ((x * y) ^ 2 + x * y + 1) := by
  sorry
