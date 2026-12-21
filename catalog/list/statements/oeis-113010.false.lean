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

/-! Eureka open problem `oeis-113010`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/113010.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of digits of n raised to the power of the sum of the digits of n

*References:*
- [A113010](https://oeis.org/A113010)
-/

section

namespace OeisA113010

open Nat

/--
a n is the {Number of digits of n} raised to the power of {the sum of the digits of n}.
-/
def a (n : ℕ) : ℕ :=
  ((10).digits n).length ^ (List.sum ((10).digits n))

/-- The negation of `eureka_oeis_113010`: settling the problem the other way. -/
theorem _root_.eureka_oeis_113010_false :
    ¬ (∃ n : ℕ, a n = n ∧ n ≠ 1 ∧ n ≠ 32) := by
  sorry
