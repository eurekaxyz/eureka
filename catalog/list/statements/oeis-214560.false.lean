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

/-! Eureka open problem `oeis-214560`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/214560.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of $0$'s in the binary expansion of $n^2$

For $n \ge 0$, $a(n)$ is the number of $0$'s in the base-$2$ representation of $n^2$
(with $a(0) = 1$).

*References:*
- [A214560](https://oeis.org/A214560)
-/

section

namespace OeisA214560

/-- Number of $0$'s in the binary expansion of $n^2$, with $a(0) = 1$. -/
def a (n : ℕ) : ℕ :=
  if n = 0 then 1 else (Nat.digits 2 (n ^ 2)).count 0

/-- The negation of `eureka_oeis_214560`: settling the problem the other way. -/
theorem _root_.eureka_oeis_214560_false :
    ¬ (∀ (x : ℕ), ∃ i : ℕ, ∀ n > i, x < a n) := by
  sorry
