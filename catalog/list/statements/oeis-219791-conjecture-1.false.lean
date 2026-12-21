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

/-! Eureka open problem `oeis-219791-conjecture-1`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/219791.lean` at 5f895c05f41b, theorem `conjecture_1`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Partitions of $n$ into $x + y$ with $(xy)^2 + 1$ prime

Number of ways to write $n = x + y$ ($0 < x \le y$) with $(xy)^2 + 1$ prime.

*References:*
- [A219791](https://oeis.org/A219791)
-/

section

namespace OeisA219791

/-- Number of ways to write $n = x + y$ ($0 < x \le y$) with $(xy)^2 + 1$ prime. -/
def a (n : ℕ) : ℕ :=
  (Finset.Icc 1 (n / 2)).filter (fun x : ℕ => Nat.Prime ((x * (n - x)) ^ 2 + 1)) |>.card

/-- The negation of `eureka_oeis_219791_conjecture_1`: settling the problem the other way. -/
theorem _root_.eureka_oeis_219791_conjecture_1_false :
    ¬ (∀ (n : ℕ) (hn : n > 0) (h1 : n ≠ 1) (h6 : n ≠ 6) (h16 : n ≠ 16) (h24 : n ≠ 24), a n > 0) := by
  sorry
