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

/-! Eureka open problem `oeis-7377`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/7377.lean` at 5f895c05f41b, theorem `greatest_exponent`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Powers of two with no decimal zero

The sequence lists the nonnegative exponents $k$ for which the decimal expansion of $2^k$
contains no zero. It starts with $0$ because $2^0 = 1$.

*References:*
- [A007377](https://oeis.org/A007377)
-/

section

namespace OeisA7377

/-- The decimal expansion of $2^k$ contains no zero. -/
def A (k : ℕ) : Prop := 0 ∉ Nat.digits 10 (2 ^ k)

/-- The negation of `eureka_oeis_7377`: settling the problem the other way. -/
theorem _root_.eureka_oeis_7377_false :
    ¬ (IsGreatest {k : ℕ | A k} 86) := by
  sorry
