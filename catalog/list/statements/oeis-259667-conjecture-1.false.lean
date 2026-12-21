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

/-! Eureka open problem `oeis-259667-conjecture-1`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/259667.lean` at 5f895c05f41b, theorem `conjecture_1`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Catalan numbers modulo $6$

The sequence $a(n) = C_n \bmod 6$, where $C_n = \frac{1}{n+1} \binom{2n}{n}$ is the $n$-th
Catalan number (A000108).

*References:*
- [A259667](https://oeis.org/A259667)
-/

section

namespace OeisA259667

open Nat

/-- $a(n) = C_n \bmod 6$, where $C_n$ is the $n$-th Catalan number. -/
def a (n : ℕ) : ℕ :=
  _root_.catalan n % 6

/-- The negation of `eureka_oeis_259667_conjecture_1`: settling the problem the other way. -/
theorem _root_.eureka_oeis_259667_conjecture_1_false :
    ¬ (∀ (k : ℕ), a (2 ^ k - 1) = 1 ↔ k = 0 ∨ k = 1 ∨ k = 5) := by
  sorry
