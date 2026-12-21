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
import EurekaLib

set_option autoImplicit false

/-! Eureka open problem `oeis-166`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/166.lean` at 5f895c05f41b, theorem `perfect_power`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Derangement numbers

The derangement number $a(n)$ counts permutations of $n$ elements with no fixed points.
Its official indexing starts at zero.

*References:*
- [A000166](https://oeis.org/A000166)
-/

section

namespace OeisA166

/-- The number of permutations of $n$ elements with no fixed points. -/
def a (n : ℕ) : ℕ := numDerangements n

/--
"Conjecture: a(n) with n > 2 is a perfect power only for n = 4 with a(4) = 3^2."
— Zhi-Wei Sun, January 9, 2025, [A000166](https://oeis.org/A000166).

For $n>2$, the only perfect power among the derangement numbers is $a(4)=3^2$.
-/
theorem _root_.eureka_oeis_166 :
    ∀ n : ℕ, 2 < n → Nat.IsPerfectPower (a n) → n = 4 := by
  sorry
