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

/-! Eureka open problem `oeis-212844`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/212844.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Remainder of $2^{n+2}$ modulo $n$

The sequence $a(n) = 2^{n+2} \bmod n$.

*References:*
- [A212844](https://oeis.org/A212844)
-/

section

namespace OeisA212844

/-- $a(n) = 2^{n+2} \bmod n$. -/
def a (n : ℕ) : ℕ :=
  2 ^ (n + 2) % n

/-- The negation of `eureka_oeis_212844`: settling the problem the other way. -/
theorem _root_.eureka_oeis_212844_false :
    ¬ (∀ (k : ℕ), ∃ n : ℕ, 1 ≤ n ∧ a n = k) := by
  sorry
