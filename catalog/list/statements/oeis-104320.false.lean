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

/-! Eureka open problem `oeis-104320`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/104320.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of zeros in ternary representation of $2^n$

*References:*
- [A104320](https://oeis.org/A104320)
-/

section

namespace OeisA104320

/--
The primary defining sequence `a`.
`a n` is the number of zeros in the ternary representation of $2^n$.
-/
def a (n : ℕ) : ℕ :=
  (Nat.digits 3 (2 ^ n)).count 0

/-- The negation of `eureka_oeis_104320`: settling the problem the other way. -/
theorem _root_.eureka_oeis_104320_false :
    ¬ (∀ n : ℕ, 15 < n → a n > 0) := by
  sorry
