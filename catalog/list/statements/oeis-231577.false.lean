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

/-! Eureka open problem `oeis-231577`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/231577.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ways to write $n = x + y$ with $2^x + y(y+1)/2$ prime

Number of ways to write $n = x + y$ ($x, y > 0$) with $2^x + y(y+1)/2$ prime.

*References:*
- [A231577](https://oeis.org/A231577)
-/

section

namespace OeisA231577

/-- Number of ways to write $n = x + y$ ($x, y > 0$) with $2^x + y(y+1)/2$ prime. -/
def a (n : ℕ) : ℕ :=
  ∑ x ∈ Finset.Ico 1 n,
    let y := n - x
    if (2 ^ x + y * (y + 1) / 2).Prime then 1 else 0

/-- The negation of `eureka_oeis_231577`: settling the problem the other way. -/
theorem _root_.eureka_oeis_231577_false :
    ¬ (∀ (n : ℕ) (hn : n > 1), a n > 0) := by
  sorry
